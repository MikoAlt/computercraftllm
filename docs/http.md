# http
Make HTTP requests, sending and receiving data to a remote web server.

### See also

*   **`Allowing access to local IPs`** To allow accessing servers running on your local network.

### Changes

*   **New in version 1.1**


|get(...)           |Make a HTTP GET request to the given url.               |
|-------------------|--------------------------------------------------------|
|post(...)          |Make a HTTP POST request to the given url.              |
|request(...)       |Asynchronously make a HTTP request to the given url.    |
|checkURLAsync(url) |Asynchronously determine whether a URL can be requested.|
|checkURL(url)      |Determine whether a URL can be requested.               |
|websocketAsync(...)|Asynchronously open a websocket.                        |
|websocket(...)     |Open a websocket.                                       |


[](#v:get)get(...)
Source

Make a HTTP GET request to the given url.

### Parameters

1.  url `string` The url to request
2.  headers? { \`string`\] = `string` } Additional headers to send as part of this request.
3.  binary? `boolean` = `false` Whether the response handle should be opened in binary mode.

#### Or

1.  request { url = `string`, headers? = { \`string`\] = `string` }, binary? = `boolean`, method? = `string`, redirect? = `boolean`, timeout? = `number` } Options for the request. See `http.request` for details on how these options behave.

### Returns

1.  `Response` The resulting http response, which can be read from.

#### Or

1.  nil When the http request failed, such as in the event of a 404 error or connection timeout.
2.  `string` A message detailing why the request failed.
3.  `Response` | nil The failing http response, if available.

### Usage

*   Make a request to example.tweaked.cc, and print the returned page.
    
    ```
local request = http.get("https://example.tweaked.cc")
print(request.readAll())

request.close()
```

    

### Changes

*   **Changed in version 1.63:** Added argument for headers.
*   **Changed in version 1.80pr1:** Response handles are now returned on error if available.
*   **Changed in version 1.80pr1:** Added argument for binary handles.
*   **Changed in version 1.80pr1.6:** Added support for table argument.
*   **Changed in version 1.86.0:** Added PATCH and TRACE methods.
*   **Changed in version 1.105.0:** Added support for custom timeouts.
*   **Changed in version 1.109.0:** The returned response now reads the body as raw bytes, rather than decoding from UTF-8.

[](#v:post)post(...)
Source

Make a HTTP POST request to the given url.

### Parameters

1.  url `string` The url to request
2.  body `string` The body of the POST request.
3.  headers? { \`string`\] = `string` } Additional headers to send as part of this request.
4.  binary? `boolean` = `false` Whether the response handle should be opened in binary mode.

#### Or

1.  request { url = `string`, body? = `string`, headers? = { \`string`\] = `string` }, binary? = `boolean`, method? = `string`, redirect? = `boolean`, timeout? = `number` } Options for the request. See `http.request` for details on how these options behave.

### Returns

1.  `Response` The resulting http response, which can be read from.

#### Or

1.  nil When the http request failed, such as in the event of a 404 error or connection timeout.
2.  `string` A message detailing why the request failed.
3.  `Response` | nil The failing http response, if available.

### Changes

*   **New in version 1.31**
*   **Changed in version 1.63:** Added argument for headers.
*   **Changed in version 1.80pr1:** Response handles are now returned on error if available.
*   **Changed in version 1.80pr1:** Added argument for binary handles.
*   **Changed in version 1.80pr1.6:** Added support for table argument.
*   **Changed in version 1.86.0:** Added PATCH and TRACE methods.
*   **Changed in version 1.105.0:** Added support for custom timeouts.
*   **Changed in version 1.109.0:** The returned response now reads the body as raw bytes, rather than decoding from UTF-8.

