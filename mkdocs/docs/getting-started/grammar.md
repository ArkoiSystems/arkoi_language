# Grammar

This page describes the structural grammar of Arkoi. It shows the core forms used by the language and the way those forms fit together.

`NEWLINE` is the end of a line. `INDENT` and `DEDENT` are the start and the end of lines that are indented by four more spaces. Empty lines and comments are ignored.

## Program structure

```ebnf
program             = { function_definition | extern_function } ;
function_definition = "fun" [ "[" calling_convention "]" ] identifier "(" [ parameter_list ] ")" type_annotation ":"
                      NEWLINE block ;
extern_function     = "extern" "fun" "[" calling_convention "]" identifier "(" [ parameter_list ] ")"
                      type_annotation NEWLINE ;
calling_convention  = "arkoi" | "c" ;
parameter_list      = parameter { "," parameter } ;
parameter           = identifier type_annotation ;
type_annotation     = "@" ( type_name | "*" "u8" ) ;
type_name           = "s8" | "u8" | "s16" | "u16" | "s32" | "u32" | "s64" | "u64"
                    | "ssize" | "usize" | "f32" | "f64" | "bool" ;
block               = INDENT statement { statement } DEDENT ;
```

## Statements

```ebnf
statement            = variable_declaration NEWLINE
                     | assignment NEWLINE
                     | function_call NEWLINE
                     | return_statement NEWLINE
                     | if_statement
                     | while_statement ;
variable_declaration = [ "mut" ] identifier ( "@" "auto" | type_annotation ) "=" expression ;
assignment           = identifier "=" expression ;
return_statement     = "return" expression ;
if_statement         = "if" expression ":" body [ "else" ( if_statement | ":" body ) ] ;
while_statement      = "while" expression ":" body ;
body                 = NEWLINE block | statement ;
```

## Expressions

```ebnf
expression    = logical_or ;
logical_or    = logical_and { "or" logical_and } ;
logical_and   = logical_not { "and" logical_not } ;
logical_not   = "not" logical_not | equality ;
equality      = comparison { ( "==" | "!=" ) comparison } ;
comparison    = term { ( "<" | "<=" | ">" | ">=" ) term } ;
term          = factor { ( "+" | "-" | "+%" | "-%" ) factor } ;
factor        = unary { ( "*" | "*%" | "/" ) unary } ;
unary         = ( "+" | "-" ) unary | primary ;
primary       = conversion
              | number
              | text
              | "true" | "false"
              | identifier
              | function_call
              | "(" expression ")" ;
function_call = identifier "(" [ expression { "," expression } ] ")" ;
conversion    = type_annotation "(" expression ")" ;
```

## Names, numbers and texts

There is no whitespace inside of these.

```ebnf
identifier      = ( letter | "_" ) { letter | digit | "_" } ;
number          = [ "+" | "-" ] ( decimal | hexadecimal | octal | binary ) | character ;
decimal         = digits [ "." digits ] [ ( "e" | "E" ) [ "+" | "-" ] digits ] ;
hexadecimal     = "0" ( "x" | "X" ) hex_digits [ "." hex_digits ] [ ( "p" | "P" ) [ "+" | "-" ] digits ] ;
octal           = "0" ( "o" | "O" ) octal_digit { [ "_" ] octal_digit } ;
binary          = "0" ( "b" | "B" ) binary_digit { [ "_" ] binary_digit } ;
digits          = digit { [ "_" ] digit } ;
hex_digits      = hex_digit { [ "_" ] hex_digit } ;
character       = "'" ( ascii_character | escape_sequence ) "'" ;
text            = '"' { text_character | escape_sequence } '"' ;
escape_sequence = "\" ( "n" | "t" | "r" | "0" | "\" | "'" | '"' ) ;
```

## Notes

- A function definition is the top-level unit of compilation.
- Blocks group statements under functions and control-flow constructs. A block can't be empty.
- A function always needs an indented block, while `if`, `else` and `while` can also be followed by a single statement. Only a function with `extern` has no block, as it's defined elsewhere.
- A `text_character` is any character of UTF-8 except a double quote, a backslash and the end of the line. A text can't contain a zero byte, neither written directly nor as `\0`.
- A sign directly in front of a digit belongs to the number, unless it follows an operand. So `-5` is a number, but `x-5` is a subtraction.
- The names of types and the words `fun`, `extern`, `return`, `if`, `else`, `while`, `and`, `or`, `not`, `mut`, `auto`, `true` and `false` can't be used as identifiers.
- A parameter can't have `mut` in front of it yet. It's reserved for parameters that change the value of the caller, which come with ownership.
- `arkoi` and `c` only name a [calling convention](functions.md#calling-conventions) between the brackets, so they can still be used as identifiers.
