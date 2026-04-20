# rednet

High-level networking over modems. Requires modem peripheral.

## Setup
```
open(side)           -- Open modem on side ("top", "left", etc)
close([side])        -- Close modem(s)
isOpen([side])       -- Is modem open?
```

## Sending
```
send(id, message, [protocol])       -- Send to specific computer ID
broadcast(message, [protocol])      -- Send to all computers
```

## Receiving
```
receive([protocol], [timeout])      -- Wait for message
-- Returns: senderID, message, protocol (or nil on timeout)
```

## Hostnames (DNS-like)
```
host(protocol, hostname)            -- Register as host
unhost(protocol)                    -- Unregister
lookup(protocol, [hostname])        -- Find hosts, returns ID(s)
```

## Example
```lua
rednet.open("right")

-- Send message
rednet.send(5, "Hello computer 5!")

-- Receive with timeout
local id, msg = rednet.receive(nil, 5)
if id then
    print("From " .. id .. ": " .. msg)
end

-- Protocol-based communication
rednet.host("myprotocol", "server1")
rednet.broadcast("ping", "myprotocol")
```

## Notes
- Each computer has unique ID: os.getComputerID()
- Wireless modems have limited range
- Ender modems work across dimensions
