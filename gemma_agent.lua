-- Gemma Code Execution Agent for ComputerCraft (Google AI Studio)
-- LLM generates Lua code which gets executed directly

require("cc_compat")

local sleep = os.sleep

local API_KEY = "PUT_YOUR_API_KEY"
local MODEL_NAME = "gemma-3-27b-it"
local API_URL = "https://generativelanguage.googleapis.com/v1beta/models/" ..
    MODEL_NAME .. ":generateContent?key=" .. API_KEY
local MAX_ITERATIONS = 50
local DOCS_SIMPLE = "docs_simplified"
local DOCS_FULL = "docs"

local loadedDocs = {}

local function getEnvironmentInfo()
    local info = {}

    table.insert(info, "## YOUR CURRENT DEVICE")

    if turtle then
        table.insert(info, "**YOU ARE A TURTLE** - You CAN move, dig, place, attack, and use inventory.")
        local fuel = turtle.getFuelLevel()
        table.insert(info, "- Fuel: " .. (fuel == "unlimited" and "unlimited" or tostring(fuel)))
        local slot = turtle.getSelectedSlot()
        local item = turtle.getItemDetail(slot)
        table.insert(info,
            "- Selected slot: " .. slot .. (item and (" (" .. item.name .. " x" .. item.count .. ")") or " (empty)"))
    elseif pocket then
        table.insert(info, "**YOU ARE A POCKET COMPUTER** - You CANNOT move or dig. Portable only.")
    elseif commands then
        table.insert(info, "**YOU ARE A COMMAND COMPUTER** - You can run Minecraft commands with commands.exec()")
    else
        table.insert(info, "**YOU ARE A REGULAR COMPUTER** - You CANNOT move or dig. Stationary terminal only.")
    end

    table.insert(info, "- ID: " .. os.getComputerID())
    local label = os.getComputerLabel()
    if label then table.insert(info, "- Label: " .. label) end

    if peripheral then
        local peripherals = peripheral.getNames()
        if #peripherals > 0 then
            table.insert(info, "- Peripherals: " .. table.concat(peripherals, ", "))
        end
    end

    table.insert(info, "- Time: " .. textutils.formatTime(os.time(), true))

    return table.concat(info, "\n")
end

local function loadSystemPrompt()
    local base = "You are a helpful AI assistant in ComputerCraft."
    if fs.exists("llms.txt") then
        local f = fs.open("llms.txt", "r")
        base = f.readAll()
        f.close()
    end
    return base .. "\n\n" .. getEnvironmentInfo()
end

local function listAvailableDocs()
    local docs = {}
    local seen = {}
    for _, dir in ipairs({ DOCS_SIMPLE, DOCS_FULL }) do
        if fs.exists(dir) then
            for _, f in ipairs(fs.list(dir)) do
                if f:match("%.md$") then
                    local name = f:gsub("%.md$", "")
                    if not seen[name] then
                        seen[name] = true
                        table.insert(docs, name)
                    end
                end
            end
        end
    end
    return docs
end

local function fetchDoc(name)
    local simplePath = DOCS_SIMPLE .. "/" .. name .. ".md"
    local fullPath = DOCS_FULL .. "/" .. name .. ".md"
    local path = fs.exists(simplePath) and simplePath or (fs.exists(fullPath) and fullPath or nil)
    if not path then
        return nil, "Doc not found: " .. name
    end
    local f = fs.open(path, "r")
    local content = f.readAll()
    f.close()
    loadedDocs[name] = content
    return content
end

local function clearDoc(name)
    if name == "all" then
        loadedDocs = {}
        return true, "Cleared all docs"
    end
    if loadedDocs[name] then
        loadedDocs[name] = nil
        return true, "Cleared: " .. name
    end
    return false, "Doc not loaded: " .. name
end

local function getLoadedDocsContext()
    local parts = {}
    for name, content in pairs(loadedDocs) do
        table.insert(parts, "=== " .. name .. " API ===\n" .. content)
    end
    return table.concat(parts, "\n\n")
end

