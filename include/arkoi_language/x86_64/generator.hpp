#pragma once

#include <string>
#include <unordered_map>

#include "arkoi_language/il/instruction.hpp"
#include "arkoi_language/x86_64/assembly.hpp"
#include "arkoi_language/x86_64/resolver.hpp"

namespace arkoi::x86_64 {
/** @brief The exit code of a program that stops because it can't continue, such as with a value that doesn't fit. */
static constexpr int STOP_EXIT_CODE = 101;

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

    /** @brief Moves the value into the register for the result, as the exit block generates the actual return. */
    void _generate(il::Return& instruction);

    /** @brief Generates the operation for the operator. */
    void _generate(il::Binary& instruction);

    /**
     * @brief Adds two integers or floating-point numbers.
     *
     * @param result The place that gets the result.
     * @param left The left operand.
     * @param right The right operand.
     * @param type The type of both operands.
     */
    void _add(const Operand& result, Operand left, Operand right, const sem::Type& type);

    /**
     * @brief Subtracts the right operand from the left one.
     *
     * @param result The place that gets the result.
     * @param left The left operand.
     * @param right The right operand.
     * @param type The type of both operands.
     */
    void _sub(const Operand& result, Operand left, Operand right, const sem::Type& type);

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
     */
    void _mul(const Operand& result, Operand left, Operand right, const sem::Type& type);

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
    void _div(const Operand& result, Operand left, const Operand& right, const sem::Type& type);

    /**
     * @brief Calculates with an instruction that reads the left operand from `A` and writes its result there.
     *
     * Such an instruction, like `DIV` or `MUL`, also overwrites `D` for more than 8 bits. Both registers are saved in
     * temporary registers and restored afterwards, unless they get the result.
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
     * @brief Checks if the left operand is greater than the right one.
     *
     * @param result The place that gets the result.
     * @param left The left operand.
     * @param right The right operand.
     * @param type The type of both operands.
     */
    void _gth(const Operand& result, const Operand& left, const Operand& right, const sem::Type& type);

    /**
     * @brief Checks if the left operand is less than the right one.
     *
     * @param result The place that gets the result.
     * @param left The left operand.
     * @param right The right operand.
     * @param type The type of both operands.
     */
    void _lth(const Operand& result, const Operand& left, const Operand& right, const sem::Type& type);

    /**
     * @brief Checks if the left operand is greater than or equal to the right one.
     *
     * @param result The place that gets the result.
     * @param left The left operand.
     * @param right The right operand.
     * @param type The type of both operands.
     */
    void _goe(const Operand& result, const Operand& left, const Operand& right, const sem::Type& type);

    /**
     * @brief Checks if the left operand is less than or equal to the right one.
     *
     * @param result The place that gets the result.
     * @param left The left operand.
     * @param right The right operand.
     * @param type The type of both operands.
     */
    void _loe(const Operand& result, const Operand& left, const Operand& right, const sem::Type& type);

    /**
     * @brief Checks if both operands are equal.
     *
     * @param result The place that gets the result.
     * @param left The left operand.
     * @param right The right operand.
     * @param type The type of both operands.
     */
    void _equ(const Operand& result, const Operand& left, const Operand& right, const sem::Type& type);

    /**
     * @brief Checks if both operands differ.
     *
     * @param result The place that gets the result.
     * @param left The left operand.
     * @param right The right operand.
     * @param type The type of both operands.
     */
    void _neq(const Operand& result, const Operand& left, const Operand& right, const sem::Type& type);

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
     * @param to The type to convert to.
     */
    void
    _float_to_bool(const Operand& result, const Operand& source, const sem::Floating& from, const sem::Boolean& to);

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

    /** @brief Reads the status from the flags, which the calculation directly before has set. */
    void _generate(il::Status& instruction);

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
     * @brief Adds a `JNZ`, which jumps if the last result wasn't zero.
     *
     * @param name The label to jump to.
     */
    void _jnz(const std::string& name);

    /**
     * @brief Adds a `JS`, which jumps if the last result was negative.
     *
     * @param name The label to jump to.
     */
    void _js(const std::string& name);

    /**
     * @brief Adds a `JAE`, which jumps if the last comparison was greater than or equal for unsigned or floating-point
     * values.
     *
     * @param name The label to jump to.
     */
    void _jae(const std::string& name);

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
     * @brief Adds a `SETE`, which checks if the last comparison was equal.
     *
     * @param destination The place that gets the result.
     */
    void _sete(const Operand& destination);

    /**
     * @brief Adds a `SETNE`, which checks if the last comparison was not equal.
     *
     * @param destination The place that gets the result.
     */
    void _setne(const Operand& destination);

    /**
     * @brief Adds a `SETG`, which checks if the last comparison was greater for signed integers.
     *
     * @param destination The place that gets the result.
     */
    void _setg(const Operand& destination);

    /**
     * @brief Adds a `SETGE`, which checks if the last comparison was greater than or equal for signed integers.
     *
     * @param destination The place that gets the result.
     */
    void _setge(const Operand& destination);

    /**
     * @brief Adds a `SETA`, which checks if the last comparison was greater for unsigned or floating-point values.
     *
     * @param destination The place that gets the result.
     */
    void _seta(const Operand& destination);

    /**
     * @brief Adds a `SETAE`, which checks if the last comparison was greater than or equal for unsigned or
     * floating-point values.
     *
     * @param destination The place that gets the result.
     */
    void _setae(const Operand& destination);

    /**
     * @brief Adds a `SETB`, which checks if the last comparison was less for unsigned or floating-point values.
     *
     * @param destination The place that gets the result.
     */
    void _setb(const Operand& destination);

    /**
     * @brief Adds a `SETBE`, which checks if the last comparison was less than or equal for unsigned or floating-point
     * values.
     *
     * @param destination The place that gets the result.
     */
    void _setbe(const Operand& destination);

    /**
     * @brief Adds a `SETL`, which checks if the last comparison was less for signed integers.
     *
     * @param destination The place that gets the result.
     */
    void _setl(const Operand& destination);

    /**
     * @brief Adds a `SETLE`, which checks if the last comparison was less than or equal for signed integers.
     *
     * @param destination The place that gets the result.
     */
    void _setle(const Operand& destination);

    /**
     * @brief Adds a `SETNP`, which checks if the last comparison of floating-point values didn't contain a NaN.
     *
     * @param destination The place that gets the result.
     */
    void _setnp(const Operand& destination);

    /**
     * @brief Adds a `SETP`, which checks if the last comparison of floating-point values contained a NaN.
     *
     * @param destination The place that gets the result.
     */
    void _setp(const Operand& destination);

    /**
     * @brief Adds a `SETC`, which checks if the last calculation of unsigned values didn't fit into its type.
     *
     * @param destination The place that gets the result.
     */
    void _setc(const Operand& destination);

    /**
     * @brief Adds a `SETO`, which checks if the last calculation of signed values didn't fit into its type.
     *
     * @param destination The place that gets the result.
     */
    void _seto(const Operand& destination);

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
