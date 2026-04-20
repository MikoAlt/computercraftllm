# http

Make HTTP requests and WebSocket connections.

## Simple Requests
```
get(url, [headers], [binary])   -- GET request, returns response handle or nil, error
post(url, body, [headers], [binary])  -- POST request
```

## Response Handle Methods
```
handle.readAll()      -- Read entire response body
handle.readLine()     -- Read one line
handle.read([count])  -- Read bytes
handle.close()        -- Close handle
handle.getResponseCode()     -- HTTP status code (200, 404, etc)
handle.getResponseHeaders()  -- Response headers table
```

## Async Requests
```
request(url, [body], [headers], [binary], [method], [redirect])
-- Non-blocking. Fires "http_success" or "http_failure" event
```

## WebSockets
```
websocket(url, [headers])  -- Connect to WebSocket, returns handle or nil, error
websocketAsync(url, [headers])  -- Non-blocking, fires "websocket_success/failure"
```

## WebSocket Handle
```
ws.send(message, [binary])  -- Send message
ws.receive([timeout])       -- Wait for message, returns data or nil
ws.close()                  -- Close connection
```

## URL Checking
```
checkURL(url)          -- Async check if URL is allowed
checkURLSync(url)      -- Sync check, returns true/false, error
```

## Example
```lua
local response = http.get("https://example.com/api")
if response then
    print(response.readAll())
    response.close()
end
```
