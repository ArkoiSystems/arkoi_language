#pragma once

#include <optional>
#include <span>
#include <string>
#include <unordered_map>

#include "arkoi_language/il/instruction.hpp"
#include "arkoi_language/x86_64/assembly.hpp"
#include "arkoi_language/x86_64/resolver.hpp"

namespace arkoi::x86_64 {
/** @brief The exit code of a program that stops because it can't continue, such as with a value that doesn't fit. */
static constexpr int STOP_EXIT_CODE = 101;

/** @brief The calculation whose flags are still valid, and the condition that tells whether it didn't fit. */
struct Flags final {
    il::Variable variable;
    Condition overflow;
};

/** @brief Whether the operands of a calculation can be swapped without changing its result. */
enum class OperandOrder {
    Any,   ///< Such as a sum or a product.
    Fixed, ///< Such as a difference or a quotient.
};

/**
 * @brief Translates the intermediate language into x86-64 assembly for the GNU assembler.
 *
 * The places of all operands must already be determined by the `Resolver`. `R10`, `R11`, `XMM10` and `XMM11` are never
 * assigned to a variable, so they are used as temporary registers.
 */
class Generator final {
public:
    /**
     * @brief Constructs a `Generator`.
     *
     * @param source The source that the module was compiled from.
     * @param module The module to translate.
     * @param resolvers The places of the operands for each function.
     * @param own_start Whether a module with `main` gets its own start, which calls it and exits without libc.
     */
    Generator(const std::shared_ptr<pretty_diagnostics::Source>& source,
              il::Module& module,
              const std::unordered_map<il::Function*, Resolver>& resolvers,
              bool own_start) :
        _mappings(resolvers),
        _source(source),
        _module(module),
        _own_start(own_start) { }

    /**
     * @brief Translates the whole module, which is only done once.
     *
     * @return The code and the constants that it uses.
     */
    [[nodiscard]] Assembly generate();

private:
    /** @brief Generates all functions, and the start of the program if one of them is `main`. */
    void _generate(il::Module& module);

    /** @brief Generates the label and all blocks of the function that can be reached. */
    void _generate(il::Function& function);

    /**
     * @brief Generates the instructions of the block.
     *
     * The entry also creates the stack frame and saves the registers that belong to the caller, and the exit restores
     * both. There is no stack frame if the function can use the red zone.
     */
    void _generate(il::BasicBlock& block);

    /** @brief Generates a single instruction with its comment and its debug line. */
    void _generate(il::Instruction& instruction);

    /**
     * @brief Writes the comment and the debug line of an instruction, and forgets the flags unless it reads them.
     *
     * @param instruction The instruction that is generated next.
     */
    void _begin(const il::Instruction& instruction);

    /**
     * @brief Generates the comparison or status at the end of a block together with the if that jumps on its answer.
     *
     * The if jumps on the flags directly, so the answer is only written if another instruction reads it too.
     *
     * @param instructions The comparison or status, the copies after it, which keep the flags, and the if.
     */
    void _generate_branch(std::span<il::Instruction> instructions);

    /** @brief Moves the value into the register for the result, as the exit block generates the actual return. */
    void _generate(il::Return& instruction);

    /** @brief Generates the operation for the operator, where a comparison writes its answer from the flags. */
    void _generate(il::Binary& instruction);

    /**
     * @brief Adds two integers or floating-point numbers.
     *
     * @param result The place that gets the result.
     * @param left The left operand.
     * @param right The right operand.
     * @param type The type of both operands.
     * @return The condition that tells whether an integer result didn't fit, or nothing for floating-point numbers.
     */
    std::optional<Condition>
    _add(const Operand& result, const Operand& left, const Operand& right, const sem::Type& type);

    /**
     * @brief Subtracts the right operand from the left one.
     *
     * @param result The place that gets the result.
     * @param left The left operand.
     * @param right The right operand.
     * @param type The type of both operands.
     * @return The condition that tells whether an integer result didn't fit, or nothing for floating-point numbers.
     */
    std::optional<Condition>
    _sub(const Operand& result, const Operand& left, const Operand& right, const sem::Type& type);

    /**
     * @brief Multiplies two integers or floating-point numbers.
     *
     * An unsigned product and one of 8 bits are calculated with `_calculate_in_a`, so the flags tell whether the
     * product fits into the type.
     *
     * @param result The place that gets the result.
     * @param left The left operand.
     * @param right The right operand.
     * @param type The type of both operands.
     * @return The condition that tells whether an integer result didn't fit, or nothing for floating-point numbers.
     */
    std::optional<Condition>
    _mul(const Operand& result, const Operand& left, const Operand& right, const sem::Type& type);

