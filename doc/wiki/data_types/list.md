[//]: # (This file was generated from: $package$ using the documentation_builder package)
# List
An indexable ordered collection of objects.
```
{{List(1, 2, 3)}}
```
List() creates an empty list. Values can be supplied as constructor arguments.

Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/list_test.dart">list_test.dart</a>
## Properties
**type ➔ [String](string.md)**<br>Returns 'List<dynamic>'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/properties/type_test.dart">type_test.dart</a><br>

**length ➔ [int](int.md)**<br>Returns the number of items (length) of a List.<br>Example: {{numbers.length}}
variables: {numbers: [4, 5, 7]}
should render: '3'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/properties/length_test.dart">length_test.dart</a><br>

**first ➔ <a id="data-type">dynamic</a>**<br>Returns the first item of a List.<br>Example: {{numbers.first}}
variables: {numbers: [4, 5, 7]}
should render: '4'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/properties/first_test.dart">first_test.dart</a><br>

**last ➔ <a id="data-type">dynamic</a>**<br>Returns the last item of a List.<br>Example: {{numbers.last}}
variables: {numbers: [4, 5, 7]}
should render: '7'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/properties/last_test.dart">last_test.dart</a><br>

**isEmpty ➔ [bool](bool.md)**<br>Returns true if the List is empty, false otherwise.<br>Example: {{items.isEmpty}}
variables: {items: []}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/properties/is_empty_test.dart">is_empty_test.dart</a><br>

**isNotEmpty ➔ [bool](bool.md)**<br>Returns true if the List is not empty, false otherwise.<br>Example: {{items.isNotEmpty}}
variables: {items: [1, 2, 3]}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/properties/is_not_empty_test.dart">is_not_empty_test.dart</a><br>

## Methods
**toString() ➔ [String](string.md)**<br>Returns the string representation of the object<br>Example: {{12.5.toString()}} should render: '12.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart">to_string_test.dart</a><br>

**sort() ➔ <a id="data-type">void</a>**<br>Sorts the List in according to the natural ordering of its elements.<br>Example: {{items.sort()}}{{items}}
variables: {items: [3, 1, 2]}
should render: '[1, 2, 3]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/sort_test.dart">sort_test.dart</a><br>

**reverse() ➔ <a id="data-type">void</a>**<br>Reverses the order in a list.<br>Example: {{items.reverse()}}{{items}}
variables: {items: [1, 2, 3]}
should render: '[3, 2, 1]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/reverse_test.dart">reverse_test.dart</a><br>

**toSet() ➔ [Set](set.md)<<a id="data-type">dynamic</a>>**<br>Returns the elements of the List as a Set (a set is a collection of unique items)<br>Example: {{items.toSet()}}
variables: {items: [1, 2, 2, 3]}
should render: '{1, 2, 3}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/to_set_test.dart">to_set_test.dart</a><br>

**indexOf(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory <a id="data-type">dynamic</a> value, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 0 [int](int.md) start) ➔ [int](int.md)**<br>Searches the List from index [start] to the end of the list and returns the found index number (0= if the value matches first item). Returns -1 then value can not be found in the List.<br>Parameter value: The value in the list that we want the index from<br>Parameter start: The index the search starts at<br>Example: {{items.indexOf(2)}}
variables: {items: [1, 2, 2, 3]}
should render: '1'<br>
Example: {{items.indexOf(2,2)}}
variables: {items: [1, 2, 2, 3]}
should render: '2'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/index_of_test.dart">index_of_test.dart</a><br>

**get(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 0 [int](int.md) index) ➔ <a id="data-type">dynamic</a>**<br>Gets the value of an item in the List using an given index(0=is the first item). Returns null if the index is out of bounds<br>Parameter index: The index of the item in the List that we want to get<br>Example: {{items.get(1)}}
variables: {items: [apple, berry, cherry]}
should render: 'berry'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/get_test.dart">get_test.dart</a><br>

**add(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory <a id="data-type">dynamic</a> value) ➔ <a id="data-type">void</a>**<br>Returns the List with the added value<br>Parameter value: The value to add to the List<br>Example: {{items.add(7)}}{{items}}
variables: {items: [1, 2, 3]}
should render: '[1, 2, 3, 7]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/add_test.dart">add_test.dart</a><br>

**addAll(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [List](list.md)<<a id="data-type">dynamic</a>> values) ➔ <a id="data-type">void</a>**<br>Adds all given values to the List<br>Parameter values: The values to add to the List<br>Example: {{items.addAll(values)}}{{items}}
variables: {items: [1, 2], values: [3, 4]}
should render: '[1, 2, 3, 4]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/add_all_test.dart">add_all_test.dart</a><br>

**insert(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [int](int.md) index, <br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory <a id="data-type">dynamic</a> value) ➔ <a id="data-type">void</a>**<br>Adds a value to the List<br>Parameter index: The index where the value needs to be inserted into the List (index=is first position)<br>Parameter value: The value to add to the List<br>Example: {{items.insert(2, 3)}}{{items}}
variables: {items: [1, 2, 4]}
should render: '[1, 2, 3, 4]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/insert_test.dart">insert_test.dart</a><br>

**remove(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory <a id="data-type">dynamic</a> value) ➔ <a id="data-type">void</a>**<br>Removes the given value from the List (0 is the first item)<br>Parameter value: The value that we want to remove from the List<br>Example: {{items.remove("berry")}}{{items}}
variables: {items: [apple, berry, cherry]}
should render: '[apple, cherry]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/remove_test.dart">remove_test.dart</a><br>

**removeAll(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [List](list.md)<<a id="data-type">dynamic</a>> values) ➔ <a id="data-type">void</a>**<br>Removes all occurrences of the given values from the List<br>Parameter values: The values to remove from the List<br>Example: {{items.removeAll(values)}}{{items}}
variables: {items: [apple, berry, cherry, berry], values: [berry, cherry]}
should render: '[apple]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/remove_all_test.dart">remove_all_test.dart</a><br>

**removeAt(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [int](int.md) index) ➔ <a id="data-type">void</a>**<br>Removes the item at the given index from the List (0 is the first item)<br>Parameter index: The index of the item in the List that we want to remove<br>Example: {{items.removeAt(1)}}{{items}}
variables: {items: [apple, berry, cherry]}
should render: '[apple, cherry]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/remove_at_test.dart">remove_at_test.dart</a><br>

**contains(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory <a id="data-type">dynamic</a> value) ➔ [bool](bool.md)**<br>Returns true if a given value is part of the List, and false if not<br>Parameter value: The value to find in the List<br>Example: {{items.contains("berry")}}
variables: {items: [apple, berry, cherry]}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/contains_test.dart">contains_test.dart</a><br>

**clear() ➔ <a id="data-type">void</a>**<br>Returns the List, where all items are removed<br>Example: {{items.clear()}}{{items}}
variables: {items: [apple, berry, cherry]}
should render: '[]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/clear_test.dart">clear_test.dart</a><br>

**join(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: '' [String](string.md) separator) ➔ [String](string.md)**<br>Returns the List items as a String, separated by the separator<br>Parameter separator: The separator to insert between the List items<br>Example: {{items.join()}}
variables: {items: [apple, berry, cherry]}
should render: 'appleberrycherry'<br>
Example: {{items.join(", ")}}
variables: {items: [apple, berry, cherry]}
should render: 'apple, berry, cherry'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/list/methods/join_test.dart">join_test.dart</a><br>

## Operators
**Operator == <a id="data-type">Object</a> ➔ <a id="data-type">Object</a>**<br>Checks if two values are equal<br>
Example: {{5==2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/equals_test.dart">equals_test.dart</a><br>

**Operator != <a id="data-type">Object</a> ➔ [bool](bool.md)**<br>Checks if two values are not equal<br>
Example: {{4!=2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart">not_equals_test.dart</a><br>

