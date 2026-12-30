[//]: # (This file was generated from: $package$ using the documentation_builder package)
# For each loop
Iterate over an iterable or collection using `for each` and `next <variable>`.
> **Syntax**
> ```
> {{ for each item in items }}...{{ next item }}
> ```
> Iterate over each value in the provided iterable or collection. The loop variable is available inside the loop body and the closing `next` must use the same variable name.

> **Example**
> ```
> {{ items = List("A", "B", "C") }}
> {{ for each item in items }}{{ item }}{{ next item }}
> ```
> should render: 'ABC'<br>

> **Example**
> ```
> {{ items = List("A", "B", "C") }}
> {{ for each item in items }}
> Item: {{ item }}
> {{ next item }}
> ```
> should render: 'Item: A<br>
> Item: B<br>
> Item: C<br>
> '<br>

Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/statement/for_each_statement_test.dart">for_each_statement_test.dart</a>