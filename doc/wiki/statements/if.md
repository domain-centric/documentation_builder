[//]: # (This file was generated from: $package$ using the documentation_builder package)
# If
Conditionally render content using `if`, optional `elseif`, optional `else`, and `endif`.
> **Syntax**
> ```
> {{ if condition }}
> Text and/or statement blocks that render if condition is true.
> {{ else }}
> Text and/or statement blocks that render if condition is false.
> {{ endif }}
> ```
> * Use **if** followed by a boolean expression to specify a block to be rendered, if a specified condition is true
> * Use **else** to specify a block to be rendered, if the same condition is false
> * Use **elseif** to specify a new condition to test, if the first condition is false
> * Use **endif** to close the if statement

> **Example**
> ```
> {{ isActive = false }}
> {{ if isActive }}Active{{ else }}Inactive{{ endif }}
> ```
> should render: 'Inactive'<br>

> **Example**
> ```
> {{ condition1 = false }}
> {{ condition2 = true }}
> {{ if condition1 }}
> This block is rendered if condition1 is true
> {{ elseif condition2 }}
> This block is rendered if condition1 is false and condition2 is true
> {{ else }}
> This block is rendered if condition1 and condition2 are false
> {{ endif }}
> ```
> should render: 'This block is rendered if condition1 is false and condition2 is true<br>
> '<br>

Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/if_statement_test.dart">if_statement_test.dart</a>