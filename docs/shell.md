# shell
The shell API provides access to CraftOS's command line interface.

It allows you to start programs, add completion for a program, and much more.

`shell` is not a "true" API. Instead, it is a standard program, which injects its API into the programs that it launches. This allows for multiple shells to run at the same time, but means that the API is not available in the global environment, and so is unavailable to other APIs.

Programs and the program path
-----------------------------

When you run a command with the shell, either from the prompt or from Lua code, the shell API performs several steps to work out which program to run:

1.  Firstly, the shell attempts to resolve aliases. This allows us to use multiple names for a single command. For example, the `list` program has two aliases: `ls` and `dir`. When you write `ls /rom`, that's expanded to `list /rom`.
    
2.  Next, the shell attempts to find where the program actually is. For this, it uses the program path. This is a colon separated list of directories, each of which is checked to see if it contains the program.
    
    `list` or `list.lua` doesn't exist in `.` (the current directory), so the shell now looks in `/rom/programs`, where `list.lua` can be found!
    
3.  Finally, the shell reads the file and checks if the file starts with a `#!`. This is a hashbang), which says that this file shouldn't be treated as Lua, but instead passed to _another_ program, the name of which should follow the `#!`.
    

### Changes

*   **Changed in version 1.103.0:** Added support for hashbangs.



* execute(command, ...): run(...)
  * Run a program with the supplied arguments.: Run a program with the supplied arguments.
* execute(command, ...): exit()
  * Run a program with the supplied arguments.: Exit the current shell.
* execute(command, ...): dir()
  * Run a program with the supplied arguments.: Return the current working directory.
* execute(command, ...): setDir(dir)
  * Run a program with the supplied arguments.: Set the current working directory.
* execute(command, ...): path()
  * Run a program with the supplied arguments.: Get the path where programs are located.
* execute(command, ...): setPath(path)
  * Run a program with the supplied arguments.: Set the current program path.
* execute(command, ...): resolve(path)
  * Run a program with the supplied arguments.: Resolve a relative path to an absolute path.
* execute(command, ...): resolveProgram(command)
  * Run a program with the supplied arguments.: Resolve a program, using the program path and list of aliases.
* execute(command, ...): programs([include_hidden])
  * Run a program with the supplied arguments.: Return a list of all programs on the path.
* execute(command, ...): complete(sLine)
  * Run a program with the supplied arguments.: Complete a shell command line.
* execute(command, ...): completeProgram(program)
  * Run a program with the supplied arguments.: Complete the name of a program.
* execute(command, ...): setCompletionFunction(program, complete)
  * Run a program with the supplied arguments.: Set the completion function for a program.
* execute(command, ...): getCompletionInfo()
  * Run a program with the supplied arguments.: Get a table containing all completion functions.
* execute(command, ...): getRunningProgram()
  * Run a program with the supplied arguments.: Returns the path to the currently running program.
* execute(command, ...): setAlias(command, program)
  * Run a program with the supplied arguments.: Add an alias for a program.
* execute(command, ...): clearAlias(command)
  * Run a program with the supplied arguments.: Remove an alias.
* execute(command, ...): aliases()
  * Run a program with the supplied arguments.: Get the current aliases for this shell.
* execute(command, ...): openTab(...)
  * Run a program with the supplied arguments.: Open a new multishell tab running a command.
* execute(command, ...): switchTab(id)
  * Run a program with the supplied arguments.: Switch to the multishell tab with the given index.


