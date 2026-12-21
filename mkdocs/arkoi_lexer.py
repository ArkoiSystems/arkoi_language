from pygments.token import Comment, Keyword, Name, Number, Operator, String, Text
from pygments.lexer import RegexLexer

class ArkoiLexer(RegexLexer):
    name      = "Arkoi"
    aliases   = ["arkoi"]
    filenames = ["*.ark", "*.arkoi"]
    mimetypes = ["text/x-arkoi"]

    tokens = {
        "root": [
            (r"\s+", Text),
            (r"#.*?$", Comment.Single),
            (r'"([^"\\]|\\.)*"', String.Double),
            (r"'([^'\\]|\\.)'", String.Char),
            (r"\b(true|false)\b", Keyword.Constant),
            (r"\b(fun|if|else|while|return)\b", Keyword),
            (r"@[a-zA-Z_][a-zA-Z0-9_]*", Name.Class),
            (r"\b(?:s|u)(?:8|16|32|64|size)\b|\bf(?:32|64)\b|\bbool\b", Name.Builtin),
            (r"0[xX][0-9a-fA-F_]+(\.[0-9a-fA-F_]+([pP][+-]?[0-9_]+)?|[pP][+-]?[0-9_]+)", Number.Float),
            (r"0[xX][0-9a-fA-F_]+", Number.Hex),
            (r"0[oO][0-7_]+", Number.Oct),
            (r"0[bB][01_]+", Number.Bin),
            (r"[0-9][0-9_]*(\.[0-9][0-9_]*([eE][+-]?[0-9_]+)?|[eE][+-]?[0-9_]+)", Number.Float),
            (r"[0-9][0-9_]*", Number.Integer),
            (r"==|!=|<=|>=|&&|\|\||[+\-*/<>:=,(){}\[\]]", Operator),
            (r"[A-Za-z_][A-Za-z0-9_]*", Name),
            (r".", Text),
        ]
    }
