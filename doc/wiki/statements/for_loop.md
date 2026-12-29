[//]: # (This file was generated from: $package$ using the documentation_builder package)
# For loop
A numeric for loop using `for` and `next`.
```
{{ for i = 1 to 10 }}...{{ next i }}
```
Loop from start to end (inclusive). The loop variable is available inside the loop body and optionally checked on the matching `next`.

Example: {{ for i = 1 to 3 }}{{ i }}{{ next i }} should render: '123'
Example: {{ for i = 7 to 4 }}{{ i }}{{ next i }} should render: '7654'
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/for_statement_test.dart">for_statement_test.dart</a>