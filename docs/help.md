# help
Find help files on the current computer.

### Changes

*   **New in version 1.2**



* path(): setPath(newPath)
  * Returns a colon-separated list of directories where help files are searched for.: Sets the colon-separated list of directories where help files are searched for to newPath
* path(): lookup(topic)
  * Returns a colon-separated list of directories where help files are searched for.: Returns the location of the help file for the given topic.
* path(): topics()
  * Returns a colon-separated list of directories where help files are searched for.: Returns a list of topics that can be looked up and/or displayed.
* path(): completeTopic(prefix)
  * Returns a colon-separated list of directories where help files are searched for.: Returns a list of topic endings that match the prefix.


[](#v:path)path()
Source

Returns a colon-separated list of directories where help files are searched for. All directories are absolute.

### Returns

1.  `string` The current help search path, separated by colons.

### See also

*   **`help.setPath`**

[](#v:setPath)setPath(newPath)
Source

Sets the colon-separated list of directories where help files are searched for to `newPath`

### Parameters

1.  newPath `string` The new path to use.

### Usage

### See also

*   **`help.path`**

[](#v:lookup)lookup(topic)
Source

Returns the location of the help file for the given topic.

### Parameters

1.  topic `string` The topic to find

### Returns

1.  `string` | nil The path to the given topic's help file, or `nil` if it cannot be found.

### Usage

### Changes

*   **Changed in version 1.80pr1:** Now supports finding .txt files.
*   **Changed in version 1.97.0:** Now supports finding Markdown files.

[](#v:topics)topics()
Source

Returns a list of topics that can be looked up and/or displayed.

### Returns

1.  `table` A list of topics in alphabetical order.

### Usage

[](#v:completeTopic)completeTopic(prefix)
Source

Returns a list of topic endings that match the prefix. Can be used with `read` to allow input of a help topic.

### Parameters

1.  prefix `string` The prefix to match

### Returns

1.  `table` A list of matching topics.

### Changes

*   **New in version 1.74**