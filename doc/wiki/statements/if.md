[//]: # (This file was generated from: $package$ using the documentation_builder package)
# If
Conditionally render content using `if`, optional `else`, and `endif`.
```
{{ if condition }}Text and/or statement blocks that render if condition is true.{{ else }}Text and/or statement blocks that render if condition is false.{{ endif }}
```
{{if ... }} starts the if statement
condition is any boolean expression (see expression grammar)
{{else}} is optional (fallback section)
{{endif}} closes the if statement


Example: {{ if user.isActive }}Active{{ else }}Inactive{{ endif }}
variables: {user: {isActive: false}}
should render: 'Inactive'
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/if_statement_test.dart">if_statement_test.dart</a>