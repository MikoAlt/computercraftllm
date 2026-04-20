# ComputerCraft LLM Agent

An AI agent that uses Google Gemini to generate and execute Lua code directly in ComputerCraft. The LLM writes code, it runs, and you see the results.

## Setup

1. **Get an API key** from [Google AI Studio](https://aistudio.google.com/app/apikey)
2. **Edit `gemma_agent.lua`** and replace `PUT_YOUR_API_KEY` with your key:
   ```lua
   local API_KEY = "your-api-key-here"
   ```

## Running

### In ComputerCraft (in-game)
```lua
lua gemma_agent.lua
```

### Outside ComputerCraft (standard Lua)
```bash
lua gemma_agent.lua
```

Requires: `luarocks install luasocket luasec`

## Usage

Run the agent and type natural language requests:

```
> go forward 3 times and turn left
```

The agent will:
1. Generate Lua code to accomplish your task
2. Execute it in ComputerCraft
3. Report the results
4. Continue with the next step until done

### Commands

- `exit` - Save conversation and exit
- `clear` - Clear conversation history and loaded docs
- `docs` - List available/loaded documentation

### Special Markers

- `**DONE**` - Tell the agent the task is complete

### Loading Documentation

The agent has access to various API docs. Load them on-demand:

```lua
list_docs()  -- List available docs
fetch_doc("turtle")  -- Load turtle API docs
clear_doc("turtle")  -- Unload turtle docs
clear_doc("all")  -- Clear all loaded docs
```

## Project Structure

```
computercraftllm/
├── gemma_agent.lua    # Main agent
├── cc_compat.lua     # StdLua compatibility layer
├── llms.txt          # System prompt (optional)
├── docs/             # Full API documentation
└── docs_simplified/ # Simplified API documentation
```

## API Documentation

Available docs in `docs/` and `docs_simplified/`:

- `_G` - Global functions
- `colors` - Color constants
- `commands` - Command computer
- `disk` - Disk drives
- `fs` - Filesystem
- `gps` - GPS
- `help` - Help system
- `http` - HTTP
- `io` - I/O
- `keys` - Key codes
- `multishell` - Multi-shell
- `os` - OS
- `paintutils` - Paintutils
- `parallel` - Parallel
- `peripheral` - Peripherals
- `pocket` - Pocket computers
- `rednet` - Rednet
- `redstone` - Redstone
- `settings` - Settings
- `shell` - Shell
- `term` - Terminal
- `textutils` - Textutils
- `vector` - Vector
- `window` - Window

## Configuration

Edit the top of `gemma_agent.lua` to customize:

```lua
local MODEL_NAME = "gemma-3-27b-it"    -- Model to use
local MAX_ITERATIONS = 50          -- Max turns per request
local API_DELAY = 3                -- Rate limit delay (seconds)
```