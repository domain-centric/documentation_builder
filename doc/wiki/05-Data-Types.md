[//]: # (This file was generated from: doc/template/doc/wiki/05-Data-Types.md.template using the documentation_builder package)
A [data type](https://en.wikipedia.org/wiki/Data_type) defines what the possible values an expression, such as a variable, operator or a function call, might use.

The following DataTypes are supported (click on the links below for more information):
* <a id="include-in-toc">[bool](data_types/bool.md)</a>
* <a id="include-in-toc">[int](data_types/int.md)</a>
* <a id="include-in-toc">[double](data_types/double.md)</a>
* <a id="include-in-toc">[num](data_types/num.md)</a>
* <a id="include-in-toc">[String](data_types/string.md)</a>
* <a id="include-in-toc">[List](data_types/list.md)</a>
* <a id="include-in-toc">[Set](data_types/set.md)</a>
* <a id="include-in-toc">[Map](data_types/map.md)</a>



DataTypes can have properties, methods, and operators.
## Properties
A property exposes a value belonging to a DataType. Unlike a method, a property is accessed without parentheses.

For example: {{person.name}}

### Custom Properties
Custom properties can be added to a grammar with `withAdditionalProperties()`.
See <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_property_test.dart">custom_property_test.dart</a>
## Methods
A [method](https://en.wikipedia.org/wiki/Method_(computer_programming)) is a function or procedure tied to a DataType that defines what that DataType can do. While an DataType's properties or attributes hold its data (state), its methods define its behavior.
A method can be used after an expression value and a . (dot) operator, 

In example: {{'hello'.toUpperCase()}}
Should render: 'HELLO'

### Parameters and Arguments
**Parameter & argument names:**
* are [case unsensitive sensitive](https://en.wikipedia.org/wiki/Case_sensitivity)
* must start with a letter, optionally followed by letters and or digits.
* preferred convention: prefer to use [lowerCamelCase](https://en.wikipedia.org/wiki/Camel_case)
* must be unique and does not match reserved key words (e.g. statements and constants)

**Parameters vs Arguments**
* Parameters are the names used in the method definition.
* Arguments are the actual values passed when calling the method.

**Parameters:**
* A method can have zero or more parameters
* Parameters are defined as either mandatory or optional
* Optional parameters can have a default value

**Arguments:**
* Multiple arguments are separated with a comma, e.g.: 
single argument: `'Hello'.right(2)` multiple arguments: `'Telephone'.replaceFirst('phone','vision')`
* There are different types of arguments
  * Positional Arguments: These are passed in the order the function defines them. e.g.: 
`'Telephone'.replaceFirst('phone','vision')`
  * Named Arguments: You can specify which parameter you're assigning a value to, regardless of order. e.g.: 
`'Telephone'.replaceFirst(from:'phone',to:'vision')`
* Arguments can set a parameter value only once
* You can mix positional arguments and named arguments, but positional arguments must come first
* Named arguments remove ambiguity: If you want to skip an optional argument or specify one out of order, you must name it explicitly

**Argument values:**
* must match the expected parameter type. e.g. `area(length='hello', width='world')` will result in a error
* may be a expression such as a variable, constant, operation, function, or combination. e.g. `cos(2*pi)`


### Custom Methods
Custom methods can be added to a grammar with `withAdditionalMethods()`.
See <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_method_test.dart">custom_method_test.dart</a>
## Operators
An [operator](https://en.wikipedia.org/wiki/Operator_(computer_programming)) is a symbol or keyword that performs an operation on one or more values (operands).

Operators can be combined, e.g.: 3 + 4 - 2, which results in 5.

Operators are processed in a specific order, e.g.: 3 + 2 * 5, which results in 2 * 5 = 10 + 3 = 13

You can change the order that operators are processed with parentheses, e.g.: (3 + 2) * 5, which results in 3 + 2 = 5 * 5 =25

This order that operators are processed is the order of the documentation (first documented has highest priority).

You can change the order that operators are processed with parentheses, e.g.: (3 + 2) * 5, which results in 3 + 2 = 5 * 5 =25
### Custom operators
Custom operators can be added to a grammar with:
* withAdditionalUnaryOperators()
* withAdditionalBinaryOperators()

Example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_operator_test.dart">custom_operator_test.dart</a>
## Custom data types
You can use the data types that are packaged with Template Engine, but you can also add or replace these with your own custom made data types. This is done by creating your own TemplateEngineConfiguration or adding to it using the withAdditionalDataTypes() method

Example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/custom_data_type_test.dart">custom_data_type_test.dart</a>