    /**
     * @brief Divides the left operand by the right one.
     *
     * Integers are divided with `_calculate_in_a`.
     *
     * @param result The place that gets the result.
     * @param left The left operand.
     * @param right The right operand.
     * @param type The type of both operands.
     */
    void _div(const Operand& result, const Operand& left, const Operand& right, const sem::Type& type);

    /**
     * @brief Calculates with an instruction that writes its result over its first operand, such as `ADD` or `ADDSD`.
     *
     * The calculation happens in the result if it's a register that doesn't hold the right operand, which an
     * instruction with any order of operands achieves by swapping them. Every other calculation happens in a
     * temporary register, whose value is then stored in the result.
     *
     * @param result The place that gets the result.
     * @param left The left operand.
     * @param right The right operand.
     * @param type The type of both operands.
     * @param calculate Adds the instruction, given the register to calculate in and the right operand.
     * @param order Whether the operands can be swapped.
     */
    void _calculate(const Operand& result,
                    Operand left,
                    Operand right,
                    const sem::Type& type,
                    void (Generator::*calculate)(const Operand&, const Operand&),
                    OperandOrder order);

    /**
     * @brief Calculates with an instruction that reads the left operand from `A` and writes its result there.
     *
     * Such an instruction, like `DIV` or `MUL`, also overwrites `D` for more than 8 bits. The allocator keeps the
     * values that live across the calculation, and its right operand, out of these registers (see `Requirements`).
     *
     * @param result The place that gets the result.
     * @param left The left operand, which is moved into `A`.
     * @param right The right operand.
     * @param type The type of both operands.
     * @param calculate Adds the instructions that calculate, given the right operand in a register or memory.
     */
    void _calculate_in_a(const Operand& result,
                         const Operand& left,
                         Operand right,
                         const sem::Type& type,
                         void (Generator::*calculate)(const Operand&, const sem::Type&));

    /**
     * @brief Multiplies the integer in `A`, which sets the carry and overflow flags if the product doesn't fit into it.
     *
     * @param factor The right operand in a register or memory.
     * @param type The type of both operands.
     */
    void _multiply_a(const Operand& factor, const sem::Type& type);

    /**
     * @brief Extends the integer in `A` to twice its size and divides it.
     *
     * @param divisor The right operand in a register or memory.
     * @param type The type of both operands.
     */
    void _divide_a(const Operand& divisor, const sem::Type& type);

    /**
     * @brief Compares two operands, where the result is only stored in the flags of the processor.
     *
     * @param first The left side of the comparison.
     * @param second The right side of the comparison.
     * @param type The type of both operands.
     */
    void _compare(Operand first, Operand second, const sem::Type& type);

    /**
     * @brief Compares the operands of a comparison, so the flags tell whether it holds.
     *
     * @param instruction The comparison, which mustn't be a calculation.
     * @return The condition that holds if the comparison does.
     */
    Condition _comparison(const il::Binary& instruction);

    /** @brief Generates the conversion for the two types. */
    void _generate(il::Cast& instruction);

    /**
     * @brief Converts between `f32` and `f64`.
     *
     * @param result The place that gets the result.
     * @param source The value to convert.
     * @param from The type of the value.
     * @param to The type to convert to.
     */
    void _float_to_float(const Operand& result, Operand source, const sem::Floating& from, const sem::Floating& to);

    /**
     * @brief Converts an integer to another size or signedness, where a larger value loses its upper bits.
     *
     * @param result The place that gets the result.
     * @param source The value to convert.
     * @param from The type of the value.
     * @param to The type to convert to.
     */
    void _int_to_int(const Operand& result, Operand source, const sem::Integral& from, const sem::Integral& to);

    /**
     * @brief Converts a floating-point number to an integer by removing its decimal places.
     *
     * @param result The place that gets the result.
     * @param source The value to convert.
     * @param from The type of the value.
     * @param to The type to convert to.
     */
    void
    _float_to_int(const Operand& result, const Operand& source, const sem::Floating& from, const sem::Integral& to);

    /**
     * @brief Converts a floating-point number to a `u64` by removing its decimal places.
     *
     * The processor only converts to signed integers, thus values of at least 2^63 are handled separately.
     *
     * @param result The place that gets the result.
     * @param source The value to convert.
     * @param from The type of the value.
     */
    void _float_to_u64(const Operand& result, const Operand& source, const sem::Floating& from);

