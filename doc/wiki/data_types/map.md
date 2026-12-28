[//]: # (This file was generated from: $package$ using the documentation_builder package)
# Map
A collection of key-value pairs.
```
{{Map("name": "Nils", "age": 12)}}
```
Map() creates an empty map. Key-value pairs can be supplied using the syntax key: value.

Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/map_test.dart">map_test.dart</a>
## Properties
**type ➔ [String](string.md)**<br>Returns 'Map<dynamic, dynamic>'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/properties/type_test.dart">type_test.dart</a><br>

**length ➔ [int](int.md)**<br>Returns the number of key-value pairs in a Map.<br>Example: {{items.length}}
variables: {items: {numbers: {4, 5, 7}, words: {apple, banana}}}
should render: '2'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/properties/length_test.dart">length_test.dart</a><br>

**isEmpty ➔ [bool](bool.md)**<br>Returns true if the Map is empty, false otherwise.<br>Example: {{items.isEmpty}}
variables: {items: {}}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/properties/is_empty_test.dart">is_empty_test.dart</a><br>

**isNotEmpty ➔ [bool](bool.md)**<br>Returns true if the Map is not empty, false otherwise.<br>Example: {{items.isNotEmpty}}
variables: {items: {key: value}}
should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/properties/is_not_empty_test.dart">is_not_empty_test.dart</a><br>

**keys ➔ [Set](set.md)<<a id="data-type">dynamic</a>>**<br>Returns the keys of a Map as a Set.<br>Example: {{items.keys}}
variables: {items: {1stKey: 1, 2ndKey: 2, 3rdKey: 3}}
should render: '{1stKey, 2ndKey, 3rdKey}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/properties/keys_test.dart">keys_test.dart</a><br>

**values ➔ [List](list.md)<<a id="data-type">dynamic</a>>**<br>Returns the values of a Map as a List.<br>Example: {{items.values}}
variables: {items: {1stKey: 1, 2ndKey: 2, 3rdKey: 3}}
should render: '[1, 2, 3]'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/properties/values_test.dart">values_test.dart</a><br>

## Methods
**toString() ➔ [String](string.md)**<br>Returns the string representation of the object<br>Example: {{12.5.toString()}} should render: '12.5'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/methods/to_string_test.dart">to_string_test.dart</a><br>

**get(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory <a id="data-type">Object</a> key) ➔ <a id="data-type">dynamic</a>**<br>Gets the value of an item in the Map using a given key. If the key does not exist, null is returned.<br>Parameter key: The key of the item in the Map that we want to get<br>Example: {{properties.get("age")}}
variables: {properties: {name: James, age: 30, city: New York}}
should render: '30'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/methods/get_test.dart">get_test.dart</a><br>

**clear() ➔ <a id="data-type">void</a>**<br>Returns the Map, where all keys and values are removed<br>Example: {{items.clear()}}{{items}}
variables: {items: {1stKey: 1, 2ndKey: 2, 3rdKey: 3}}
should render: '{}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/methods/clear_test.dart">clear_test.dart</a><br>

**put(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory <a id="data-type">Object</a> key, <br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory <a id="data-type">dynamic</a> value) ➔ <a id="data-type">void</a>**<br>Returns the map with the added key and value pair<br>Parameter key: The key to add<br>Parameter value: The value to add<br>Example: {{items.put("3rdKey", 3)}}{{items}}
variables: {items: {1stKey: 1, 2ndKey: 2}}
should render: '{1stKey: 1, 2ndKey: 2, 3rdKey: 3}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/methods/put_test.dart">put_test.dart</a><br>

**remove(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory <a id="data-type">Object</a> key) ➔ <a id="data-type">void</a>**<br>Returns the map with the removed key and value pair<br>Parameter key: The key to remove<br>Example: {{items.remove("1stKey")}}{{items}}
variables: {items: {1stKey: 1, 2ndKey: 2}}
should render: '{2ndKey: 2}'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/map/methods/remove_test.dart">remove_test.dart</a><br>

## Operators
**Operator == <a id="data-type">Object</a> ➔ <a id="data-type">Object</a>**<br>Checks if two values are equal<br>
Example: {{5==2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/equals_test.dart">equals_test.dart</a><br>

**Operator != <a id="data-type">Object</a> ➔ [bool](bool.md)**<br>Checks if two values are not equal<br>
Example: {{4!=2+3}} should render: 'true'<br>
Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/data_type/dynamic/operators/not_equals_test.dart">not_equals_test.dart</a><br>

