[//]: # (This file was generated from: $package$ using the documentation_builder package)
# Comment
A comment statement is a placeholder for comments for developers. A comment statement is ignored during rendering and does not effect the output.
> **Syntax**
> ```
> {{ // This is a comment }}
> ```
> A comment starts with `//` and continues until the end of the code block. 
> It is also allowed to start with `/*` and end with `*/`.

> **Example**
> ```
> {{ // This is a comment }}
> ```
> should render: Nothing<br>

> **Example**
> ```
> {{ // This is a 
>       multiline comment }}
> ```
> should render: Nothing<br>

> **Example**
> ```
> {{ /* This is a
>       multiline comment */ }}
> ```
> should render: Nothing<br>

Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/comment_statement_test.dart">comment_statement_test.dart</a>