[](#v:execute)execute(command, ...)
Source

Run a program with the supplied arguments.

Unlike `shell.run`, each argument is passed to the program verbatim. While `shell.run("echo", "b c")` runs `echo` with `b` and `c`, `shell.execute("echo", "b c")` runs `echo` with a single argument `b c`.

### Parameters

1.  command `string` The program to execute.
2.  ... `string` Arguments to this program.

### Returns

1.  `boolean` Whether the program exited successfully.

### Usage

*   Run `paint my-image` from within your program:
    

### Changes

*   **New in version 1.88.0**

[](#v:run)run(...)
Source

Run a program with the supplied arguments.

All arguments are concatenated together and then parsed as a command line. As a result, `shell.run("program a b")` is the same as `shell.run("program", "a", "b")`.

### Parameters

1.  ... `string` The program to run and its arguments.

### Returns

1.  `boolean` Whether the program exited successfully.

### Usage

*   Run `paint my-image` from within your program:
    

### See also

*   **`shell.execute`** Run a program directly without parsing the arguments.

### Changes

*   **Changed in version 1.80pr1:** Programs now get their own environment instead of sharing the same one.
*   **Changed in version 1.83.0:** `arg` is now added to the environment.

[](#v:exit)exit()
Source

Exit the current shell.

This does _not_ terminate your program, it simply makes the shell terminate after your program has finished. If this is the toplevel shell, then the computer will be shutdown.

[](#v:dir)dir()
Source

Return the current working directory. This is what is displayed before the `>` of the shell prompt, and is used by `shell.resolve` to handle relative paths.

### Returns

1.  `string` The current working directory.

### See also

*   **`setDir`** To change the working directory.

[](#v:setDir)setDir(dir)
Source

Set the current working directory.

### Parameters

1.  dir `string` The new working directory.

### Throws

*   If the path does not exist or is not a directory.
    

### Usage

*   Set the working directory to "rom"
    

[](#v:path)path()
Source

Get the path where programs are located.

The path is composed of a list of directory names in a string, each separated by a colon (`:`). On normal turtles will look in the current directory (`.`), `/rom/programs` and `/rom/programs/turtle` folder, making the path `.:/rom/programs:/rom/programs/turtle`.

### Returns

1.  `string` The current shell's path.

### See also

*   **`setPath`** To change the current path.

[](#v:setPath)setPath(path)
Source

Set the current program path.

Be careful to prefix directories with a `/`. Otherwise they will be searched for from the current directory, rather than the computer's root.

### Parameters

1.  path `string` The new program path.

### Changes

*   **New in version 1.2**

[](#v:resolve)resolve(path)
Source

Resolve a relative path to an absolute path.

The `fs` and `io` APIs work using absolute paths, and so we must convert any paths relative to the current directory to absolute ones. This does nothing when the path starts with `/`.

### Parameters

1.  path `string` The path to resolve.

### Usage

*   Resolve `startup.lua` when in the `rom` folder.
    

[](#v:resolveProgram)resolveProgram(command)
Source

Resolve a program, using the program path and list of aliases.

### Parameters

1.  command `string` The name of the program

### Returns

1.  `string` | nil The absolute path to the program, or `nil` if it could not be found.

### Usage

*   Locate the `hello` program.
    

### Changes

*   **New in version 1.2**
*   **Changed in version 1.80pr1:** Now searches for files with and without the `.lua` extension.

[](#v:programs)programs(\[include\_hidden\])
Source

Return a list of all programs on the path.

### Parameters

1.  include\_hidden? `boolean` Include hidden files. Namely, any which start with `.`.

### Returns

1.  { `string` } A list of available programs.

### Usage

### Changes

*   **New in version 1.2**

[](#v:complete)complete(sLine)
Source

Complete a shell command line.

This accepts an incomplete command, and completes the program name or arguments. For instance, `l` will be completed to `ls`, and `ls ro` will be completed to `ls rom/`.

Completion handlers for your program may be registered with `shell.setCompletionFunction`.

### Parameters

1.  sLine `string` The input to complete.

### Returns

1.  { `string` } | nil The list of possible completions.

### See also

*   **`_G.read`** For more information about completion.
*   **`shell.completeProgram`**
*   **`shell.setCompletionFunction`**
*   **`shell.getCompletionInfo`**

### Changes

*   **New in version 1.74**

[](#v:completeProgram)completeProgram(program)
Source

Complete the name of a program.

### Parameters

1.  program `string` The name of a program to complete.

### Returns

1.  { `string` } A list of possible completions.

### See also

*   **`cc.shell.completion.program`**

[](#v:setCompletionFunction)setCompletionFunction(program, complete)
Source

Set the completion function for a program. When the program is entered on the command line, this program will be called to provide auto-complete information.

The completion function accepts four arguments:

1.  The current shell. As completion functions are inherited, this is not guaranteed to be the shell you registered this function in.
2.  The index of the argument currently being completed.
3.  The current argument. This may be the empty string.
4.  A list of the previous arguments.

For instance, when completing `pastebin put rom/st` our pastebin completion function will receive the shell API, an index of 2, `rom/st` as the current argument, and a "previous" table of `{ "put" }`. This function may then wish to return a table containing `artup.lua`, indicating the entire command should be completed to `pastebin put rom/startup.lua`.

You completion entries may also be followed by a space, if you wish to indicate another argument is expected.

### Parameters

1.  program `string` The path to the program. This should be an absolute path _without_ the leading `/`.
2.  complete function(shell: `table`, index: `number`, argument: `string`, previous: { `string` }):{ `string` } | nil The completion function.

### See also

*   **`cc.shell.completion`** Various utilities to help with writing completion functions.
*   **`shell.complete`**
*   **`_G.read`** For more information about completion.

### Changes

*   **New in version 1.74**

[](#v:getCompletionInfo)getCompletionInfo()
Source

Get a table containing all completion functions.

This should only be needed when building custom shells. Use `setCompletionFunction` to add a completion function.

### Returns

1.  { \`string`\] = { fnComplete = `function` } } A table mapping the absolute path of programs, to their completion functions.

[](#v:getRunningProgram)getRunningProgram()
Source

Returns the path to the currently running program.

### Returns

1.  `string` The absolute path to the running program.

### Changes

*   **New in version 1.3**

[](#v:setAlias)setAlias(command, program)
Source

Add an alias for a program.

### Parameters

1.  command `string` The name of the alias to add.
2.  program `string` The name or path to the program.

### Usage

*   Alias `vim` to the `edit` program
    

### Changes

*   **New in version 1.2**

[](#v:clearAlias)clearAlias(command)
Source

Remove an alias.

### Parameters

1.  command `string` The alias name to remove.

[](#v:aliases)aliases()
Source

Get the current aliases for this shell.

Aliases are used to allow multiple commands to refer to a single program. For instance, the `list` program is aliased to `dir` or `ls`. Running `ls`, `dir` or `list` in the shell will all run the `list` program.

### Returns

1.  { \`string`\] = `string` } A table, where the keys are the names of aliases, and the values are the path to the program.

### See also

*   **`shell.setAlias`**
*   **`shell.resolveProgram`** This uses aliases when resolving a program name to an absolute path.

[](#v:openTab)openTab(...)
Source

Open a new `multishell` tab running a command.

This behaves similarly to `shell.run`, but instead returns the process index.

This function is only available if the `multishell` API is.

### Parameters

1.  ... `string` The command line to run.

### Returns

1.  `number` The ID of the new tab that was opened.

### Usage

*   Launch the Lua interpreter and switch to it.
    

### See also

*   **`shell.run`**
*   **`multishell.launch`**

### Changes

*   **New in version 1.6**

[](#v:switchTab)switchTab(id)
Source

Switch to the `multishell` tab with the given index.

### Parameters

1.  id `number` The tab to switch to.

### See also

*   **`multishell.setFocus`**

### Changes

*   **New in version 1.6**