[(comment) (single_line_comment)] @comment
[(sassdoc_block) (sassdoc_delimiter)] @comment.line.documentation

[
 "~"
 ">"
 "+"
 "-"
 "*"
 "/"
 "="
 "^="
 "|="
 "~="
 "$="
 "*="
 "=="
 "!="
 "<"
 "<="
 ">="
 "|"
 (range_operator)
] @operator

(binary_expression "%" @operator)

[
  "in"
  "and"
  "or"
  "not"
  "only"
] @operator.control

[
  "@at-root"
  "@charset"
  "@container"
  "@counter-style"
  "@debug"
  "@error"
  "@extend"
  "@font-face"
  "@font-feature-values"
  "@font-palette-values"
  "@keyframes"
  "@layer"
  "@media"
  "@mixin"
  "@page"
  "@position-try"
  "@property"
  "@scope"
  "@starting-style"
  "@supports"
  "@view-transition"
  "@warn"
  (at_keyword)
  (margin_at_keyword)
  (font_feature_value_keyword)
] @constant.builtin

[
  "@import"
  "@include"
  "@forward"
  "@use"
] @keyword.control.import
(as_clause "as" @keyword.control.import)
(with_clause "with" @keyword.control.import)
(visibility_clause ["hide" "show"] @keyword.control.import)

[
  "@if"
  "@else"
] @keyword.control.conditional

[
  "@each"
  "@for"
  "@while"
] @keyword.control.repeat

"@return" @keyword.control.return

"@function" @function.method
"@namespace" @namespace

(property_name) @variable.other.member

((property_name) @variable
 (#match? @variable "^--"))
((plain_value) @variable
 (#match? @variable "^--"))

(tag_name) @tag
(universal_selector) @tag
(attribute_selector (plain_value) @string)
(nesting_selector) @variable.other.member
(pseudo_element_selector) @attribute
(pseudo_class_selector) @attribute
(page_pseudo_class) @attribute

(identifier) @variable
(class_name) @label
(id_name) @label
(placeholder_name) @label
(namespace_name) @namespace
(module) @namespace

(feature_name) @variable.other.member
(variable_name) @variable.other.member
(variable_value) @variable.other.member
(argument_name) @variable.parameter
(selectors) @variable.other.member

(attribute_name) @attribute

(function_name) @function
(mixin_name) @function

(to) @keyword
(from) @keyword
(important) @keyword
(default) @keyword
(global) @keyword
(optional) @keyword

(string_value) @string
(color_value) @string.special

(boolean_value) @constant.builtin.boolean
(null_value) @constant.builtin

(integer_value) @constant.numeric.integer
(float_value) @constant.numeric.float
(unit) @type

"#" @punctuation.delimiter
"," @punctuation.delimiter