[](#v:request)request(...)
Source

Asynchronously make a HTTP request to the given url.

This returns immediately, a `http_success` or `http_failure` will be queued once the request has completed.

### Parameters

1.  url `string` The url to request
2.  body? `string` An optional string containing the body of the request. If specified, a `POST` request will be made instead.
3.  headers? { \`string`\] = `string` } Additional headers to send as part of this request.
4.  binary? `boolean` = `false` Whether the response handle should be opened in binary mode.

#### Or

1.  request { url = `string`, body? = `string`, headers? = { \`string`\] = `string` }, binary? = `boolean`, method? = `string`, redirect? = `boolean`, timeout? = `number` }
    
    Options for the request.
    
    This table form is an expanded version of the previous syntax. All arguments from above are passed in as fields instead (for instance, `http.request("https://example.com")` becomes `http.request { url = "https://example.com" }`). This table also accepts several additional options:
    
    *   `method`: Which HTTP method to use, for instance `"PATCH"` or `"DELETE"`.
    *   `redirect`: Whether to follow HTTP redirects. Defaults to true.
    *   `timeout`: The connection timeout, in seconds.

### See also

*   **`http.get`** For a synchronous way to make GET requests.
*   **`http.post`** For a synchronous way to make POST requests.

### Changes

*   **Changed in version 1.63:** Added argument for headers.
*   **Changed in version 1.80pr1:** Added argument for binary handles.
*   **Changed in version 1.80pr1.6:** Added support for table argument.
*   **Changed in version 1.86.0:** Added PATCH and TRACE methods.
*   **Changed in version 1.105.0:** Added support for custom timeouts.
*   **Changed in version 1.109.0:** The returned response now reads the body as raw bytes, rather than decoding from UTF-8.

[](#v:checkURLAsync)checkURLAsync(url)
Source

Asynchronously determine whether a URL can be requested.

If this returns `true`, one should also listen for `http_check` which will container further information about whether the URL is allowed or not.

### Parameters

1.  url `string` The URL to check.

### Returns

1.  true When this url is not invalid. This does not imply that it is allowed - see the comment above.

#### Or

1.  false When this url is invalid.
2.  `string` A reason why this URL is not valid (for instance, if it is malformed, or blocked).

### See also

*   **`http.checkURL`** For a synchronous version.

[](#v:checkURL)checkURL(url)
Source

Determine whether a URL can be requested.

If this returns `true`, one should also listen for `http_check` which will container further information about whether the URL is allowed or not.

### Parameters

1.  url `string` The URL to check.

### Returns

1.  true When this url is valid and can be requested via `http.request`.

#### Or

1.  false When this url is invalid.
2.  `string` A reason why this URL is not valid (for instance, if it is malformed, or blocked).

### Usage

### See also

*   **`http.checkURLAsync`** For an asynchronous version.

[](#v:websocketAsync)websocketAsync(...)
Source

Asynchronously open a websocket.

This returns immediately, a `websocket_success` or `websocket_failure` will be queued once the request has completed.

### Parameters

1.  url `string` The websocket url to connect to. This should have the `ws://` or `wss://` protocol.
2.  headers? { \`string`\] = `string` } Additional headers to send as part of the initial websocket connection.

#### Or

1.  request { url = `string`, headers? = { \`string`\] = `string` }, timeout? = `number` } Options for the websocket. See `http.websocket` for details on how these options behave.

### See also

*   **`websocket_success`**
*   **`websocket_failure`**

### Changes

*   **New in version 1.80pr1.3**
*   **Changed in version 1.95.3:** Added User-Agent to default headers.
*   **Changed in version 1.105.0:** Added support for table argument and custom timeout.
*   **Changed in version 1.109.0:** Non-binary websocket messages now use the raw bytes rather than using UTF-8.

[](#v:websocket)websocket(...)
Source

Open a websocket.

### Parameters

1.  url `string` The websocket url to connect to. This should have the `ws://` or `wss://` protocol.
2.  headers? { \`string`\] = `string` } Additional headers to send as part of the initial websocket connection.

#### Or

1.  request { url = `string`, headers? = { \`string`\] = `string` }, timeout? = `number` }
    
    Options for the websocket.
    
    This table form is an expanded version of the previous syntax. All arguments from above are passed in as fields instead (for instance, `http.websocket("https://example.com")` becomes `http.websocket { url = "https://example.com" }`). This table also accepts the following additional options:
    
    *   `timeout`: The connection timeout, in seconds.

