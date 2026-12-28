[//]: # (This file was generated from: $package$ using the documentation_builder package)
# String
A form of data containing a sequence of characters
```
{{'Hello'}} or {{"Hello"}}
```
A string is declared with a chain of characters, surrounded by two single (') or double (") quotes to indicate the start and end of a string. In example: 'Hello' or "Hello"

Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/string_test.dart">string_test.dart</a>
## Properties
**type ➔ [String](string.md)**<br>Returns 'String'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/properties/type_test.dart">type_test.dart</a><br>

**length ➔ [int](int.md)**<br>Returns the length of a string in number of characters.<br>Example: {{"Hello".length}} should render: '5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/properties/length_test.dart">length_test.dart</a><br>

## Methods
**toString() ➔ [String](string.md)**<br>Returns the string representation of the object<br>Example: {{12.5.toString()}} should render: '12.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart">to_string_test.dart</a><br>

**toNumber() ➔ [num](num.md)**<br>Returns a string as a number (int or double). <br>Example: {{"123".toNumber()}} should render: '123'<br>
Example: {{"12.3".toNumber()}} should render: '12.3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_number_test.dart">to_number_test.dart</a><br>

**toUpperCase() ➔ [String](string.md)**<br>Returns a string where all characters are in upper case<br>Example: {{"HELlo".toUpperCase()}} should render: 'HELLO'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_lower_case_test.dart">to_lower_case_test.dart</a><br>

**toLowerCase() ➔ [String](string.md)**<br>Returns a string where all characters are in lower case<br>Example: {{"HELlo".toLowerCase()}} should render: 'hello'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_lower_case_test.dart">to_lower_case_test.dart</a><br>

**toCamelCase() ➔ [String](string.md)**<br>Returns a string converted to camelCase<br>Example: {{"Hello world".toCamelCase()}} should render: 'helloWorld'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_camel_case_test.dart">to_camel_case_test.dart</a><br>

**toConstantCase() ➔ [String](string.md)**<br>Returns a string converted to CONSTANT_CASE<br>Example: {{"Hello world".toConstantCase()}} should render: 'HELLO_WORLD'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_constant_case_test.dart">to_constant_case_test.dart</a><br>

**toSentenceCase() ➔ [String](string.md)**<br>Returns a string converted to sentence case<br>Example: {{"hello_world".toSentenceCase()}} should render: 'Hello world'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_sentence_case_test.dart">to_sentence_case_test.dart</a><br>

**toSnakeCase() ➔ [String](string.md)**<br>Returns a string converted to snake_case<br>Example: {{"Hello World".toSnakeCase()}} should render: 'hello_world'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_snake_case_test.dart">to_snake_case_test.dart</a><br>

**toDotCase() ➔ [String](string.md)**<br>Returns a string converted to dot.case<br>Example: {{"Hello World".toDotCase()}} should render: 'hello.world'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_dot_case_test.dart">to_dot_case_test.dart</a><br>

**toParamCase() ➔ [String](string.md)**<br>Returns a string converted to param-case<br>Example: {{"Hello World".toParamCase()}} should render: 'hello-world'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_param_case_test.dart">to_param_case_test.dart</a><br>

**toPathCase() ➔ [String](string.md)**<br>Returns a string converted to path/case<br>Example: {{"Hello World".toPathCase()}} should render: 'hello/world'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_path_case_test.dart">to_path_case_test.dart</a><br>

**toPascalCase() ➔ [String](string.md)**<br>Returns a string converted to PascalCase<br>Example: {{"hello world".toPascalCase()}} should render: 'HelloWorld'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_pascal_case_test.dart">to_pascal_case_test.dart</a><br>

**toHeaderCase() ➔ [String](string.md)**<br>Returns a string converted to Header-Case<br>Example: {{"hello world".toHeaderCase()}} should render: 'Hello-World'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_header_case_test.dart">to_header_case_test.dart</a><br>

**toTitleCase() ➔ [String](string.md)**<br>Returns a string converted to Title Case<br>Example: {{"hello_world".toTitleCase()}} should render: 'Hello World'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/to_title_case_test.dart">to_title_case_test.dart</a><br>

**escapeXmlText() ➔ [String](string.md)**<br>Escapes a string for use as XML text content by replacing &, <, and ><br>Example: {{'Tom & <Jerry>'.escapeXmlText()}} should render: 'Tom &amp; &lt;Jerry&gt;'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/escape_xml_text_test.dart">escape_xml_text_test.dart</a><br>

**escapeXmlAttribute() ➔ [String](string.md)**<br>Escapes a string for use as an XML attribute value by replacing &, <, >, quotes, and apostrophes<br>Example: {{"Tom & <Jerry>".escapeXmlAttribute()}} should render: 'Tom &amp; &lt;Jerry&gt;'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/escape_xml_attribute_test.dart">escape_xml_attribute_test.dart</a><br>

**trim() ➔ [String](string.md)**<br>Returns a string without any leading and trailing whitespace<br>Example: {{"  Hello  ".trim()}} should render: 'Hello'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/trim_test.dart">trim_test.dart</a><br>

**trimLeft() ➔ [String](string.md)**<br>Returns a string without any leading whitespace<br>Example: {{"  Hello  ".trimLeft()}} should render: 'Hello  '<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/trim_left_test.dart">trim_left_test.dart</a><br>

**trimRight() ➔ [String](string.md)**<br>Returns a string without any trailing whitespace<br>Example: {{"  Hello  ".trimRight()}} should render: '  Hello'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/trim_right_test.dart">trim_right_test.dart</a><br>

**padLeft(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [int](int.md) width, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: ' ' [String](string.md) padding) ➔ [String](string.md)**<br>Returns a string with padding added to the left<br>Parameter width: The total width of the resulting string<br>Parameter padding: The string to use for padding<br>Example: {{"Hello".padLeft(7)}} should render: '  Hello'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/pad_left_test.dart">pad_left_test.dart</a><br>

**padRight(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [int](int.md) width, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: ' ' [String](string.md) padding) ➔ [String](string.md)**<br>Returns a string with padding added to the right<br>Parameter width: The total width of the resulting string<br>Parameter padding: The string to use for padding<br>Example: {{"Hello".padRight(7)}} should render: 'Hello  '<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/pad_right_test.dart">pad_right_test.dart</a><br>

**subString(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [int](int.md) start, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [int](int.md) end) ➔ [String](string.md)**<br>Returns a substring of the string<br>Parameter start: The starting index of the substring (0=first character)<br>Parameter end: The ending index of the substring<br>Example: {{"12345".subString(0, 2)}} should render: '12'<br>
Example: {{"12345".subString(1, 4)}} should render: '234'<br>
Example: {{"12345".subString(3)}} should render: '45'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/sub_string_test.dart">sub_string_test.dart</a><br>

**split(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](string.md) pattern) ➔ [List](list.md)<[String](string.md)>**<br>Returns a list of strings obtained by splitting the string at each occurrence of the pattern<br>Parameter pattern: The pattern to split the string by<br>Example: {{"Hello world".split(" ")}} should render: '[Hello, world]'<br>
Example: {{"Hello world".split("")}} should render: '[H, e, l, l, o,  , w, o, r, l, d]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/split_test.dart">split_test.dart</a><br>

**replaceFirst(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](string.md) from, <br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](string.md) to) ➔ [String](string.md)**<br>Returns a string with the first occurrence of a substring replaced<br>Parameter from: The string to replace<br>Parameter to: The string to replace with<br>Example: {{'Hello ! !'.replaceFirst('!','world')}} should render: 'Hello world !'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/replace_first_test.dart">replace_first_test.dart</a><br>