    /**
     * @brief Checks if a floating-point number isn't zero, which also applies to NaN.
     *
     * @param result The place that gets the result.
     * @param source The value to convert.
     * @param from The type of the value.
     */
    void _float_to_bool(const Operand& result, const Operand& source, const sem::Floating& from);

    /**
     * @brief Converts an integer to a floating-point number, which can be rounded.
     *
     * @param result The place that gets the result.
     * @param source The value to convert.
     * @param from The type of the value.
     * @param to The type to convert to.
     */
    void _int_to_float(const Operand& result, Operand source, const sem::Integral& from, const sem::Floating& to);

    /**
     * @brief Converts a `u64` to a floating-point number, which can be rounded.
     *
     * The processor only converts signed integers, thus values of at least 2^63 are handled separately.
     *
     * @param result The place that gets the result.
     * @param source The value to convert.
     * @param to The type to convert to.
     */
    void _u64_to_float(const Operand& result, const Operand& source, const sem::Floating& to);

    /**
     * @brief Checks if an integer isn't zero.
     *
     * @param result The place that gets the result.
     * @param source The value to convert.
     * @param from The type of the value.
     * @param to The type to convert to.
     */
    void _int_to_bool(const Operand& result, Operand source, const sem::Integral& from, const sem::Boolean& to);

    /**
     * @brief Converts a boolean to 0.0 or 1.0.
     *
     * @param result The place that gets the result.
     * @param source The value to convert.
     * @param from The type of the value.
     * @param to The type to convert to.
     */
    void _bool_to_float(const Operand& result, Operand source, const sem::Boolean& from, const sem::Floating& to);

    /**
     * @brief Converts a boolean to 0 or 1.
     *
     * @param result The place that gets the result.
     * @param source The value to convert.
     * @param from The type of the value.
     * @param to The type to convert to.
     */
    void _bool_to_int(const Operand& result, Operand source, const sem::Boolean& from, const sem::Integral& to);

    /** @brief Generates the arguments and the call, then moves the returned value to its place. */
    void _generate(il::Call& instruction);

    /**
     * @brief Moves an argument into its register or onto the stack.
     *
     * @param argument The argument to generate.
     */
    void _generate_argument(il::Argument& argument);

    /** @brief Generates a jump to one of the two blocks. */
    void _generate(il::If& instruction);

    /** @brief Generates a jump to the block. */
    void _generate(il::Goto& instruction);

    /** @brief Generates an invalid instruction, which stops the program instead of executing what follows. */
    void _generate(il::Unreachable& instruction);

    /** @brief Loads the message with the place in the source, and jumps to the routine that writes it and stops. */
    void _generate(il::Stop& instruction);

    /** @brief Writes the status from the flags, which the calculation directly before has set. */
    void _generate(il::Status& instruction);

    /**
     * @brief Returns the condition that tells the status, which the flags of the calculation directly before hold.
     *
     * @param instruction The status, which must directly follow its calculation or another status of it.
     * @return The condition that holds if the status does.
     */
    Condition _status(const il::Status& instruction);

    /**
     * @brief Generates the routine that every `il::Stop` of the module jumps to, if there is one.
     *
     * It writes the message to stderr and exits with `STOP_EXIT_CODE`. With libc, it exits through C, so the output
     * that C still buffers isn't lost.
     */
    void _generate_stop();

    /** @brief Moves the value to its place in the memory. */
    void _generate(il::Store& instruction);

    /** @brief Moves the value from its place in the memory. */
    void _generate(il::Load& instruction);

    /** @brief Moves the value to the place of the variable. */
    void _generate(il::Assign& instruction);

    /** @brief Moves the address of the text to the place of the variable. */
    void _generate(il::Text& instruction);

    /**
     * @brief Returns the place of an operand, where a floating-point constant is added to the data section.
     *
     * @param operand The operand to look for.
     * @return The register, the place in the memory or the constant itself.
     */
    Operand _load(const il::Operand& operand);

    /**
     * @brief Adds an integer to the data section, as some instructions don't accept constants (e.g. a division).
     *
     * @param immediate The value of the constant.
     * @param size The size of the constant, which is `Size::DWORD` or `Size::QWORD`.
     * @return The place of the constant in the memory.
     */
    [[nodiscard]] Memory _integral_constant(const Immediate& immediate, Size size);

