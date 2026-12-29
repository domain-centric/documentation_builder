[//]: # (This file was generated from: $package$ using the documentation_builder package)
# Comment
A comment statement is a placeholder for comments for developers. A comment statement is ignored during rendering and does not effect the output.
```
{{ // This is a comment }}
```
Comments start with `//` and continue until the end of the line. For multiline comments, you can use multiple lines starting with `//`.

Example: {{ // This is a comment }} should render: Nothing
Example: {{  // This is a<br>      multiline comment }} should render: Nothing
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/comment_statement_test.dart">comment_statement_test.dart</a>