**replaceAll(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](string.md) from, <br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](string.md) to) ➔ [String](string.md)**<br>Returns a string with all occurrences of a substring replaced<br>Parameter from: The string to replace<br>Parameter to: The string to replace with<br>Example: {{'Hello ??'.replaceAll('?','!')}} should render: 'Hello !!'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/replace_all_test.dart">replace_all_test.dart</a><br>

**startsWith(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](string.md) pattern, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 0 [int](int.md) index) ➔ [bool](bool.md)**<br>Returns a boolean indicating if the string starts with the specified pattern<br>Parameter pattern: The pattern to check if the string starts with<br>Parameter index: The index to check if the string starts with<br>Example: {{'Hello world'.startsWith('Hello')}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/starts_with_test.dart">starts_with_test.dart</a><br>

**endsWith(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](string.md) pattern) ➔ [bool](bool.md)**<br>Returns a boolean indicating if the string ends with the specified pattern<br>Parameter pattern: The pattern to check if the string ends with<br>Example: {{'Hello world'.endsWith('world')}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/ends_with_test.dart">ends_with_test.dart</a><br>

**indexOf(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](string.md) pattern, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 0 [int](int.md) start) ➔ [int](int.md)**<br>Returns the index of the first occurrence of the specified pattern in the string. It returns -1 if the pattern is not found.<br>Parameter pattern: The text to search for in the string<br>Parameter start: The index to start searching from<br>Example: {{'Hello world'.indexOf('lo')}} should render: '3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/methods/index_of_test.dart">index_of_test.dart</a><br>

## Operators
**Operator == <a id="data-type">Object</a> ➔ <a id="data-type">Object</a>**<br>Checks if two values are equal<br>
Example: {{5==2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/equals_test.dart">equals_test.dart</a><br>

**Operator != <a id="data-type">Object</a> ➔ [bool](bool.md)**<br>Checks if two values are not equal<br>
Example: {{4!=2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart">not_equals_test.dart</a><br>

**Operator + [String](string.md) ➔ [String](string.md)**<br>Concatenates two strings<br>
Example: {{"Hel"+"lo"}} should render: 'Hello'<br>

**Operator * [int](int.md) ➔ [String](string.md)**<br>Repeats a string<br>
Example: {{"Hello"*3}} should render: 'HelloHelloHello'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/operators/string_multiply_test.dart">string_multiply_test.dart</a><br>

**Operator & [String](string.md) ➔ [String](string.md)**<br>Concatenates two strings<br>
Example: {{"Hel"&"lo"}} should render: 'Hello'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/string/operators/string_concatenate_test.dart">string_concatenate_test.dart</a><br>

