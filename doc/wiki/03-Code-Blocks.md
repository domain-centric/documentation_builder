[//]: # (This file was generated from: doc/template/doc/wiki/03-Code-Blocks.md.template using the documentation_builder package)
Templates that are processed by [template_engine](https://pub.dev/packages/template_engine) are made out of different blocks:
* Text blocks: static template text that is not a code block
* Code blocks:
  * statement blocks: perform an action
  * expression blocks: produce a value

A code block:
* Starts with some bracket and/or character combination, e.g.: {{
* Followed by statement or expression syntax
* Ends with some closing bracket and/or character combination, e.g.: }}
### Code block delimiters
By default the [template_engine](https://pub.dev/packages/template_engine) code blocks start with {{ and end with }} 
brackets, just like the popular template engines 
[Mustache](https://mustache.github.io/) and 
[Handlebars](https://handlebarsjs.com).

You can also define alternative code block delimiters in the [template_engine](https://pub.dev/packages/template_engine) 
constructor grammar parameter. See Grammar.codeBlockDelimiter

It is recommended to use a start and end combination that is not used 
elsewhere in your templates, e.g.: Do not use < > as code block start and end 
if your template contains HTML or XML

## Expressions
An expression is something that produces a value. 
Examples are: 
* variables
* constants
* function calls
* data type literals (e.g. numbers, strings, lists, maps)
  * property access
  * method calls
  * operators
* or a combination of all of the above

Expressions can be used:
* inside statements (e.g. the condition of an if statement or the value of an assignment statement)
* as an expression code block, e.g. {{ sin(pi) }}

You can define your own expression grammar or modify or add tot the standard [template_engine](https://pub.dev/packages/template_engine) grammar.
* <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_data_type_test.dart">custom_data_type_test.dart</a>
  * <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_property_test.dart">custom_property_test.dart</a>
  * <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_method_test.dart">custom_method_test.dart</a>
  * <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_operator_test.dart">custom_operator_test.dart</a>
* <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/constant/custom_constant_test.dart">custom_constant_test.dart</a>
* <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/custom_function_test.dart">custom_function_test.dart</a>
