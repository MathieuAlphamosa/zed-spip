; SPIP syntax highlighting for Zed
; IMPORTANT: Only use token-level or field-level captures.
; Never capture entire compound nodes like (loop_open) @keyword
; as this causes infinite memory consumption in Zed.

; ── Param text ──
; Literal text inside { }. Balises, filters and translations nested in params
; are real nodes and keep their own colors, at any depth.
; Must stay first: more specific captures below override it.
(param_text) @attribute
(param_group "{" @attribute)
(param_group "}" @attribute)

; ── Comments ──
(comment) @comment
"[(#REM)" @comment

; ── Loops (Boucles) ──
; All loop tokens share @keyword color
"<BOUCLE_" @keyword
"</BOUCLE_" @keyword
"<B_" @keyword
"</B_" @keyword
"<//B_" @keyword
; Parties toujours affichées <BB_x> et boucles numérotées <BOUCLE0>
"<BB_" @keyword
"</BB_" @keyword
"<BOUCLE" @keyword
"</BOUCLE" @keyword
"<B" @keyword
"</B" @keyword
"<BB" @keyword
"</BB" @keyword
"<//B" @keyword

(loop_open name: (loop_name) @keyword)
(loop_close name: (loop_name) @keyword)
(loop_conditional_open name: (loop_name) @keyword)
(loop_conditional_close name: (loop_name) @keyword)
(loop_alternative name: (loop_name) @keyword)

; Loop closing tokens
(loop_open ">" @keyword)
(loop_open "?" @keyword)
(loop_close ">" @keyword)
(loop_conditional_open ">" @keyword)
(loop_conditional_close ">" @keyword)
(loop_alternative ">" @keyword)

; Loop type stays distinct
(loop_open type: (loop_type) @type)
(loop_open "(" @keyword)
(loop_open ")" @keyword)

; ── Criteria ──
(criteria "{" @keyword)
(criteria "}" @keyword)

; ── Include ──
"<INCLURE" @keyword.import
(include_tag "/>" @keyword.import)
(loop_open "/>" @keyword)
(include_tag ">" @keyword.import)
(include_param_block "{" @keyword.import)
(include_param_block "}" @keyword.import)
(include_params (param_text) @string.special)

; ── Multilingual ──
"<multi>" @keyword
"</multi>" @keyword
(lang_code) @constant
(lang_code_brace) @constant
(multi_text) @string

; ── Translations ──
"<:" @keyword
":>" @keyword
":/>" @keyword
(translation name: (translation_name) @string.special.symbol)
(translation_params "{" @keyword)
(translation_params "}" @keyword)

; ── Balises (Tags) ──
; #, (#, balise_name, namespace, ), [, ] all share @variable color
"(#" @variable
"#" @variable
(balise name: (balise_name) @variable)
(balise_shorthand name: (balise_name) @variable)
(balise namespace: (balise_namespace) @variable)
(balise_shorthand namespace: (balise_namespace) @variable)
(balise ")" @variable)
(balise_star) @variable

; ── Balise parameters ──
; {, } are @variable (part of the balise), literal content is @attribute
(balise_params "{" @variable)
(balise_params "}" @variable)

; ── Shorthand balise parameters ──
; {, } are @variable (part of the balise), literal content is @attribute
(shorthand_lbrace) @variable
(shorthand_params "}" @variable)

; ── Filters ──
"|" @punctuation.delimiter
(filter name: (filter_name) @function.method)

; Special filters |oui and |non
((filter name: (filter_name) @function.builtin)
  (#match? @function.builtin "^(oui|non)$"))

; Filter params: {, } use filter color, literal content uses @attribute
(filter_params "{" @function.method)
(filter_params "}" @function.method)

; ── Conditional brackets ──
; [ and ] around balises share the variable color
(conditional_open) @variable
(conditional_close) @variable
