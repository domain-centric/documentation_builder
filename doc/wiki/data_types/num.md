[//]: # (This file was generated from: $package$ using the documentation_builder package)
# num
A number can be a int or a double.
```
{{42}} or {{3.14}}
```
Numbers can be positive, negative, or hexadecimal. They can also have a fractional part.

Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/int/int_test.dart">int_test.dart</a>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/double/double_test.dart">double_test.dart</a>
## Properties
**type ➔ [String](string.md)**<br>Returns 'num'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/properties/type_test.dart">type_test.dart</a><br>

## Methods
**toString() ➔ [String](string.md)**<br>Returns the string representation of the object<br>Example: {{12.5.toString()}} should render: '12.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart">to_string_test.dart</a><br>

## Operators
**Operator + ➔ [num](num.md)**<br>Optional prefix for positive numbersExample: {{+3}} should render: '3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/positive_test.dart">positive_test.dart</a><br>

**Operator - ➔ [num](num.md)**<br>Prefix for a negative numberExample: {{-3}} should render: '-3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/negative_test.dart">negative_test.dart</a><br>

**Operator == <a id="data-type">Object</a> ➔ <a id="data-type">Object</a>**<br>Checks if two values are equal<br>
Example: {{5==2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/equals_test.dart">equals_test.dart</a><br>

**Operator != <a id="data-type">Object</a> ➔ [bool](bool.md)**<br>Checks if two values are not equal<br>
Example: {{4!=2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart">not_equals_test.dart</a><br>

**Operator + [num](num.md) ➔ [num](num.md)**<br>Adds two numbers<br>
Example: {{2+3}} should render: '5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_addition_test.dart">num_addition_test.dart</a><br>

**Operator - [num](num.md) ➔ [num](num.md)**<br>Subtracts two numbers<br>
Example: {{5-3}} should render: '2'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_subtract_test.dart">num_subtract_test.dart</a><br>

**Operator * [num](num.md) ➔ [num](num.md)**<br>Multiplies 2 numbers<br>
Example: {{2*3}} should render: '6'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_multiply_test.dart">num_multiply_test.dart</a><br>

**Operator / [num](num.md) ➔ [num](num.md)**<br>Divides 2 numbers<br>
Example: {{6/4}} should render: '1.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_divide_test.dart">num_divide_test.dart</a><br>

**Operator % [num](num.md) ➔ [num](num.md)**<br>Calculates the modulo (rest value of a division)<br>
Example: {{7%3}} should render: '1'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_modulo_test.dart">num_modulo_test.dart</a><br>

**Operator ** [num](num.md) ➔ [num](num.md)**<br>Calculates a number to the power of the exponent number<br>
Example: {{2**3}} should render: '8'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/num_power_test.dart">num_power_test.dart</a><br>

**Operator > [num](num.md) ➔ [bool](bool.md)**<br>Checks if the left value is greater than the right value<br>
Example: {{2>1}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/greater_than_test.dart">greater_than_test.dart</a><br>

**Operator >= [num](num.md) ➔ [bool](bool.md)**<br>Checks if the left value is greater than or equal to the right value<br>
Example: {{2>=2}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/greater_than_or_equal_test.dart">greater_than_or_equal_test.dart</a><br>

**Operator < [num](num.md) ➔ [bool](bool.md)**<br>Checks if the left value is less than the right value<br>
Example: {{1<2}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/less_than_test.dart">less_than_test.dart</a><br>

**Operator <= [num](num.md) ➔ [bool](bool.md)**<br>Checks if the left value is less than or equal to the right value<br>
Example: {{2<=2}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/number/operators/less_than_or_equal_test.dart">less_than_or_equal_test.dart</a><br>

