(variable) @variable
(field) @variable.member
(field_identifier) @variable.member

(function_call
  function: (identifier) @function)

(method_call
  method: (selector_expression
    field: (field_identifier) @function.method))

(method_call
  method: (field
    name: (identifier) @function.method))

((identifier) @function.builtin
  (#match? @function.builtin "^(and|call|html|index|slice|js|len|not|or|print|printf|println|urlquery|eq|ne|lt|le|gt|ge)$"))

[
  "if"
  "else"
  "range"
  "with"
  "end"
  "template"
  "define"
  "block"
  "break"
  "continue"
] @keyword

[
  "|"
  ":="
  "="
] @operator

[
  "{{"
  "}}"
  "{{-"
  "-}}"
] @punctuation.special

[
  "("
  ")"
] @punctuation.bracket

[
  "."
  ","
] @punctuation.delimiter

[
  (interpreted_string_literal)
  (raw_string_literal)
  (rune_literal)
] @string

(escape_sequence) @string.escape

[
  (int_literal)
  (float_literal)
  (imaginary_literal)
] @number

[
  (true)
  (false)
] @boolean

(nil) @constant.builtin

(comment) @comment
