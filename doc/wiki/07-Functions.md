[//]: # (This file was generated from: doc/template/doc/wiki/07-Functions.md.template using the documentation_builder package)
A [function](https://en.wikipedia.org/wiki/Function_(computer_programming)) is a piece of dart code that performs a specific task.
So a function can basically do anything that dart code can do.

A function can be used anywhere in an expression. Wherever that particular task should be performed.

An example of a function call: cos(pi)
Should result in: -1

# Parameters and Arguments
**Parameter & argument names:**
* are [case unsensitive sensitive](https://en.wikipedia.org/wiki/Case_sensitivity)
* must start with a letter, optionally followed by letters and or digits.
* preferred convention: prefer to use [lowerCamelCase](https://en.wikipedia.org/wiki/Camel_case)
* must be unique and does not match reserved key words (e.g. statements and constants)

**Parameters vs Arguments**
* Parameters are the names used in the function definition.
* Arguments are the actual values passed when calling the function.

**Parameters:**
* A function can have zero or more parameters
* Parameters are defined as either mandatory or optional
* Optional parameters can have a default value

**Arguments:**
* Multiple arguments are separated with a comma, e.g.: 
single argument: `cos(pi)` multiple arguments: `volume(10,20,30)`
* There are different types of arguments
  * Positional Arguments: These are passed in the order the function defines them. e.g.: 
`volume(10, 20, 30)`
  * Named Arguments: You can specify which parameter you're assigning a value to, regardless of order. e.g.: 
`volume(l=30, h=10, w=20)`
* Arguments can set a parameter value only once
* You can mix positional arguments and named arguments, but positional arguments must come first
* Named arguments remove ambiguity: If you want to skip an optional argument or specify one out of order, you must name it explicitly

**Argument values:**
* must match the expected parameter type. e.g. `area(length='hello', width='world')` will result in a error
* may be a expression such as a variable, constant, operation, function, or combination. e.g. `cos(2*pi)`


# Import Functions
## importTemplate
**importTemplate(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) source) ➔ <a id="data-type">dynamic</a>**<br>Imports, parses and renders a template file as a string<br>Parameter source: The project path of the template file<br>Example: {{importTemplate('test/src/parser/expression/function/import/to_import.md.template')}} <br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/import/import_template_test.dart">import_template_test.dart</a><br><br>
## importPure
**importPure(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) source) ➔ <a id="data-type">dynamic</a>**<br>Imports a file as is (without parsing and rendering)<br>Parameter source: The project path of the file. This path can be a absolute or relative file path or URI.<br>Example: {{importPure('test/src/template_engine_template_example_test.dart')}} <br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/import/import_pure_test.dart">import_pure_test.dart</a><br><br>
## importCode
**importCode(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) source, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: '' [String](data_types/string.md) language, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: true [bool](data_types/bool.md) sourceHeader) ➔ [String](data_types/string.md)**<br>A markdown code block that imports a code file.<br>Parameter source: The project path of the code file to importThis path can be a absolute or relative file path or URI.<br>Parameter language: You can specify the language to optimize syntax highlighting, e.g. html, dart, ruby<br>Parameter sourceHeader: Adds the source path as a header<br>Example: {{importCode('test/src/template_engine_template_example_test.dart')}} <br><br>
## importDartCode
**importDartCode(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) source, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: true [bool](data_types/bool.md) sourceHeader) ➔ [String](data_types/string.md)**<br>A markdown code block that imports a dart code file.<br>Parameter source: The project path of the dart code file to import.This path can be a absolute or relative file path or URI.<br>Parameter sourceHeader: Adds the source path as a header<br>Example: {{importDartCode('test/src/template_engine_template_example_test.dart')}} <br><br>
## importDartDoc
**importDartDoc(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) source) ➔ [String](data_types/string.md)**<br>A markdown code block that imports dat documentation comments for a given library member from a dart code file.:

* /// will be removed.
* Text between [] in the Dart documentation could represent references.
* These references will be replaced to links if possible or nessasary. This is done in the following order:
  * hyper links, e.g. [Google](https://google.com)
  * links to pub.dev packages, e.g. [documentation_builder]
  * links to dart members, e.g. [MyClass] or [myField] or [MyClass.myField]
* Note that tags have no place in dart documentation comments and will therefore not be resolved. Use references or links instead (see above)
<br>Parameter source: A reference to a piece of your Dart source code.
This could be anything from a whole dart file to one of its members.

Format: &lt;DartFilePath>#&lt;DartMemberPath>

* <DartFilePath> (required) is a DartFilePath to a Dart file without dart extension, e.g. lib/my_library.dart
* #: the <DartFilePath> and <DartMemberPath> are separated with a hash
* <DartMemberPath> (optional) is a dot separated path to the member inside the Dart file, e.g.:
  * constant name
  * function name
  * enum name
  * class name
  * extension name

Examples:
* lib/my_library.dart
* lib/my_library.dart#myConstant
* lib/my_library.dart#myFunction
* lib/my_library.dart#MyEnum
* lib/my_library.dart#MyEnum.myValue
* lib/my_library.dart#MyClass
* lib/my_library.dart#MyClass.myFieldName
* lib/my_library.dart#MyClass.myFieldName.get
* lib/my_library.dart#MyClass.myFieldName.set
* lib/my_library.dart#MyClass.myMethod
* lib/my_library.dart#MyExtension
* lib/my_library.dart#MyExtension.myFieldName
* lib/my_library.dart#MyExtension.myFieldName.get
* lib/my_library.dart#MyExtension.myFieldName.set
* lib/my_library.dart#MyExtension.myMethod
<br>Example: {{ImportDartDoc('test/src/template_engine_template_example_test.dart')}} <br><br>
## importJson
**importJson(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) source) ➔ <a id="data-type">dynamic</a>**<br>Imports a JSON file and decode it to a Map<String, dynamic> (e.g. to be assigned to a variable)<br>Parameter source: The project path of the JSON file. This path can be a absolute or relative file path or URI.<br>Example: {{json=importJson('test/src/parser/expression/function/import/person.json')}}{{json.person.child.name}} <br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/import/import_json_test.dart">import_json_test.dart</a><br><br>
## importXml
**importXml(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) source) ➔ <a id="data-type">dynamic</a>**<br>Imports a XML file and decode it to a Map<String, dynamic> (e.g. to be assigned to a variable)<br>Parameter source: The project path of the XML file. This path can be a absolute or relative file path or URI.<br>Example: {{xml=importXml('test/src/parser/expression/function/import/person.xml')}}{{xml.person.child.name}} <br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/import/import_xml_test.dart">import_xml_test.dart</a><br><br>
## importYaml
**importYaml(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) source) ➔ <a id="data-type">dynamic</a>**<br>Imports a YAML file and decode it to a Map<String, dynamic> (e.g. to be assigned to a variable)<br>Parameter source: The project path of the YAML file. This path can be a absolute or relative file path or URI.<br>Example: {{yaml=importYaml('test/src/parser/expression/function/import/person.yaml')}}{{yaml.person.child.name}} <br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/import/import_yaml_test.dart">import_yaml_test.dart</a><br><br>
# Generator Functions
## license
**license(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) type, <br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) name, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [int](data_types/int.md) year) ➔ [String](data_types/string.md)**<br>Creates a license text for the given type, year and copyright holder<br>Parameter type: Type of license, currently supported: MIT, BSD3<br>Parameter name: Name of the copyright holder<br>Parameter year: Year of the copyright. It wil use the current year if not defined<br>Example: {{license('MIT', '2024', 'John Doe')}} <br>Example: {{license('BSD3', '2024', 'John Doe')}} <br><br>
## tableOfContents
**tableOfContents(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) path, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: true [bool](data_types/bool.md) includeFileLink, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: false [bool](data_types/bool.md) gitHubWiki) ➔ <a id="data-type">dynamic</a>**<br>Markdown table of content with links to all markdown chapters (e.g. # chapter, ## paragraph, ## sub paragraph) of a template file or all template files in a folder.<br>Parameter path: A relative project path (always with slash forward) to a template file (e.g.: doc/template/README.md.template) or a folder with template files (e.g.: doc/template/doc/wiki)<br>Parameter includeFileLink: If the title links should be preceded with a link to the file<br>Parameter gitHubWiki: Will remove the .md extension from the links so that they work correctly inside gitHub wiki pages<br><br>
## gitHubMileStones
**gitHubMileStones(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 'all' [String](data_types/string.md) state) ➔ <a id="data-type">dynamic</a>**<br>Generates a markdown text of milestones on GitHub. You could use this for the CHANGELOG.md file.<br>Parameter state: The state of the milestones, either: open, closed, all<br>Example: {{gitHubMileStones('test/src/template_engine_template_example_test.dart')}} <br><br>
# Path Functions
## inputPath
**inputPath() ➔ [String](data_types/string.md)**<br>Returns the path of the template file being used.
Prefer to use this function over the 'templateSource' because 'inputPath' always resolves to a path<br>Example: {{inputPath()}} <br><br>
## outputPath
**outputPath() ➔ [String](data_types/string.md)**<br>Returns the path of the file being created from the template<br>Example: {{outputPath()}} <br><br>
## referenceUri
**referenceUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) ref) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of a reference uri.<br>Parameter ref: The ref (reference) can be:

* a Uri to something on the internet, e.g,: 'https://www.google.com' 
* a package name on pub.dev, e.g.: 'documentation_builder'
* reference to a source file, e.g.: 'example/example.md' or 'lib/src/my_library.dart'
* a reference to dart library member, e.g.: 'lib/src/my_library.dart#MyClass.myField'
<br><br>
## gitHubUri
**gitHubUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of a web page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
## gitHubWikiUri
**gitHubWikiUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of a wiki page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
## gitHubStarsUri
**gitHubStarsUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of a stars page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
## gitHubIssuesUri
**gitHubIssuesUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of an issue page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
## gitHubMilestonesUri
**gitHubMilestonesUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of a milestone page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
## gitHubReleasesUri
**gitHubReleasesUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of a releases page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
## gitHubPullRequestsUri
**gitHubPullRequestsUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of a pull request page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
## gitHubRawUri
**gitHubRawUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of a raw code page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
## pubDevUri
**pubDevUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of the home page of your project on pub.dev<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
## pubDevChangeLogUri
**pubDevChangeLogUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of the change log page of your project on pub.dev<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
## pubDevVersionsUri
**pubDevVersionsUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of the version page of your project on pub.dev<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
## pubDevExampleUri
**pubDevExampleUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of the example page of your project on pub.dev<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
## pubDevInstallUri
**pubDevInstallUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of the install page of your project on pub.dev<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
## pubDevScoreUri
**pubDevScoreUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of the score page of your project on pub.dev<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
## pubDevLicenseUri
**pubDevLicenseUri(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix) ➔ <a id="data-type">Uri</a>**<br>Returns a URI of the license page of your project on pub.dev<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br><br>
# Link Functions
## referenceLink
**referenceLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) ref, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>a reference uri.<br>Parameter ref: The ref (reference) can be:

* a Uri to something on the internet, e.g,: 'https://www.google.com' 
* a package name on pub.dev, e.g.: 'documentation_builder'
* reference to a source file, e.g.: 'example/example.md' or 'lib/src/my_library.dart'
* a reference to dart library member, e.g.: 'lib/src/my_library.dart#MyClass.myField'
<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## gitHubLink
**gitHubLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>a web page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## gitHubWikiLink
**gitHubWikiLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>a wiki page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## gitHubStarsLink
**gitHubStarsLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>a stars page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## gitHubIssuesLink
**gitHubIssuesLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>an issue page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## gitHubMilestonesLink
**gitHubMilestonesLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>a milestone page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## gitHubReleasesLink
**gitHubReleasesLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>a releases page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## gitHubPullRequestsLink
**gitHubPullRequestsLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>a pull request page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## gitHubRawLink
**gitHubRawLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>a raw code page of your project on github.com<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## pubDevLink
**pubDevLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>the home page of your project on pub.dev<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## pubDevChangeLogLink
**pubDevChangeLogLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>the change log page of your project on pub.dev<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## pubDevVersionsLink
**pubDevVersionsLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>the version page of your project on pub.dev<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## pubDevExampleLink
**pubDevExampleLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>the example page of your project on pub.dev<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## pubDevInstallLink
**pubDevInstallLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>the install page of your project on pub.dev<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## pubDevScoreLink
**pubDevScoreLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>the score page of your project on pub.dev<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
## pubDevLicenseLink
**pubDevLicenseLink(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) suffix, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) text) ➔ <a id="data-type">MarkDownLink</a>**<br>the license page of your project on pub.dev<br>Parameter suffix: A suffix to append to the URI (e.g. path, query, fragment, etc)<br>Parameter text: The text of the hyperlink. An appropriate text will be provided if no text is defined<br><br>
# Badge Functions
## customBadge
**customBadge(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional [String](data_types/string.md) toolTip, <br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) label, <br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) message, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 'informational' [String](data_types/string.md) color, <br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [String](data_types/string.md) link) ➔ [String](data_types/string.md)**<br>Creates markdown for a customizable badge image<br>Parameter toolTip: This text becomes visible when hoovering over a badge<br>Parameter label: The label is the left text of the badge and is often lower case text<br>Parameter message: The label is the left message is the right text of the badge and can have a fill color<br>Parameter color: The message is the right text of the [Badge] and can have fill color.The color can be defined in different ways:As color name:- brightgreen- green- yellowgreen- yellow- orange- red- blue- lightgrey- bluevioletAs name- success- important- critical- informational (=default)- inactiveAs code:- ff69b4- 9cf<br>Parameter link: A Uri that points to a web site page.<br>Example: {{customBadge(toolTip='GitHub License', label='license', message='MIT', link='https://github.com/domain-centric/documentation_builder/blob/main/LICENSE')}} should render: '[![GitHub License](https://img.shields.io/badge/license-MIT-informational)](https://github.com/domain-centric/documentation_builder/blob/main/LICENSE)'<br><br>
## pubPackageBadge
**pubPackageBadge(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 'Pub Package' [String](data_types/string.md) toolTip) ➔ [String](data_types/string.md)**<br>Creates markdown for a badge of an existing Dart or Flutter package on pub.dev<br>Parameter toolTip: This text becomes visible when hoovering over a badge<br>Example: {{pubPackageBadge()}} should render: '[![Pub Package](https://img.shields.io/pub/v/documentation_builder)](https://pub.dev/packages/documentation_builder)'<br><br>
## pubScoreBadge
**pubScoreBadge(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 'Pub Scores' [String](data_types/string.md) toolTip) ➔ [String](data_types/string.md)**<br>Creates markdown for a badge of the scores on pub.dev<br>Parameter toolTip: This text becomes visible when hoovering over a badge<br>Example: {{pubScoreBadge()}} should render: '[![Pub Scores](https://img.shields.io/pub/likes/documentation_builder)](https://pub.dev/packages/documentation_builder/score)'<br><br>
## allPubBadges
**allPubBadges() ➔ [String](data_types/string.md)**<br>Creates markdown for all pub.dev badges<br>Example: {{allPubBadges()}} should render: '[![Pub Package](https://img.shields.io/pub/v/documentation_builder)](https://pub.dev/packages/documentation_builder)
[![Pub Scores](https://img.shields.io/pub/likes/documentation_builder)](https://pub.dev/packages/documentation_builder/score)'<br><br>
## gitHubBadge
**gitHubBadge(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 'Project on github.com' [String](data_types/string.md) toolTip) ➔ [String](data_types/string.md)**<br>Creates markdown for a badge of a project on github.com<br>Parameter toolTip: This text becomes visible when hoovering over a badge<br>Example: {{gitHubBadge()}} should render: '[![Project on github.com](https://img.shields.io/badge/repository-git%20hub-informational)](https://github.com/domain-centric/documentation_builder)'<br><br>
## gitHubWikiBadge
**gitHubWikiBadge(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 'Project Wiki pages on github.com' [String](data_types/string.md) toolTip) ➔ [String](data_types/string.md)**<br>Creates markdown for a badge of the Wiki pages of a project on GitHub.com<br>Parameter toolTip: This text becomes visible when hoovering over a badge<br>Example: {{gitHubWikiBadge()}} should render: '[![Project Wiki pages on github.com](https://img.shields.io/badge/documentation-wiki-informational)](https://github.com/domain-centric/documentation_builder/wiki)'<br><br>
## gitHubStarsBadge
**gitHubStarsBadge(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 'Stars ranking on github.com' [String](data_types/string.md) toolTip) ➔ [String](data_types/string.md)**<br>Creates markdown for a badge with the amount of stars on github.com<br>Parameter toolTip: This text becomes visible when hoovering over a badge<br>Example: {{gitHubStarsBadge()}} should render: '[![Stars ranking on github.com](https://img.shields.io/github/stars/domain-centric/documentation_builder?style=flat)](https://github.com/domain-centric/documentation_builder/stargazers)'<br><br>
## gitHubIssuesBadge
**gitHubIssuesBadge(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 'Open issues on github.com' [String](data_types/string.md) toolTip) ➔ [String](data_types/string.md)**<br>Creates markdown for a badge with the amount of open issues on github.com<br>Parameter toolTip: This text becomes visible when hoovering over a badge<br>Example: {{gitHubIssuesBadge()}} should render: '[![Open issues on github.com](https://img.shields.io/github/issues/domain-centric/documentation_builder)](https://github.com/domain-centric/documentation_builder/issues)'<br><br>
## gitHubPullRequestsBadge
**gitHubPullRequestsBadge(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 'Open pull requests on github.com' [String](data_types/string.md) toolTip) ➔ [String](data_types/string.md)**<br>Creates markdown for a badge with the amount of open pull requests on github.com<br>Parameter toolTip: This text becomes visible when hoovering over a badge<br>Example: {{gitHubPullRequestsBadge()}} should render: '[![Open pull requests on github.com](https://img.shields.io/github/issues-pr/domain-centric/documentation_builder)](https://github.com/domain-centric/documentation_builder/pulls)'<br><br>
## gitHubLicenseBadge
**gitHubLicenseBadge(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 'Project License' [String](data_types/string.md) toolTip) ➔ [String](data_types/string.md)**<br>Creates markdown for a badge with the project license on github.com<br>Parameter toolTip: This text becomes visible when hoovering over a badge<br>Example: {{gitHubLicenseBadge()}} should render: '[![Project License](https://img.shields.io/github/license/domain-centric/documentation_builder)](https://github.com/domain-centric/documentation_builder/blob/main/LICENSE)'<br><br>
## allGitHubBadges
**allGitHubBadges() ➔ [String](data_types/string.md)**<br>Creates markdown for all github.com badges<br>Example: {{allGitHubBadges()}} should render: '[![Project on github.com](https://img.shields.io/badge/repository-git%20hub-informational)](https://github.com/domain-centric/documentation_builder)
[![Project Wiki pages on github.com](https://img.shields.io/badge/documentation-wiki-informational)](https://github.com/domain-centric/documentation_builder/wiki)
[![Stars ranking on github.com](https://img.shields.io/github/stars/domain-centric/documentation_builder?style=flat)](https://github.com/domain-centric/documentation_builder/stargazers)
[![Open issues on github.com](https://img.shields.io/github/issues/domain-centric/documentation_builder)](https://github.com/domain-centric/documentation_builder/issues)
[![Open pull requests on github.com](https://img.shields.io/github/issues-pr/domain-centric/documentation_builder)](https://github.com/domain-centric/documentation_builder/pulls)
[![Project License](https://img.shields.io/github/license/domain-centric/documentation_builder)](https://github.com/domain-centric/documentation_builder/blob/main/LICENSE)'<br><br>
## allPubGitHubBadges
**allPubGitHubBadges() ➔ [String](data_types/string.md)**<br>Creates markdown for all pub.dev and github.com badges<br>Example: {{allPubGitHubBadges()}} should render: '[![Pub Package](https://img.shields.io/pub/v/documentation_builder)](https://pub.dev/packages/documentation_builder)
[![Project on github.com](https://img.shields.io/badge/repository-git%20hub-informational)](https://github.com/domain-centric/documentation_builder)
[![Project Wiki pages on github.com](https://img.shields.io/badge/documentation-wiki-informational)](https://github.com/domain-centric/documentation_builder/wiki)
[![Pub Scores](https://img.shields.io/pub/likes/documentation_builder)](https://pub.dev/packages/documentation_builder/score)
[![Stars ranking on github.com](https://img.shields.io/github/stars/domain-centric/documentation_builder?style=flat)](https://github.com/domain-centric/documentation_builder/stargazers)
[![Open issues on github.com](https://img.shields.io/github/issues/domain-centric/documentation_builder)](https://github.com/domain-centric/documentation_builder/issues)
[![Open pull requests on github.com](https://img.shields.io/github/issues-pr/domain-centric/documentation_builder)](https://github.com/domain-centric/documentation_builder/pulls)
[![Project License](https://img.shields.io/github/license/domain-centric/documentation_builder)](https://github.com/domain-centric/documentation_builder/blob/main/LICENSE)'<br><br>
# Math Functions
## exp
**exp(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](data_types/num.md) value) ➔ [num](data_types/num.md)**<br>Returns the natural exponent e, to the power of the value<br>null<br>Example: {{exp(7)}} should render: '1096.6331584284585'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/exp_test.dart">exp_test.dart</a><br><br>
## log
**log(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](data_types/num.md) value) ➔ [num](data_types/num.md)**<br>Returns the natural logarithm of the value<br>null<br>Example: {{log(7)}} should render: '1.9459101490553132'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/log_test.dart">log_test.dart</a><br><br>
## sin
**sin(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](data_types/num.md) radians) ➔ [num](data_types/num.md)**<br>Returns the sine of the radians<br>null<br>Example: {{sin(7)}} should render: '0.6569865987187891'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/sin_test.dart">sin_test.dart</a><br><br>
## asin
**asin(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](data_types/num.md) value) ➔ [num](data_types/num.md)**<br>Returns the values arc sine in radians<br>null<br>Example: {{asin(0.5)}} should render: '0.5235987755982989'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/asin_test.dart">asin_test.dart</a><br><br>
## cos
**cos(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](data_types/num.md) radians) ➔ [num](data_types/num.md)**<br>Returns the cosine of the radians<br>null<br>Example: {{cos(7)}} should render: '0.7539022543433046'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/cos_test.dart">cos_test.dart</a><br><br>
## acos
**acos(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](data_types/num.md) value) ➔ [num](data_types/num.md)**<br>Returns the values arc cosine in radians<br>null<br>Example: {{acos(0.5)}} should render: '1.0471975511965979'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/acos_test.dart">acos_test.dart</a><br><br>
## tan
**tan(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](data_types/num.md) radians) ➔ [num](data_types/num.md)**<br>Returns the the tangent of the radians<br>null<br>Example: {{tan(7)}} should render: '0.8714479827243188'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/tan_test.dart">tan_test.dart</a><br><br>
## atan
**atan(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](data_types/num.md) value) ➔ [num](data_types/num.md)**<br>Returns the values arc tangent in radians<br>null<br>Example: {{atan(0.5)}} should render: '0.4636476090008061'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/atan_test.dart">atan_test.dart</a><br><br>
## sqrt
**sqrt(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](data_types/num.md) value) ➔ [num](data_types/num.md)**<br>Returns the positive square root of the value.<br>null<br>Example: {{sqrt(9)}} should render: '3.0'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/sqrt_test.dart">sqrt_test.dart</a><br><br>
## round
**round(<br>&nbsp;&nbsp;&nbsp;&nbsp;mandatory [num](data_types/num.md) value) ➔ [num](data_types/num.md)**<br>Returns the a rounded number.<br>null<br>Example: {{round(4.445)}} should render: '4'<br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/math/round_test.dart">round_test.dart</a><br><br>
# Template Functions
## templateSource
**templateSource() ➔ <a id="data-type">dynamic</a>**<br>Gives the relative path of the current template<br>Example: {{templateSource()}} <br>Test example: <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/template/template_test.dart">template_test.dart</a><br><br>
# Documentation functions
## codeBlockDocumentation
**codeBlockDocumentation(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 1 [int](data_types/int.md) titleLevel, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional <a id="data-type">Grammar</a> grammar) ➔ <a id="data-type">dynamic</a>**<br>Generates markdown documentation of all code blocks that can be used within a TemplateEngine<br>Parameter titleLevel: The level of the title<br>Parameter grammar: The grammar to use for documentation. If not provided, the standard grammar is used.<br><br>
## statementDocumentation
**statementDocumentation(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 1 [int](data_types/int.md) titleLevel, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional <a id="data-type">Grammar</a> grammar) ➔ <a id="data-type">dynamic</a>**<br>Generates markdown documentation on all statements that are defined in the [template_engine](https://pub.dev/packages/template_engine) Grammar<br>Parameter titleLevel: The level of the title<br>Parameter grammar: The grammar to use for documentation. If not provided, the standard grammar is used.<br><br>
## dataTypeDocumentation
**dataTypeDocumentation(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 1 [int](data_types/int.md) titleLevel, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional <a id="data-type">Grammar</a> grammar) ➔ <a id="data-type">dynamic</a>**<br>Generates markdown documentation on all data types that are defined in the [template_engine](https://pub.dev/packages/template_engine) Grammar<br>Parameter titleLevel: The level of the title<br>Parameter grammar: The grammar to use for documentation. If not provided, the standard grammar is used.<br><br>
## constantDocumentation
**constantDocumentation(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 1 [int](data_types/int.md) titleLevel, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional <a id="data-type">Grammar</a> grammar) ➔ <a id="data-type">dynamic</a>**<br>Generates markdown documentation on all constants that are defined in the [template_engine](https://pub.dev/packages/template_engine) Grammar<br>Parameter titleLevel: The level of the title<br>Parameter grammar: The grammar to use for documentation. If not provided, the standard grammar is used.<br><br>
## variableDocumentation
**variableDocumentation(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 1 [int](data_types/int.md) titleLevel, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional <a id="data-type">Grammar</a> grammar) ➔ <a id="data-type">dynamic</a>**<br>Generates markdown documentation of variables that can be used within a [template_engine](https://pub.dev/packages/template_engine)<br>Parameter titleLevel: The level of the title<br>Parameter grammar: The grammar to use for documentation. If not provided, the standard grammar is used.<br><br>
## functionDocumentation
**functionDocumentation(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 1 [int](data_types/int.md) titleLevel, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional <a id="data-type">Grammar</a> grammar) ➔ <a id="data-type">dynamic</a>**<br>Generates markdown documentation on all functions that are defined in the [template_engine](https://pub.dev/packages/template_engine) Grammar<br>Parameter titleLevel: The level of the title<br>Parameter grammar: The grammar to use for documentation. If not provided, the standard grammar is used.<br><br>
## exampleDocumentation
**exampleDocumentation(<br>&nbsp;&nbsp;&nbsp;&nbsp;optional default: 1 [int](data_types/int.md) titleLevel, <br>&nbsp;&nbsp;&nbsp;&nbsp;optional <a id="data-type">Grammar</a> grammar) ➔ <a id="data-type">dynamic</a>**<br>Generates markdown documentation of all the examples of a [template_engine](https://pub.dev/packages/template_engine). This could be used to generate example.md file.<br>Parameter titleLevel: The level of the title<br>Parameter grammar: The grammar to use for documentation. If not provided, the standard grammar is used.<br><br>

# Custom Functions
You can use pre-packaged [template_engine](https://pub.dev/packages/template_engine) functions or add your own custom functions by manipulating the TemplateEngine.functionGroups field.
See <a href="https://github.com/domain-centric/template_engine/blob/main/test/src/parser/expression/function/custom_function_test.dart">custom_function_test.dart</a>