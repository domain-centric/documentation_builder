[//]: # (This file was generated from: $package$ using the documentation_builder package)
# For each loop
Iterate over an iterable or collection using `for each` and `next <variable>`.
```
{{ for each item in items }}...{{ next item }}
```
Iterate over each value in the provided iterable or collection. The loop variable is available inside the loop body and the closing `next` must use the same variable name.

Example: {{ for each item in items }}{{ item }}{{ next item }}
variables: {items: [A, B, C]}
should render: 'ABC'
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/for_each_statement_test.dart">for_each_statement_test.dart</a>