[//]: # (This file was generated from: $package$ using the documentation_builder package)
# bool
A form of data with only two possible values: true or false
```
{{true}}  {{false}}
```
A boolean is declared with the word true or false (case un-sensitive).

Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/boolean/boolean_test.dart">boolean_test.dart</a>
## Properties
**type ➔ [String](string.md)**<br>Returns 'bool'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/properties/type_test.dart">type_test.dart</a><br>

## Methods
**toString() ➔ [String](string.md)**<br>Returns the string representation of the object<br>Example: {{12.5.toString()}} should render: '12.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart">to_string_test.dart</a><br>

## Operators
**Operator ! ➔ [bool](bool.md)**<br>Prefix to invert a booleanExample: {{!true}} should render: 'false'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/boolean/operators/not_test.dart">not_test.dart</a><br>

**Operator & [bool](bool.md) ➔ [bool](bool.md)**<br>Logical AND operation<br>
Example: {{true&true}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/boolean/operators/bool_and_test.dart">bool_and_test.dart</a><br>

**Operator | [bool](bool.md) ➔ [bool](bool.md)**<br>Logical OR operation<br>
Example: {{false|true}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/boolean/operators/bool_or_test.dart">bool_or_test.dart</a><br>

**Operator ^ [bool](bool.md) ➔ [bool](bool.md)**<br>Logical XOR operation<br>
Example: {{true^false}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/boolean/operators/bool_xor_test.dart">bool_xor_test.dart</a><br>

**Operator == <a id="data-type">Object</a> ➔ <a id="data-type">Object</a>**<br>Checks if two values are equal<br>
Example: {{5==2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/equals_test.dart">equals_test.dart</a><br>

**Operator != <a id="data-type">Object</a> ➔ [bool](bool.md)**<br>Checks if two values are not equal<br>
Example: {{4!=2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart">not_equals_test.dart</a><br>

