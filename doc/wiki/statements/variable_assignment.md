[//]: # (This file was generated from: $package$ using the documentation_builder package)
# Variable assignment
Assign a value to a variable.
> **Syntax**
> ```
> {{ variableName = expression }}
> ```
> variableName is the name of the variable to assign to (must be a valid identifier)
> = is the assignment operator
> expression is any valid expression (see expression grammar) and any supported data type
> 

> **Example**
> ```
> {{ name = "World" }}
> ```
> should render: Nothing<br>

> **Example**
> ```
> {{ name = "World" }}Hello {{ name }}.
> ```
> should render: 'Hello World.'<br>

Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/assignment_statement_test.dart">assignment_statement_test.dart</a>