local lastApiCall = 0
local API_DELAY = 3

local function callApi(messages, systemPrompt)
    local now = os.clock()
    local elapsed = now - lastApiCall
    if elapsed < API_DELAY then
        local waitTime = API_DELAY - elapsed
        print("  [Rate limit: waiting " .. string.format("%.1f", waitTime) .. "s...]")
        sleep(waitTime)
    end
    lastApiCall = os.clock()

    local contents = {}

    local fullPrompt = systemPrompt
    local docsContext = getLoadedDocsContext()
    if docsContext ~= "" then
        fullPrompt = fullPrompt .. "\n\n## Loaded API Documentation\n\n" .. docsContext
    end

    table.insert(contents, { role = "user", parts = { { text = fullPrompt } } })
    table.insert(contents, { role = "model", parts = { { text = "Understood." } } })

    for _, msg in ipairs(messages) do
        local role = msg.role == "assistant" and "model" or "user"
        table.insert(contents, { role = role, parts = { { text = msg.content } } })
    end

    local body = textutils.serializeJSON({
        contents = contents,
        generationConfig = { temperature = 0.7, topP = 0.95, maxOutputTokens = 2048 }
    })

    local response, err = http.post(API_URL, body, { ["Content-Type"] = "application/json" })
    if not response then return nil, "HTTP error: " .. tostring(err) end

    local data = textutils.unserializeJSON(response.readAll())
    response.close()

    if data and data.candidates and data.candidates[1] then
        local candidate = data.candidates[1]
        if candidate.content and candidate.content.parts and candidate.content.parts[1] then
            return candidate.content.parts[1].text
        end
    end

    if data and data.error then
        return nil, "API error: " .. (data.error.message or "Unknown")
    end

    return nil, "Invalid API response"
end

local function extractCode(text)
    local code = text:match("```lua%s*(.-)%s*```")
    if not code then code = text:match("```%s*(.-)%s*```") end
    return code
end

local function executeCode(code)
    local env = setmetatable({
        fetch_doc = fetchDoc,
        clear_doc = clearDoc,
        list_docs = listAvailableDocs,
    }, { __index = _ENV })

    local fn, err = load(code, "agent", "t", env)
    if not fn then
        return false, "Syntax error: " .. tostring(err)
    end

    local outputLines = {}
    local oldPrint = print

    env.print = function(...)
        local args = { ... }
        local line = ""
        for i, v in ipairs(args) do
            line = line .. (i > 1 and "\t" or "") .. tostring(v)
        end
        table.insert(outputLines, line)
        oldPrint(...)
    end

    local ok, result = pcall(fn)

    if not ok then
        return false, "Runtime error: " .. tostring(result)
    end

    local output = table.concat(outputLines, "\n")
    if result ~= nil then
        output = output .. (output ~= "" and "\n" or "") .. "Returned: " .. textutils.serialize(result)
    end

    return true, output ~= "" and output or "Code executed successfully (no output)"
end

local function getCodeTitle(code)
    local firstLine = code:match("^[^\n]+") or code:sub(1, 50)
    if #firstLine > 60 then firstLine = firstLine:sub(1, 57) .. "..." end
    return "[Executed: " .. firstLine .. "]"
end

local function countWords(history)
    local total = 0
    for _, msg in ipairs(history) do
        for _ in msg.content:gmatch("%S+") do total = total + 1 end
    end
    return total
end

local function summarizeHistory(history, systemPrompt)
    local summaryPrompt =
    "Summarize this conversation in 2-3 sentences, focusing on what was accomplished and any important context:"
    local contents = {}
    for _, msg in ipairs(history) do
        table.insert(contents, msg.role .. ": " .. msg.content)
    end

    local tempHistory = { { role = "user", content = summaryPrompt .. "\n\n" .. table.concat(contents, "\n\n") } }
    local summary, err = callApi(tempHistory, systemPrompt)

    if summary then
        return { { role = "user", content = "[Previous conversation summary]: " .. summary } }
    end
    return history
end

