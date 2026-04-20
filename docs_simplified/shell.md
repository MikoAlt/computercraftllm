# shell

Command shell for running programs and managing paths.

## Running Programs
```
run(program, ...)        -- Run program with args, returns success
execute(program, ...)    -- Run in current shell, returns success
exit()                   -- Exit current shell
```

## Path Resolution
```
resolve(path)            -- Resolve relative path to absolute
resolveProgram(name)     -- Find program in path
dir()                    -- Get current directory
setDir(path)             -- Change current directory
```

## Program Path
```
path()                   -- Get program search path (colon-separated)
setPath(path)            -- Set search path
programs([hidden])       -- List available programs
```

## Aliases
```
aliases()                -- Get all aliases {alias=program}
setAlias(alias, program) -- Create alias
clearAlias(alias)        -- Remove alias
```

## Completion
```
complete(prefix)                      -- Complete partial command
setCompletionFunction(prog, func)     -- Set tab completion for program
getCompletionInfo()                   -- Get completion functions
```

## Running Shell
```
getRunningProgram()      -- Path of current program
openTab(program, ...)    -- Open in new tab (multishell)
switchTab(id)            -- Switch to tab
```
