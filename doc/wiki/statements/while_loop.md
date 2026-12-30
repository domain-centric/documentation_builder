[//]: # (This file was generated from: $package$ using the documentation_builder package)
# While loop
Loop while a condition is true using `while ... do` and `endwhile`.
> **Syntax**
> ```
> {{ while condition do }}...{{ endwhile }}
> ```
> Evaluate condition before each loop iteration. Continue looping while the condition is truthy. Terminate the loop with `endwhile`.

> **Example**
> ```
> {{ count = 0 }}{{ while count < 3 do }}{{ count = count + 1 }}{{ count }}{{ endwhile }}
> ```
> should render: '123'<br>

Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/while_statement_test.dart">while_statement_test.dart</a>