    /**
     * @brief Returns the place of a text, which is added to the read-only data section the first time it's used.
     *
     * @param bytes The bytes of the text, without the zero byte at the end.
     * @return The place of the bytes in the memory, whose address is the value of the text.
     */
    [[nodiscard]] Memory _text_place(const std::string& bytes);

    /**
     * @brief Creates a label for jumps inside of a single IL instruction.
     *
     * @return The name of the label, which is unique in the module (e.g. `.L1`).
     */
    [[nodiscard]] std::string _local_label();

    /**
     * @brief Moves a value, if necessary through the first temporary register.
     *
     * @param source The value to move.
     * @param destination The place that gets the value.
     * @param type The type of the value.
     */
    void _store(Operand source, const Operand& destination, const sem::Type& type);

    /**
     * @brief Moves a value into the first temporary register.
     *
     * @param source The value to move.
     * @param type The type of the value.
     * @return The register that contains the value.
     */
    [[nodiscard]] Register _store_temp_1(const Operand& source, const sem::Type& type);

    /**
     * @brief Returns the first temporary register for a type.
     *
     * @param type The type of the value.
     * @return `R10` or `XMM10`, with the size of the type.
     */
    [[nodiscard]] static Register _temp_1_register(const sem::Type& type);

    /**
     * @brief Moves a value into the second temporary register.
     *
     * @param source The value to move.
     * @param type The type of the value.
     * @return The register that contains the value.
     */
    [[nodiscard]] Register _store_temp_2(const Operand& source, const sem::Type& type);

    /**
     * @brief Returns the second temporary register for a type.
     *
     * @param type The type of the value.
     * @return `R11` or `XMM11`, with the size of the type.
     */
    [[nodiscard]] static Register _temp_2_register(const sem::Type& type);

    /**
     * @brief Adds a line that is written as it is.
     *
     * @param directive The text of the line.
     * @param output The section that gets the line.
     */
    static void _directive(const std::string& directive, std::vector<AssemblyItem>& output);

    /**
     * @brief Adds the line in the source for the debugger, unless it's still the same as before.
     *
     * @param instruction The instruction that is generated next.
     */
    void _debug_line(const il::Instruction& instruction);

    /**
     * @brief Adds a label to the code.
     *
     * @param name The name of the label.
     */
    void _label(const std::string& name);

    /**
     * @brief Adds a `JMP`, which always jumps.
     *
     * @param name The label to jump to.
     */
    void _jmp(const std::string& name);

    /**
     * @brief Adds a `jcc`, which jumps if the condition holds.
     *
     * @param condition The condition, which must be one of a single flag.
     * @param name The label to jump to.
     */
    void _jump(Condition condition, const std::string& name);

    /**
     * @brief Continues at a block, which needs a `JMP` unless the block is written next.
     *
     * @param name The label of the block.
     */
    void _continue_at(const std::string& name);

    /**
     * @brief Jumps to one block if the condition holds and to the other one otherwise.
     *
     * A condition of two flags needs two jumps, which first sort out NaN. If the block of the holding condition is
     * written next, the other block is jumped to on the inverted condition instead.
     *
     * @param condition The condition.
     * @param branch The label to jump to if the condition holds.
     * @param next The label to jump to otherwise.
     */
    void _branch(Condition condition, std::string branch, std::string next);

    /**
     * @brief Adds a `CALL`, which calls a function.
     *
     * @param name The name of the function.
     */
    void _call(const std::string& name);

