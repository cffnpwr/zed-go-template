(define_action
  "define" @context
  name: [
    (interpreted_string_literal)
    (raw_string_literal)
  ] @name) @item

(block_action
  "block" @context
  name: [
    (interpreted_string_literal)
    (raw_string_literal)
  ] @name) @item

(template_action
  "template" @context
  name: [
    (interpreted_string_literal)
    (raw_string_literal)
  ] @name) @item
