[//]: # (This file was generated from: $package$ using the documentation_builder package)
# Set
An unordered collection of unique objects.
```
{{Set(1, 2, 3)}}
```
Set() creates an empty set. Values can be supplied as constructor arguments.

Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/set_test.dart">set_test.dart</a>
## Properties
**type ➔ [String](string.md)**<br>Returns 'Set<dynamic>'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/properties/type_test.dart">type_test.dart</a><br>

**length ➔ [int](int.md)**<br>Returns the number of items (length) of a Set.<br>Example: {{numbers.length}}
variables: {numbers: {4, 5, 7}}
should render: '3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/properties/length_test.dart">length_test.dart</a><br>

**first ➔ <a id="data-type">dynamic</a>**<br>Returns the first item of a Set.<br>Example: {{numbers.first}}
variables: {numbers: {4, 5, 7}}
should render: '4'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/properties/first_test.dart">first_test.dart</a><br>

**last ➔ <a id="data-type">dynamic</a>**<br>Returns the last item of a Set.<br>Example: {{numbers.last}}
variables: {numbers: {4, 5, 7}}
should render: '7'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/properties/last_test.dart">last_test.dart</a><br>

**isEmpty ➔ [bool](bool.md)**<br>Returns true if the Set is empty, false otherwise.<br>Example: {{items.isEmpty}}
variables: {items: {}}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/properties/is_empty_test.dart">is_empty_test.dart</a><br>

**isNotEmpty ➔ [bool](bool.md)**<br>Returns true if the Set is not empty, false otherwise.<br>Example: {{items.isNotEmpty}}
variables: {items: {1, 2, 3}}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/properties/is_not_empty_test.dart">is_not_empty_test.dart</a><br>

## Methods
**toString() ➔ [String](string.md)**<br>Returns the string representation of the object<br>Example: {{12.5.toString()}} should render: '12.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart">to_string_test.dart</a><br>

**toList() ➔ [List](list.md)<<a id="data-type">dynamic</a>>**<br>Returns the elements of the Set as a List<br>Example: {{items.toList()}}
variables: {items: {1, 2, 3}}
should render: '[1, 2, 3]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/to_list_test.dart">to_list_test.dart</a><br>

**contains(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory <a id="data-type">dynamic</a> value) ➔ [bool](bool.md)**<br>Returns if a Set contains a given value<br>Parameter value: The value to remove from the Set<br>Example: {{items.contains(2)}}
variables: {items: {1, 2, 3}}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/contains_test.dart">contains_test.dart</a><br>

**add(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory <a id="data-type">dynamic</a> value) ➔ <a id="data-type">void</a>**<br>Returns the set with the added value<br>Parameter value: The value to add to the Set<br>Example: {{items.add(7)}}{{items}}
variables: {items: {1, 2, 3}}
should render: '{1, 2, 3, 7}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/add_test.dart">add_test.dart</a><br>

**addAll(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory <a id="data-type">Iterable</a><<a id="data-type">dynamic</a>> values) ➔ <a id="data-type">void</a>**<br>Adds all given values to the Set<br>Parameter values: The values to add to the Set<br>Example: {{items.addAll(values)}}{{items}}
variables: {items: {1, 2}, values: [2, 3, 4]}
should render: '{1, 2, 3, 4}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/add_all_test.dart">add_all_test.dart</a><br>

**remove(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory <a id="data-type">dynamic</a> value) ➔ <a id="data-type">void</a>**<br>Returns the set, where the value was removed<br>Parameter value: The value to remove from the Set<br>Example: {{items.remove(2)}}{{items}}
variables: {items: {1, 2, 3}}
should render: '{1, 3}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/remove_test.dart">remove_test.dart</a><br>

**removeAll(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory <a id="data-type">Iterable</a><<a id="data-type">dynamic</a>> values) ➔ <a id="data-type">void</a>**<br>Removes all given values from the Set<br>Parameter values: The values to remove from the Set<br>Example: {{items.removeAll(values)}}{{items}}
variables: {items: {1, 2, 3, 4}, values: [2, 3]}
should render: '{1, 4}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/remove_all_test.dart">remove_all_test.dart</a><br>

**clear() ➔ <a id="data-type">void</a>**<br>Returns the set, where all items are removed<br>Example: {{items.clear()}}{{items}}
variables: {items: {1, 2, 3}}
should render: '{}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/clear_test.dart">clear_test.dart</a><br>

**join(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: '' [String](string.md) separator) ➔ [String](string.md)**<br>Returns the Set items as a String, separated by the separator<br>Parameter separator: The separator to insert between the Set items<br>Example: {{items.join()}}
variables: {items: {apple, berry, cherry}}
should render: 'appleberrycherry'<br>
Example: {{items.join(", ")}}
variables: {items: {apple, berry, cherry}}
should render: 'apple, berry, cherry'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/set/methods/join_test.dart">join_test.dart</a><br>

## Operators
**Operator == <a id="data-type">Object</a> ➔ <a id="data-type">Object</a>**<br>Checks if two values are equal<br>
Example: {{5==2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/equals_test.dart">equals_test.dart</a><br>

**Operator != <a id="data-type">Object</a> ➔ [bool](bool.md)**<br>Checks if two values are not equal<br>
Example: {{4!=2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart">not_equals_test.dart</a><br>