    /**
     * @brief Adds a `MOVSXD`, which moves a 32-bit integer and extends it with its sign to 64 bits.
     *
     * @param destination The place that gets the value.
     * @param source The value to move.
     */
    void _movsxd(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `MOVSD`, which moves an `f64`.
     *
     * @param destination The place that gets the value.
     * @param source The value to move.
     */
    void _movsd(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `MOVSS`, which moves an `f32`.
     *
     * @param destination The place that gets the value.
     * @param source The value to move.
     */
    void _movss(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `MOVZX`, which moves an 8-bit or 16-bit integer and extends it with zeros.
     *
     * @param destination The place that gets the value.
     * @param source The value to move.
     */
    void _movzx(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `MOVSX`, which moves an 8-bit or 16-bit integer and extends it with its sign.
     *
     * @param destination The place that gets the value.
     * @param source The value to move.
     */
    void _movsx(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `MOV`, which moves an integer.
     *
     * @param destination The place that gets the value.
     * @param source The value to move.
     */
    void _mov(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `LEA`, which moves the address of a place in the memory.
     *
     * @param destination The register that gets the address.
     * @param source The place whose address is moved.
     */
    void _lea(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `PUSH`, which puts a value onto the stack.
     *
     * @param source The value to put onto the stack.
     */
    void _push(const Operand& source);

    /**
     * @brief Adds a `POP`, which takes a value from the stack.
     *
     * @param destination The place that gets the value.
     */
    void _pop(const Operand& destination);

    /**
     * @brief Adds an `ADDSD`, which adds two `f64` values.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _addsd(const Operand& destination, const Operand& source);

    /**
     * @brief Adds an `ADDSS`, which adds two `f32` values.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _addss(const Operand& destination, const Operand& source);

    /**
     * @brief Adds an `ADD`, which adds two integers.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _add(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `SUBSD`, which subtracts two `f64` values.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _subsd(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `SUBSS`, which subtracts two `f32` values.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _subss(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `SUB`, which subtracts two integers.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _sub(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `MULSD`, which multiplies two `f64` values.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _mulsd(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `MULSS`, which multiplies two `f32` values.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _mulss(const Operand& destination, const Operand& source);

    /**
     * @brief Adds an `IMUL`, which multiplies two integers.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _imul(const Operand& destination, const Operand& source);

    /**
     * @brief Adds an `IMUL` with one operand, which multiplies the signed integer in `A`.
     *
     * The whole product is written to `AX`, or to `D:A` for more than 8 bits.
     *
     * @param source The factor.
     */
    void _imul(const Operand& source);

    /**
     * @brief Adds a `MUL`, which multiplies the unsigned integer in `A`.
     *
     * The whole product is written to `AX`, or to `D:A` for more than 8 bits.
     *
     * @param source The factor.
     */
    void _umul(const Operand& source);

    /**
     * @brief Adds a `DIVSD`, which divides two `f64` values.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _divsd(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `DIVSS`, which divides two `f32` values.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _divss(const Operand& destination, const Operand& source);

    /**
     * @brief Adds an `IDIV`, which divides the signed integer in `RDX:RAX`.
     *
     * The result is written to `RAX` and the remainder to `RDX`.
     *
     * @param source The divisor.
     */
    void _idiv(const Operand& source);

    /**
     * @brief Adds a `DIV`, which divides the unsigned integer in `RDX:RAX`.
     *
     * The result is written to `RAX` and the remainder to `RDX`.
     *
     * @param source The divisor.
     */
    void _udiv(const Operand& source);

    /** @brief Adds a `CBW`, which extends `AL` with its sign to `AX`. */
    void _cbw();

    /** @brief Adds a `CWD`, which extends `AX` with its sign to `DX:AX`. */
    void _cwd();

    /** @brief Adds a `CDQ`, which extends `EAX` with its sign to `EDX:EAX`. */
    void _cdq();

    /** @brief Adds a `CQO`, which extends `RAX` with its sign to `RDX:RAX`. */
    void _cqo();

    /**
     * @brief Adds an `XORPS`, which combines two floating-point registers with an exclusive or.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _xorps(const Operand& destination, const Operand& source);

    /**
     * @brief Adds an `OR`, which combines two integers with a bitwise or.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _or(const Operand& destination, const Operand& source);

    /**
     * @brief Adds an `XOR`, which combines two integers with an exclusive or.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _xor(const Operand& destination, const Operand& source);

    /**
     * @brief Adds an `AND`, which combines two integers with a bitwise and.
     *
     * @param destination The left operand, which also gets the result.
     * @param source The right operand.
     */
    void _and(const Operand& destination, const Operand& source);

    /**
     * @brief Adds an `SHR`, which shifts an integer to the right and fills it with zeros.
     *
     * @param destination The integer to shift, which also gets the result.
     * @param count The number of bits.
     */
    void _shr(const Operand& destination, const Operand& count);

    /**
     * @brief Adds a `BTC`, which inverts a single bit of an integer.
     *
     * @param destination The integer to change.
     * @param bit The index of the bit.
     */
    void _btc(const Operand& destination, const Operand& bit);

    /**
     * @brief Adds a `UCOMISD`, which compares two `f64` values for the next `SET` or jump.
     *
     * @param destination The left operand.
     * @param source The right operand.
     */
    void _ucomisd(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `UCOMISS`, which compares two `f32` values for the next `SET` or jump.
     *
     * @param destination The left operand.
     * @param source The right operand.
     */
    void _ucomiss(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `CVTSD2SS`, which converts an `f64` to an `f32`.
     *
     * @param destination The place that gets the value.
     * @param source The value to convert.
     */
    void _cvtsd2ss(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `CVTSS2SD`, which converts an `f32` to an `f64`.
     *
     * @param destination The place that gets the value.
     * @param source The value to convert.
     */
    void _cvtss2sd(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `CVTSI2SD`, which converts a signed integer to an `f64`.
     *
     * @param destination The place that gets the value.
     * @param source The value to convert.
     */
    void _cvtsi2sd(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `CVTSI2SS`, which converts a signed integer to an `f32`.
     *
     * @param destination The place that gets the value.
     * @param source The value to convert.
     */
    void _cvtsi2ss(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `CVTTSD2SI`, which converts an `f64` to a signed integer by removing its decimal places.
     *
     * @param destination The place that gets the value.
     * @param source The value to convert.
     */
    void _cvttsd2si(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `CVTTSS2SI`, which converts an `f32` to a signed integer by removing its decimal places.
     *
     * @param destination The place that gets the value.
     * @param source The value to convert.
     */
    void _cvttss2si(const Operand& destination, const Operand& source);

    /**
     * @brief Adds a `TEST`, which combines two integers with a bitwise and, but only for the next `SET` or jump.
     *
     * @param first The left operand.
     * @param second The right operand.
     */
    void _test(const Operand& first, const Operand& second);

    /**
     * @brief Adds a `CMP`, which compares two integers for the next `SET` or jump.
     *
     * @param first The left operand.
     * @param second The right operand.
     */
    void _cmp(const Operand& first, const Operand& second);

    /**
     * @brief Sets the destination to 1 if the condition holds and to 0 otherwise.
     *
     * A condition of two flags needs a temporary register, in which the second flag is combined.
     *
     * @param condition The condition.
     * @param destination The place that gets the result, which has 8 bits.
     */
    void _set(Condition condition, const Operand& destination);

    /**
     * @brief Creates the stack frame of a function.
     *
     * This is an `ENTER`, or a `PUSH`, `MOV` and `SUB` if the size doesn't fit into 16 bits.
     *
     * @param size The size of the stack frame in bytes.
     */
    void _enter(size_t size);

    /** @brief Adds a `SYSCALL`, which calls the operating system. */
    void _syscall();

    /** @brief Adds a `LEAVE`, which removes the stack frame. */
    void _leave();

    /** @brief Adds a `RET`, which returns to the caller. */
    void _ret();

    /** @brief Adds a `UD2`, which always raises an error in the processor. */
    void _ud2();

    /**
     * @brief Adds an empty line.
     *
     * @param output The section that gets the line.
     */
    static void _newline(std::vector<AssemblyItem>& output);

    /** @brief Returns the places of the operands for the current function. */
    [[nodiscard]] const Resolver& _current_resolver() const;

private:
    std::unordered_map<il::Function*, Resolver> _mappings;
    std::shared_ptr<pretty_diagnostics::Source> _source;
    il::Module& _module;

    std::optional<pretty_diagnostics::Span> _debug_span;
    il::Function* _function{ nullptr };
    std::optional<std::string> _following_label;

    std::optional<Flags> _flags;
    std::unordered_map<il::Operand, size_t> _use_counts;

    std::vector<AssemblyItem> _rodata;
    std::vector<AssemblyItem> _data;
    std::vector<AssemblyItem> _text;

    std::unordered_map<std::string, std::string> _text_labels;

    size_t _constants{ };
    bool _stops{ false };
    size_t _labels{ };
    bool _own_start;
};
} // namespace arkoi::x86_64

//==============================================================================
// BSD 3-Clause License
//
// Copyright (c) 2025, Timo Behrend
//
// Redistribution and use in source and binary forms, with or without
// modification, are permitted provided that the following conditions are met:
//
// 1. Redistributions of source code must retain the above copyright notice, this
//    list of conditions and the following disclaimer.
//
// 2. Redistributions in binary form must reproduce the above copyright notice,
//    this list of conditions and the following disclaimer in the documentation
//    and/or other materials provided with the distribution.
//
// 3. Neither the name of the copyright holder nor the names of its
//    contributors may be used to endorse or promote products derived from
//    this software without specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
// IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
// DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
// FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
// DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
// SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
// CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
// OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
// OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
//==============================================================================