local function run(userMessage, history, systemPrompt)
    table.insert(history, { role = "user", content = userMessage })

    if countWords(history) > 16000 then
        print("  [Summarizing long conversation...]")
        history = summarizeHistory(history, systemPrompt)
        table.insert(history, { role = "user", content = userMessage })
    end

    for i = 1, MAX_ITERATIONS do
        local response, err = callApi(history, systemPrompt)
        if not response then return "Error: " .. tostring(err), history end

        local code = extractCode(response)

        if not code then
            table.insert(history, { role = "assistant", content = response })
            if response:find("%*%*DONE%*%*") then
                return response, history
            end

            local cleaned = response:gsub("%s+$", "")
            if not cleaned:find("%[Executed:") then print(cleaned) end

            table.insert(history,
                {
                    role = "user",
                    content =
                    "Continue with the next step. Execute code for the next action. Only say **DONE** when the task is fully complete."
                })
        else
            table.insert(history, { role = "assistant", content = response })

            print("  [Executing code...]")
            print("  +-----------------------------")
            for line in code:gmatch("[^\n]+") do
                print("  | " .. line)
            end
            print("  +-----------------------------")
            local ok, output = executeCode(code)
            if ok then
                print("  [OK]")
                local textOnly = response:gsub("```lua.-```", ""):gsub("```.-```", ""):gsub("^%s+", ""):gsub("%s+$", "")
                history[#history].content = textOnly .. "\n" .. getCodeTitle(code)
            else
                print("  [ERROR] " .. output)
            end

            local resultMsg = ok and "[Code OK]: " .. output or "[Code ERROR]: " .. output
            if ok then
                table.insert(history,
                    {
                        role = "user",
                        content = resultMsg ..
                            "\n\nContinue with the next step. (Or say **DONE** if finished)"
                    })
            else
                table.insert(history, { role = "user", content = resultMsg .. "\n\nFix the error and continue." })
            end
        end
    end

    return "Max iterations reached", history
end

local HISTORY_FILE = ".chat_history"

local function saveHistory(history)
    local f = fs.open(HISTORY_FILE, "w")
    f.write(textutils.serialize(history))
    f.close()
end

local function loadHistory()
    if fs.exists(HISTORY_FILE) then
        local f = fs.open(HISTORY_FILE, "r")
        local data = f.readAll()
        f.close()
        local ok, result = pcall(textutils.unserialize, data)
        if ok and type(result) == "table" then
            return result
        end
    end
    return {}
end

local function main()
    print("=== Gemma Agent for ComputerCraft ===")
    print("Commands: exit, clear, docs")
    print()

    local systemPrompt = loadSystemPrompt()
    local history = loadHistory()

    if #history > 0 then
        print("(Loaded " .. #history .. " messages from history)")
        print()
    end

    while true do
        write("> ")
        local input = read()

        if input == "exit" then
            saveHistory(history)
            break
        elseif input == "clear" then
            history = {}
            loadedDocs = {}
            if fs.exists(HISTORY_FILE) then fs.delete(HISTORY_FILE) end
            print("Conversation and docs cleared.")
        elseif input == "docs" then
            local available = listAvailableDocs()
            local loaded = {}
            for k in pairs(loadedDocs) do table.insert(loaded, k) end
            print("Available: " .. table.concat(available, ", "))
            print("Loaded: " .. (#loaded > 0 and table.concat(loaded, ", ") or "none"))
        elseif input ~= "" then
            local response = run(input, history, systemPrompt)
            saveHistory(history)
            print()
            local code = extractCode(response)
            if code then
                local textOnly = response:gsub("```lua.-```", ""):gsub("```.-```", ""):gsub("^%s+", ""):gsub("%s+$", "")
                if textOnly ~= "" and not textOnly:find("%[Executed:") then print(textOnly) end
            else
                local cleaned = response:gsub("%s+$", "")
                if not cleaned:find("%[Executed:") then print(cleaned) end
            end
        end
    end
end

if not ... then main() end

return { run = run, executeCode = executeCode, fetchDoc = fetchDoc, clearDoc = clearDoc }
