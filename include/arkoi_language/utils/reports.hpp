#pragma once

#include <cstdint>
#include <optional>
#include <string>
#include <string_view>

#include "arkoi_language/sem/calling_convention.hpp"
#include "arkoi_language/sem/type.hpp"
#include "pretty_diagnostics/pretty_diagnostics.hpp"

/**
 * @brief Every message of the compiler, where the annotations contain the texts and the members their values.
 *
 * The first digit of an error code tells where the mistake is:
 * - `E0xxx`: Files or other programs
 * - `E1xxx`: Characters, which are found by the scanner
 * - `E2xxx`: Syntax, which is found by the parser
 * - `E3xxx`: Names and types, which are found by the semantic analysis
 *
 * A value that is shown at a place in the source is a `Spanned`. A `Span` is only used for a place without a value.
 */
namespace arkoi::reports {
// The optional fields need their { }, as GCC otherwise rejects a report that leaves them out
// NOLINTBEGIN(readability-redundant-member-init)

/**
 * @brief The compiler is working on something.
 *
 * Never wrapped, as the details can contain a command, which can only be copied if it stays on its line.
 */
struct [[
    =pretty_diagnostics::info("{stage}", "{details}"),
    =pretty_diagnostics::no_wrap()
]] Progress final {
    std::string_view stage;   ///< The name of the stage (e.g. "linking").
    std::string_view details; ///< What the stage is working on (e.g. a path or the executed command).
};

/** @brief The compiler itself has a bug. */
struct [[
    =pretty_diagnostics::bug("{message}"),
    =pretty_diagnostics::note("{details}"),
    =pretty_diagnostics::help("This is a bug in the compiler, not in your program")
]] CompilerBug final {
    std::string message;                   ///< What went wrong.
    std::optional<std::string> details{ }; ///< More about the bug (e.g. the output of the assembler).
};

/** @brief An input file doesn't exist. */
struct [[
    =pretty_diagnostics::error("E0001", "The file '{path}' doesn't exist")
]] MissingFile final {
    std::string path; ///< The path of the missing file.
};

/** @brief An input file exists, but it can't be opened. */
struct [[
    =pretty_diagnostics::error("E0001", "The file '{path}' can't be read")
]] UnreadableFile final {
    std::string path; ///< The path of the input file.
};

/** @brief An output file can't be opened. */
struct [[
    =pretty_diagnostics::error("E0002", "The file '{path}' can't be written")
]] UnwritableFile final {
    std::string path; ///< The path of the output file.
};

/** @brief The assembler or the C compiler, which links the program, isn't installed. */
struct [[
    =pretty_diagnostics::error("E0003", "The program '{name}' was not found"),
    =pretty_diagnostics::help("The compiler needs 'as' from the GNU binutils, and a C compiler such as GCC as 'cc'")
]] MissingTool final {
    std::string_view name; ///< The name of the program (e.g. "cc").
};

/** @brief The linker didn't accept the object files. */
struct [[
    =pretty_diagnostics::error("E0004", "The linker failed"),
    =pretty_diagnostics::note("{output}")
]] LinkerFailed final {
    std::string output; ///< Everything that was printed by the linker.
};

/** @brief The compiled program can't be executed. */
struct [[
    =pretty_diagnostics::error("E0005", "The program '{path}' can't be started"),
    =pretty_diagnostics::note("{reason}")
]] StartFailed final {
    std::string path;   ///< The path of the compiled program.
    std::string reason; ///< Why it can't be started (e.g. "Permission denied").
};

/** @brief The compiled program crashed. */
struct [[
    =pretty_diagnostics::error("E0006", "The program was terminated by signal {signal} ({name})")
]] TerminatedBySignal final {
    int32_t signal;        ///< The number of the signal (e.g. 11).
    std::string_view name; ///< The name of the signal (e.g. "Segmentation fault").
};

/** @brief An output file is also an input file, which would be lost. */
struct [[
    =pretty_diagnostics::error("E0007", "The output '{path}' would overwrite an input")
]] OverwrittenInput final {
    std::string path; ///< The path of the output file.
};

/** @brief None of the input files contains the function that starts the program. */
struct [[
    =pretty_diagnostics::error("E0008", "The program has no function 'main'"),
    =pretty_diagnostics::help("Every program starts there, so one of its files must contain it")
]] MissingMain final {};

/** @brief A line doesn't start with a multiple of the required spaces. */
struct [[
    =pretty_diagnostics::error("E1000", "The indentation is not a multiple of {step} spaces")
]] InvalidIndentation final { // NOLINT(cppcoreguidelines-pro-type-member-init): GCC only reports a missing step without it
    size_t step;                                  ///< The number of spaces that the indentation must be a multiple of.

    [[=pretty_diagnostics::label("This line is indented by {got}")]]
    pretty_diagnostics::Spanned<std::string> got; ///< The spaces that were found (e.g. "3 spaces").
};

/** @brief A line ends in the middle of a token. */
struct [[
    =pretty_diagnostics::error("E1001", "Unexpected end of the line")
]] UnexpectedEndOfLine final {
    [[=pretty_diagnostics::label("Expected {expected}")]]
    pretty_diagnostics::Spanned<std::string> expected; ///< What is missing at the end of the line (e.g. "a digit").
};

/** @brief A token contains a character that doesn't belong there. */
struct [[
    =pretty_diagnostics::error("E1002", "Unexpected {got}")
]] UnexpectedChar final {
    std::string got;                                   ///< The character that was found (e.g. "character '2'").

    [[=pretty_diagnostics::label("Expected {expected}")]]
    pretty_diagnostics::Spanned<std::string> expected; ///< What is allowed there instead (e.g. "a digit").
};

/** @brief A character can't be the start of any token. */
struct [[
    =pretty_diagnostics::error("E1003", "Unknown {got}")
]] UnknownChar final {
    [[=pretty_diagnostics::label("This character can't be used here")]]
    pretty_diagnostics::Spanned<std::string> got; ///< The character that was found (e.g. "character '$'").
};

/** @brief A character literal is malformed (e.g. `'ab'` or `'\q'`). */
struct [[
    =pretty_diagnostics::error("E1004", "Invalid character literal"),
    =pretty_diagnostics::note("A character literal contains a single ASCII character or one of the "
                             "escape sequences \\n, \\t, \\r, \\0, \\\\, \\', \\\"")
]] InvalidCharLiteral final {
    [[=pretty_diagnostics::label("{reason}")]]
    pretty_diagnostics::Spanned<std::string> reason; ///< What is wrong, shown at the literal.
};

/** @brief A text literal is malformed (e.g. `"abc` or `"\q"`). */
struct [[
    =pretty_diagnostics::error("E1005", "Invalid text literal"),
    =pretty_diagnostics::note("A text literal ends at its closing quote on the same line, and can contain the "
                             "escape sequences \\n, \\t, \\r, \\\\, \\', \\\"")
]] InvalidTextLiteral final {
    [[=pretty_diagnostics::label("{reason}")]]
    pretty_diagnostics::Spanned<std::string> reason; ///< What is wrong, shown at the literal or the escape sequence.
};

/** @brief A token doesn't match the grammar. */
struct [[
    =pretty_diagnostics::error("E2001", "Unexpected {got}"),
    =pretty_diagnostics::note("{explanation}")
]] UnexpectedToken final {
    std::string got;                                   ///< The token that was found (e.g. "identifier 'foo'").

    [[=pretty_diagnostics::label("Expected {expected}")]]
    pretty_diagnostics::Spanned<std::string> expected; ///< What is allowed there instead (e.g. "an expression").

    std::optional<std::string> explanation{ };         ///< More about what is allowed (e.g. the names of all types).
};

/** @brief A parameter is declared with `mut`, which only a variable can be for now. */
struct [[
    =pretty_diagnostics::error("E2002", "A parameter can't be mut yet"),
    =pretty_diagnostics::note("Changing the value of the caller comes with ownership. Copy the parameter into a mut variable to change it.")
]] MutableParameter final {
    [[=pretty_diagnostics::label("This would make the parameter changeable")]]
    pretty_diagnostics::Span mut_span; ///< Where the `mut` is.
};

/** @brief A name is defined twice in the same scope. */
struct [[
    =pretty_diagnostics::error("E3001", "The identifier '{name}' is already taken")
]] IdentifierAlreadyTaken final {
    std::string name;                     ///< The name that is defined twice.

    [[=pretty_diagnostics::label("This is the first definition")]]
    pretty_diagnostics::Span first_span;  ///< Where the name is defined first.

    [[=pretty_diagnostics::label("This is the second definition")]]
    pretty_diagnostics::Span second_span; ///< Where the name is defined again.
};

/** @brief A name isn't defined in any visible scope. */
struct [[
    =pretty_diagnostics::error("E3002", "The {kind} '{name}' was not found")
]] IdentifierNotFound final {
    std::string_view kind;                         ///< What the name should have been (e.g. "variable").

    [[=pretty_diagnostics::label("No {kind} with this name is visible here")]]
    pretty_diagnostics::Spanned<std::string> name; ///< The name that was not found.
};

/** @brief A numeric literal exceeds the range that is supported by the compiler. */
struct [[
    =pretty_diagnostics::error("E3003", "The numeric literal '{literal}' is out of range")
]] NumericLiteralOutOfRange final {
    std::string literal;                                  ///< The literal as it is written in the source.

    [[=pretty_diagnostics::label("{reason}")]]
    pretty_diagnostics::Spanned<std::string_view> reason; ///< Which limit is exceeded, shown at the literal.
};

/** @brief The type of a numeric literal can't represent its value. */
struct [[
    =pretty_diagnostics::error("E3004", "The numeric literal '{literal}' can't be represented as @{type}"),
    =pretty_diagnostics::note("@{type} ranges from {range}")
]] NumericLiteralNotRepresentable final {
    std::string literal;                             ///< The literal as it is written in the source.

    sem::Type type;                                  ///< The type that can't represent the literal.
    std::optional<std::string> range{ };             ///< The values that the type allows (e.g. "0 to 255").

    [[=pretty_diagnostics::label("{reason}")]]
    pretty_diagnostics::Spanned<std::string> reason; ///< Why the type can't represent it, shown at the literal.
};

/** @brief An integer without an expected type doesn't fit into its default type `s32`, but into a larger one. */
struct [[
    =pretty_diagnostics::error("E3019", "The numeric literal '{literal}' needs a type"),
    =pretty_diagnostics::note("A whole number without an expected type is an @s32. A conversion such as @{type}({literal}) gives it a larger type.")
]] NumericLiteralNeedsType final {
    std::string literal;                ///< The literal as it is written in the source.
    sem::Type type;                     ///< The smallest type that holds the literal.

    [[=pretty_diagnostics::label("This doesn't fit into @s32")]]
    pretty_diagnostics::Span literal_span; ///< Where the literal is.
};

/** @brief A function is called with too many or too few arguments. */
struct [[
    =pretty_diagnostics::error("E3005", "Wrong number of arguments for the function '{name}'")
]] WrongArgumentCount final {
    std::string name;                                  ///< The name of the called function.

    [[=pretty_diagnostics::label("Expected {expected}, but got {got}")]]
    pretty_diagnostics::Spanned<std::string> expected; ///< How many arguments are needed (e.g. "2 arguments").

    size_t got;                                        ///< How many arguments were passed.
};

/** @brief The function that starts the program has parameters. */
struct [[
    =pretty_diagnostics::error("E3006", "The function 'main' can't have parameters")
]] MainWithParameters final {
    [[=pretty_diagnostics::label("Nothing is passed to 'main' when the program starts")]]
    pretty_diagnostics::Span parameters_span; ///< Where the parameters are.
};

/** @brief The function that starts the program returns something that can't be the exit code. */
struct [[
    =pretty_diagnostics::error("E3007", "The function 'main' must return an integer"),
    =pretty_diagnostics::note("The returned value is the exit code of the program")
]] MainWithoutExitCode final {
    [[=pretty_diagnostics::label("Expected an integer type, but got @{type}")]]
    pretty_diagnostics::Spanned<sem::Type> type; ///< The return type that was found.
};

/** @brief The end of a function can be reached without returning a value. */
struct [[
    =pretty_diagnostics::error("E3008", "The function '{name}' doesn't always return a value"),
    =pretty_diagnostics::help("Add a return at the end of the function")
]] MissingReturn final {
    std::string name;                              ///< The name of the function.

    [[=pretty_diagnostics::label("Every path must return a value of the type @{type}")]]
    pretty_diagnostics::Spanned<sem::Type> type; ///< The return type of the function.
};

/** @brief The function that starts the program selects another calling convention than the one of C. */
struct [[
    =pretty_diagnostics::error("E3009", "The function 'main' must use the calling convention c"),
    =pretty_diagnostics::note("The start of the program calls 'main' with the rules of C")
]] MainWithoutCConvention final {
    [[=pretty_diagnostics::label("Expected c, but got {convention}")]]
    pretty_diagnostics::Spanned<sem::CallingConvention> convention; ///< The calling convention that was found.
};

/** @brief A function of C has a name that the assembly already uses for the start or for the functions of Arkoi. */
struct [[
    =pretty_diagnostics::error("E3010", "The name '{name}' is reserved for the compiler"),
    =pretty_diagnostics::note("The start of the program is '_start', and the functions of Arkoi start with 'arkoi_'")
]] ReservedSymbol final {
    [[=pretty_diagnostics::label("A function of C can't have this name")]]
    pretty_diagnostics::Spanned<std::string> name; ///< The name of the function.
};

/** @brief The function that starts the program is declared with `extern`, so it has no block. */
struct [[
    =pretty_diagnostics::error("E3011", "The function 'main' can't be extern"),
    =pretty_diagnostics::note("The program starts with 'main', so it must be defined in Arkoi")
]] ExternMain final {
    [[=pretty_diagnostics::label("This declares it without a block")]]
    pretty_diagnostics::Span span; ///< The declaration of `main`.
};

/** @brief A value is used where a type is expected that it can't be converted to (e.g. a text as a number). */
struct [[
    =pretty_diagnostics::error("E3012", "The type @{from} can't be converted to @{to}"),
    =pretty_diagnostics::note("Only numbers and booleans can be converted into each other")
]] InvalidConversion final {
    [[=pretty_diagnostics::label("Expected @{to}, but got @{from}")]]
    pretty_diagnostics::Spanned<sem::Type> from; ///< The type of the value, shown at the value.

    sem::Type to;                                ///< The type that is expected there.
};

/** @brief An operator is used on a value whose type has no operators (e.g. adding to a text). */
struct [[
    =pretty_diagnostics::error("E3013", "An operator can't be used on @{type}"),
    =pretty_diagnostics::note("Only numbers and booleans can be used with operators")
]] InvalidOperand final {
    [[=pretty_diagnostics::label("This has the type @{type}")]]
    pretty_diagnostics::Spanned<sem::Type> type; ///< The type of the operand, shown at the operand.
};

/** @brief A value is used where a type is expected that can't represent all of its values (e.g. a s32 as a u8). */
struct [[
    =pretty_diagnostics::error("E3014", "The type @{from} can lose its value as @{to}"),
    =pretty_diagnostics::note("Only conversions without loss happen by themselves, so this one is written as @{to}(value)")
]] LossyConversion final {
    [[=pretty_diagnostics::label("Expected @{to}, but got @{from}")]]
    pretty_diagnostics::Spanned<sem::Type> from; ///< The type of the value, shown at the value.

    sem::Type to;                                ///< The type that is expected there.
};

/** @brief The operands of an operation have no type that can represent all values of both (e.g. a s32 and a u32). */
struct [[
    =pretty_diagnostics::error("E3015", "The types @{left} and @{right} have no common type"),
    =pretty_diagnostics::note("Neither type can represent all values of the other, so one operand has to be converted to the type of the other, such as the {converted} one with @{target}(value)")
]] IncompatibleOperands final {
    [[=pretty_diagnostics::label("This has the type @{left}")]]
    pretty_diagnostics::Spanned<sem::Type> left;  ///< The type of the left operand, shown at the operand.

    [[=pretty_diagnostics::label("This has the type @{right}")]]
    pretty_diagnostics::Spanned<sem::Type> right; ///< The type of the right operand, shown at the operand.

    std::string converted;                        ///< The operand that the note converts, "left" or "right".
    sem::Type target;                             ///< The type that the note converts it to.
};

/** @brief A value whose type has no negative values is negated (e.g. a u8). */
struct [[
    =pretty_diagnostics::error("E3016", "The type @{type} can't be negated, as it has no negative values"),
    =pretty_diagnostics::note("Convert it to a signed type first, such as -@{converted}(value)")
]] UnsignedNegation final {
    [[=pretty_diagnostics::label("This has the type @{type}")]]
    pretty_diagnostics::Spanned<sem::Type> type; ///< The type of the negated value, shown at the value.

    sem::Type converted;                         ///< The signed type that the note suggests.
};

/** @brief An integer is divided by the literal 0, which would stop the program every time. */
struct [[
    =pretty_diagnostics::error("E3017", "Division by zero"),
    =pretty_diagnostics::note("Only floating-point numbers can be divided by zero, which gives infinity or NaN")
]] DivisionByZero final {
    [[=pretty_diagnostics::label("This divisor is always 0")]]
    pretty_diagnostics::Span divisor_span; ///< Where the divisor is.
};

/** @brief A calculation with floating-point numbers uses an operator that wraps around (e.g. `+%`). */
struct [[
    =pretty_diagnostics::error("E3020", "Only integers can wrap around"),
    =pretty_diagnostics::note("A floating-point number becomes infinite instead, so the operator without % calculates it")
]] FloatingWrapAround final {
    [[=pretty_diagnostics::label("This calculates with @{type}")]]
    pretty_diagnostics::Spanned<sem::Type> type; ///< The type of the calculation, shown at the calculation.
};

/** @brief A variable or a parameter that isn't declared with `mut` gets a new value. */
struct [[
    =pretty_diagnostics::error("E3018", "The variable '{name}' can't be changed, as it isn't mut"),
    =pretty_diagnostics::note("Only a variable that is declared with mut can be changed, so a parameter has to be copied into one first")
]] FixedVariableChanged final {
    std::string name;                         ///< The name of the variable.

    [[=pretty_diagnostics::label("This declares it without mut")]]
    pretty_diagnostics::Span declaration_span; ///< Where the variable is declared.

    [[=pretty_diagnostics::label("This changes it")]]
    pretty_diagnostics::Span assignment_span;  ///< Where the variable gets a new value.
};

// NOLINTEND(readability-redundant-member-init)
} // namespace arkoi::reports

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