### Returns

1.  `Websocket` The websocket connection.

#### Or

1.  false If the websocket connection failed.
2.  `string` An error message describing why the connection failed.

### Usage

*   Connect to an echo websocket and send a message.
    
    ```
local ws = assert(http.websocket("wss://example.tweaked.cc/echo"))
ws.send("Hello!") 
print(ws.receive()) 
ws.close()
```

    

### Changes

*   **New in version 1.80pr1.1**
*   **Changed in version 1.80pr1.3:** No longer asynchronous.
*   **Changed in version 1.95.3:** Added User-Agent to default headers.
*   **Changed in version 1.105.0:** Added support for table argument and custom timeout.
*   **Changed in version 1.109.0:** Non-binary websocket messages now use the raw bytes rather than using UTF-8.

### Types

### [](#ty:Response)Response

A http response. This provides the same methods as a file, though provides several request specific methods.

### See also

*   **`http.request`** On how to make a http request.

[](#ty:Response:getResponseCode)Response.getResponseCode()
Source

Returns the response code and response message returned by the server.

### Returns

1.  `number` The response code (i.e. 200)
2.  `string` The response message (i.e. "OK")

### Changes

*   **Changed in version 1.80pr1.13:** Added response message return value.

[](#ty:Response:getResponseHeaders)Response.getResponseHeaders()
Source

Get a table containing the response's headers, in a format similar to that required by `http.request`. If multiple headers are sent with the same name, they will be combined with a comma.

### Returns

1.  { \`string`\] = `string` } The response's headers.

### Usage

*   Make a request to example.tweaked.cc, and print the returned headers.
    

### [](#ty:Websocket)Websocket

A websocket, which can be used to send and receive messages with a web server.

### See also

*   **`http.websocket`** On how to open a websocket.

[](#ty:Websocket:receive)Websocket.receive(\[timeout\])
Source

Wait for a message from the server.

### Parameters

1.  timeout? `number` The number of seconds to wait if no message is received.

### Returns

1.  `string` The received message.
2.  `boolean` If this was a binary message.

#### Or

1.  nil If the websocket was closed while waiting, or if we timed out.
2.  `string` The reason we failed to receive a message. Either the reason the websocket was closed (as returned by `websocket_closed`, or the string `"Timed out"`.

### Throws

*   If the websocket has been closed.
    

### Changes

*   **Changed in version 1.80pr1.13:** Added return value indicating whether the message was binary.
*   **Changed in version 1.87.0:** Added timeout argument.
*   **Changed in version 1.117.0:** Added return value indicating why receiving the message failed.

[](#ty:Websocket:send)Websocket.send(message \[, binary\])
Source

Send a websocket message to the connected server.

### Parameters

1.  message `string` The message to send.
2.  binary? `boolean` Whether this message should be treated as a binary message.

### Throws

*   If the message is too large.
    
*   If the websocket has been closed.
    

### Changes

*   **Changed in version 1.81.0:** Added argument for binary mode.

[](#ty:Websocket:close)Websocket.close()
Source

Close this websocket. This will terminate the connection, meaning messages can no longer be sent or received along it.

[](#ty:Websocket:getResponseHeaders)Websocket.getResponseHeaders()
Source

Get a table containing the headers from the handshake response, in a format similar to that required by `http.request`. If multiple headers are sent with the same name, they will be combined with a comma.

### Returns

1.  { \`string`\] = `string` } The response's headers.

### Usage

*   Make a websocket connection to example.tweaked.cc, and print the returned headers.
    

### Changes

*   **New in version 1.107.0**