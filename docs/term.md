# term
Interact with a computer's terminal or monitors, writing text and drawing ASCII graphics.

Writing to the terminal
-----------------------

The simplest operation one can perform on a terminal is displaying (or writing) some text. This can be performed with the `term.write` method.

When you write text, this advances the cursor, so the next call to `term.write` will write text immediately after the previous one.

`term.getCursorPos` and `term.setCursorPos` can be used to manually change the cursor's position.

`term.write` is a relatively basic and low-level function, and does not handle more advanced features such as line breaks or word wrapping. If you just want to display text to the screen, you probably want to use `print` or `write` instead.

Colours
-------

So far we've been writing text in black and white. However, advanced computers are also capable of displaying text in a variety of colours, with the `term.setTextColour` and `term.setBackgroundColour` functions.

These functions accept any of the constants from the `colors` API. Combinations of colours may be accepted, but will only display a single colour (typically following the behaviour of `colors.toBlit`).

The `paintutils` API provides several helpful functions for displaying graphics using `term.setBackgroundColour`.



* nativePaletteColour(colour): nativePaletteColor(colour)
  * Get the default palette value for a colour.: Get the default palette value for a colour.
* nativePaletteColour(colour): write(text)
  * Get the default palette value for a colour.: Write text at the current cursor position, moving the cursor to the end of the text.
* nativePaletteColour(colour): scroll(y)
  * Get the default palette value for a colour.: Move all positions up (or down) by y pixels.
* nativePaletteColour(colour): getCursorPos()
  * Get the default palette value for a colour.: Get the position of the cursor.
* nativePaletteColour(colour): setCursorPos(x, y)
  * Get the default palette value for a colour.: Set the position of the cursor.
* nativePaletteColour(colour): getCursorBlink()
  * Get the default palette value for a colour.: Checks if the cursor is currently blinking.
* nativePaletteColour(colour): setCursorBlink(blink)
  * Get the default palette value for a colour.: Sets whether the cursor should be visible (and blinking) at the current cursor position.
* nativePaletteColour(colour): getSize()
  * Get the default palette value for a colour.: Get the size of the terminal.
* nativePaletteColour(colour): clear()
  * Get the default palette value for a colour.: Clears the terminal, filling it with the current background colour.
* nativePaletteColour(colour): clearLine()
  * Get the default palette value for a colour.: Clears the line the cursor is currently on, filling it with the current background colour.
* nativePaletteColour(colour): getTextColour()
  * Get the default palette value for a colour.: Return the colour that new text will be written as.
* nativePaletteColour(colour): getTextColor()
  * Get the default palette value for a colour.: Return the colour that new text will be written as.
* nativePaletteColour(colour): setTextColour(colour)
  * Get the default palette value for a colour.: Set the colour that new text will be written as.
* nativePaletteColour(colour): setTextColor(colour)
  * Get the default palette value for a colour.: Set the colour that new text will be written as.
* nativePaletteColour(colour): getBackgroundColour()
  * Get the default palette value for a colour.: Return the current background colour.
* nativePaletteColour(colour): getBackgroundColor()
  * Get the default palette value for a colour.: Return the current background colour.
* nativePaletteColour(colour): setBackgroundColour(colour)
  * Get the default palette value for a colour.: Set the current background colour.
* nativePaletteColour(colour): setBackgroundColor(colour)
  * Get the default palette value for a colour.: Set the current background colour.
* nativePaletteColour(colour): isColour()
  * Get the default palette value for a colour.: Determine if this terminal supports colour.
* nativePaletteColour(colour): isColor()
  * Get the default palette value for a colour.: Determine if this terminal supports colour.
* nativePaletteColour(colour): blit(text, textColour, backgroundColour)
  * Get the default palette value for a colour.: Writes text to the terminal with the specific foreground and background colours.
* nativePaletteColour(colour): setPaletteColour(...)
  * Get the default palette value for a colour.: Set the palette for a specific colour.
* nativePaletteColour(colour): setPaletteColor(...)
  * Get the default palette value for a colour.: Set the palette for a specific colour.
* nativePaletteColour(colour): getPaletteColour(colour)
  * Get the default palette value for a colour.: Get the current palette for a specific colour.
* nativePaletteColour(colour): getPaletteColor(colour)
  * Get the default palette value for a colour.: Get the current palette for a specific colour.
* nativePaletteColour(colour): redirect(target)
  * Get the default palette value for a colour.: Redirects terminal output to a monitor, a window, or any other custom terminal object.
* nativePaletteColour(colour): current()
  * Get the default palette value for a colour.: Returns the current terminal object of the computer.
* nativePaletteColour(colour): native()
  * Get the default palette value for a colour.: Get the native terminal object of the current computer.


[](#v:nativePaletteColour)nativePaletteColour(colour)
Source

Get the default palette value for a colour.

### Parameters

1.  colour `number` The colour whose palette should be fetched.

### Returns

1.  `number` The red channel, will be between 0 and 1.
2.  `number` The green channel, will be between 0 and 1.
3.  `number` The blue channel, will be between 0 and 1.

### Throws

*   When given an invalid colour.
    

### See also

*   **`term.Redirect.setPaletteColour`** To change the palette colour.

### Changes

*   **New in version 1.81.0**

[](#v:nativePaletteColor)nativePaletteColor(colour)
Source

Get the default palette value for a colour.

### Parameters

1.  colour `number` The colour whose palette should be fetched.

### Returns

1.  `number` The red channel, will be between 0 and 1.
2.  `number` The green channel, will be between 0 and 1.
3.  `number` The blue channel, will be between 0 and 1.

### Throws

*   When given an invalid colour.
    

### See also

*   **`term.Redirect.setPaletteColour`** To change the palette colour.

### Changes

*   **New in version 1.81.0**

[](#v:write)write(text)
Source

Write `text` at the current cursor position, moving the cursor to the end of the text.

Unlike functions like `write` and `print`, this does not wrap the text - it simply copies the text to the current terminal line.

### Parameters

1.  text `string` The text to write.

[](#v:scroll)scroll(y)
Source

Move all positions up (or down) by `y` pixels.

Every pixel in the terminal will be replaced by the line `y` pixels below it. If `y` is negative, it will copy pixels from above instead.

### Parameters

1.  y `number` The number of lines to move up by. This may be a negative number.

[](#v:getCursorPos)getCursorPos()
Source

Get the position of the cursor.

### Returns

1.  `number` The x position of the cursor.
2.  `number` The y position of the cursor.

[](#v:setCursorPos)setCursorPos(x, y)
Source

Set the position of the cursor. terminal writes will begin from this position.

### Parameters

1.  x `number` The new x position of the cursor.
2.  y `number` The new y position of the cursor.

[](#v:getCursorBlink)getCursorBlink()
Source

Checks if the cursor is currently blinking.

### Returns

1.  `boolean` If the cursor is blinking.

### Changes

*   **New in version 1.80pr1.9**

[](#v:setCursorBlink)setCursorBlink(blink)
Source

Sets whether the cursor should be visible (and blinking) at the current cursor position.

### Parameters

1.  blink `boolean` Whether the cursor should blink.

[](#v:getSize)getSize()
Source

Get the size of the terminal.

### Returns

1.  `number` The terminal's width.
2.  `number` The terminal's height.

[](#v:clear)clear()
Source

Clears the terminal, filling it with the current background colour.

[](#v:clearLine)clearLine()
Source

Clears the line the cursor is currently on, filling it with the current background colour.

[](#v:getTextColour)getTextColour()
Source

Return the colour that new text will be written as.

### Returns

1.  `number` The current text colour.

### See also

*   **`colors`** For a list of colour constants, returned by this function.

### Changes

*   **New in version 1.74**

[](#v:getTextColor)getTextColor()
Source

Return the colour that new text will be written as.

### Returns

1.  `number` The current text colour.

### See also

*   **`colors`** For a list of colour constants, returned by this function.

### Changes

*   **New in version 1.74**

[](#v:setTextColour)setTextColour(colour)
Source

Set the colour that new text will be written as.

### Parameters

1.  colour `number` The new text colour.

### See also

*   **`colors`** For a list of colour constants.

### Changes

*   **New in version 1.45**
*   **Changed in version 1.80pr1:** Standard computers can now use all 16 colors, being changed to grayscale on screen.

[](#v:setTextColor)setTextColor(colour)
Source

Set the colour that new text will be written as.

### Parameters

1.  colour `number` The new text colour.

### See also

*   **`colors`** For a list of colour constants.

### Changes

*   **New in version 1.45**
*   **Changed in version 1.80pr1:** Standard computers can now use all 16 colors, being changed to grayscale on screen.

[](#v:getBackgroundColour)getBackgroundColour()
Source

Return the current background colour. This is used when writing text and clearing the terminal.

### Returns

1.  `number` The current background colour.

### See also

*   **`colors`** For a list of colour constants, returned by this function.

### Changes

*   **New in version 1.74**

[](#v:getBackgroundColor)getBackgroundColor()
Source

Return the current background colour. This is used when writing text and clearing the terminal.

### Returns

1.  `number` The current background colour.

### See also

*   **`colors`** For a list of colour constants, returned by this function.

### Changes

*   **New in version 1.74**

[](#v:setBackgroundColour)setBackgroundColour(colour)
Source

Set the current background colour. This is used when writing text and clearing the terminal.

### Parameters

1.  colour `number` The new background colour.

### See also

*   **`colors`** For a list of colour constants.

### Changes

*   **New in version 1.45**
*   **Changed in version 1.80pr1:** Standard computers can now use all 16 colors, being changed to grayscale on screen.

[](#v:setBackgroundColor)setBackgroundColor(colour)
Source

Set the current background colour. This is used when writing text and clearing the terminal.

### Parameters

1.  colour `number` The new background colour.

### See also

*   **`colors`** For a list of colour constants.

### Changes

*   **New in version 1.45**
*   **Changed in version 1.80pr1:** Standard computers can now use all 16 colors, being changed to grayscale on screen.

[](#v:isColour)isColour()
Source

Determine if this terminal supports colour.

Terminals which do not support colour will still allow writing coloured text/backgrounds, but it will be displayed in greyscale.

### Returns

1.  `boolean` Whether this terminal supports colour.

### Changes

*   **New in version 1.45**

[](#v:isColor)isColor()
Source

Determine if this terminal supports colour.

Terminals which do not support colour will still allow writing coloured text/backgrounds, but it will be displayed in greyscale.

### Returns

1.  `boolean` Whether this terminal supports colour.

### Changes

*   **New in version 1.45**

[](#v:blit)blit(text, textColour, backgroundColour)
Source

Writes `text` to the terminal with the specific foreground and background colours.

As with `write`, the text will be written at the current cursor location, with the cursor moving to the end of the text.

`textColour` and `backgroundColour` must both be strings the same length as `text`. All characters represent a single hexadecimal digit, which is converted to one of CC's colours. For instance, `"a"` corresponds to purple.

### Parameters

1.  text `string` The text to write.
2.  textColour `string` The corresponding text colours.
3.  backgroundColour `string` The corresponding background colours.

### Throws

*   If the three inputs are not the same length.
    

### Usage

*   Prints "Hello, world!" in rainbow text.
    
    ```
term.blit("Hello, world!","01234456789ab","0000000000000")
```

    

### See also

*   **`colors`** For a list of colour constants, and their hexadecimal values.

### Changes

*   **New in version 1.74**
*   **Changed in version 1.80pr1:** Standard computers can now use all 16 colors, being changed to grayscale on screen.

[](#v:setPaletteColour)setPaletteColour(...)
Source

Set the palette for a specific colour.

ComputerCraft's palette system allows you to change how a specific colour should be displayed. For instance, you can make `colors.red` _more red_ by setting its palette to #FF0000. This does now allow you to draw more colours - you are still limited to 16 on the screen at one time - but you can change _which_ colours are used.

### Parameters

1.  index `number` The colour whose palette should be changed.
2.  colour `number` A 24-bit integer representing the RGB value of the colour. For instance the integer `0xFF0000` corresponds to the colour #FF0000.

#### Or

1.  index `number` The colour whose palette should be changed.
2.  r `number` The intensity of the red channel, between 0 and 1.
3.  g `number` The intensity of the green channel, between 0 and 1.
4.  b `number` The intensity of the blue channel, between 0 and 1.

### Usage

*   Change the red colour from the default #CC4C4C to #FF0000.
    
*   As above, but specifying each colour channel separately.
    

### See also

*   **`colors.unpackRGB`** To convert from the 24-bit format to three separate channels.
*   **`colors.packRGB`** To convert from three separate channels to the 24-bit format.

### Changes

*   **New in version 1.80pr1**

[](#v:setPaletteColor)setPaletteColor(...)
Source

Set the palette for a specific colour.

ComputerCraft's palette system allows you to change how a specific colour should be displayed. For instance, you can make `colors.red` _more red_ by setting its palette to #FF0000. This does now allow you to draw more colours - you are still limited to 16 on the screen at one time - but you can change _which_ colours are used.

### Parameters

1.  index `number` The colour whose palette should be changed.
2.  colour `number` A 24-bit integer representing the RGB value of the colour. For instance the integer `0xFF0000` corresponds to the colour #FF0000.

#### Or

1.  index `number` The colour whose palette should be changed.
2.  r `number` The intensity of the red channel, between 0 and 1.
3.  g `number` The intensity of the green channel, between 0 and 1.
4.  b `number` The intensity of the blue channel, between 0 and 1.

### Usage

*   Change the red colour from the default #CC4C4C to #FF0000.
    
*   As above, but specifying each colour channel separately.
    

### See also

*   **`colors.unpackRGB`** To convert from the 24-bit format to three separate channels.
*   **`colors.packRGB`** To convert from three separate channels to the 24-bit format.

### Changes

*   **New in version 1.80pr1**

[](#v:getPaletteColour)getPaletteColour(colour)
Source

Get the current palette for a specific colour.

### Parameters

1.  colour `number` The colour whose palette should be fetched.

### Returns

1.  `number` The red channel, will be between 0 and 1.
2.  `number` The green channel, will be between 0 and 1.
3.  `number` The blue channel, will be between 0 and 1.

### Changes

*   **New in version 1.80pr1**

[](#v:getPaletteColor)getPaletteColor(colour)
Source

Get the current palette for a specific colour.

### Parameters

1.  colour `number` The colour whose palette should be fetched.

### Returns

1.  `number` The red channel, will be between 0 and 1.
2.  `number` The green channel, will be between 0 and 1.
3.  `number` The blue channel, will be between 0 and 1.

### Changes

*   **New in version 1.80pr1**

[](#v:redirect)redirect(target)
Source

Redirects terminal output to a monitor, a `window`, or any other custom terminal object. Once the redirect is performed, any calls to a "term" function - or to a function that makes use of a term function, as `print` - will instead operate with the new terminal object.

A "terminal object" is simply a table that contains functions with the same names - and general features - as those found in the term table. For example, a wrapped monitor is suitable.

The redirect can be undone by pointing back to the previous terminal object (which this function returns whenever you switch).

### Parameters

1.  target `Redirect` The terminal redirect the `term` API will draw to.

### Returns

1.  `Redirect` The previous redirect object, as returned by `term.current`.

### Usage

*   Redirect to a monitor on the right of the computer.
    

### Changes

*   **New in version 1.31**

[](#v:current)current()
Source

Returns the current terminal object of the computer.

### Returns

1.  `Redirect` The current terminal redirect

### Usage

*   Create a new `window` which draws to the current redirect target.
    

### Changes

*   **New in version 1.6**

[](#v:native)native()
Source

Get the native terminal object of the current computer.

It is recommended you do not use this function unless you absolutely have to. In a multitasked environment, `term.native` will _not_ be the current terminal object, and so drawing may interfere with other programs.

### Returns

1.  `Redirect` The native terminal redirect.

### Changes

*   **New in version 1.6**

### Types

### [](#ty:Redirect)Redirect

A base class for all objects which interact with a terminal. Namely the `term` and monitors.

[](#ty:Redirect:write)Redirect.write(text)
Source

Write `text` at the current cursor position, moving the cursor to the end of the text.

Unlike functions like `write` and `print`, this does not wrap the text - it simply copies the text to the current terminal line.

### Parameters

1.  text `string` The text to write.

[](#ty:Redirect:scroll)Redirect.scroll(y)
Source

Move all positions up (or down) by `y` pixels.

Every pixel in the terminal will be replaced by the line `y` pixels below it. If `y` is negative, it will copy pixels from above instead.

### Parameters

1.  y `number` The number of lines to move up by. This may be a negative number.

[](#ty:Redirect:getCursorPos)Redirect.getCursorPos()
Source

Get the position of the cursor.

### Returns

1.  `number` The x position of the cursor.
2.  `number` The y position of the cursor.

[](#ty:Redirect:setCursorPos)Redirect.setCursorPos(x, y)
Source

Set the position of the cursor. terminal writes will begin from this position.

### Parameters

1.  x `number` The new x position of the cursor.
2.  y `number` The new y position of the cursor.

[](#ty:Redirect:getCursorBlink)Redirect.getCursorBlink()
Source

Checks if the cursor is currently blinking.

### Returns

1.  `boolean` If the cursor is blinking.

### Changes

*   **New in version 1.80pr1.9**

[](#ty:Redirect:setCursorBlink)Redirect.setCursorBlink(blink)
Source

Sets whether the cursor should be visible (and blinking) at the current cursor position.

### Parameters

1.  blink `boolean` Whether the cursor should blink.

[](#ty:Redirect:getSize)Redirect.getSize()
Source

Get the size of the terminal.

### Returns

1.  `number` The terminal's width.
2.  `number` The terminal's height.

[](#ty:Redirect:clear)Redirect.clear()
Source

Clears the terminal, filling it with the current background colour.

[](#ty:Redirect:clearLine)Redirect.clearLine()
Source

Clears the line the cursor is currently on, filling it with the current background colour.

[](#ty:Redirect:getTextColour)Redirect.getTextColour()
Source

Return the colour that new text will be written as.

### Returns

1.  `number` The current text colour.

### See also

*   **`colors`** For a list of colour constants, returned by this function.

### Changes

*   **New in version 1.74**

[](#ty:Redirect:getTextColor)Redirect.getTextColor()
Source

Return the colour that new text will be written as.

### Returns

1.  `number` The current text colour.

### See also

*   **`colors`** For a list of colour constants, returned by this function.

### Changes

*   **New in version 1.74**

[](#ty:Redirect:setTextColour)Redirect.setTextColour(colour)
Source

Set the colour that new text will be written as.

### Parameters

1.  colour `number` The new text colour.

### See also

*   **`colors`** For a list of colour constants.

### Changes

*   **New in version 1.45**
*   **Changed in version 1.80pr1:** Standard computers can now use all 16 colors, being changed to grayscale on screen.

[](#ty:Redirect:setTextColor)Redirect.setTextColor(colour)
Source

Set the colour that new text will be written as.

### Parameters

1.  colour `number` The new text colour.

### See also

*   **`colors`** For a list of colour constants.

### Changes

*   **New in version 1.45**
*   **Changed in version 1.80pr1:** Standard computers can now use all 16 colors, being changed to grayscale on screen.

[](#ty:Redirect:getBackgroundColour)Redirect.getBackgroundColour()
Source

Return the current background colour. This is used when writing text and clearing the terminal.

### Returns

1.  `number` The current background colour.

### See also

*   **`colors`** For a list of colour constants, returned by this function.

### Changes

*   **New in version 1.74**

[](#ty:Redirect:getBackgroundColor)Redirect.getBackgroundColor()
Source

Return the current background colour. This is used when writing text and clearing the terminal.

### Returns

1.  `number` The current background colour.

### See also

*   **`colors`** For a list of colour constants, returned by this function.

### Changes

*   **New in version 1.74**

[](#ty:Redirect:setBackgroundColour)Redirect.setBackgroundColour(colour)
Source

Set the current background colour. This is used when writing text and clearing the terminal.

### Parameters

1.  colour `number` The new background colour.

### See also

*   **`colors`** For a list of colour constants.

### Changes

*   **New in version 1.45**
*   **Changed in version 1.80pr1:** Standard computers can now use all 16 colors, being changed to grayscale on screen.

[](#ty:Redirect:setBackgroundColor)Redirect.setBackgroundColor(colour)
Source

Set the current background colour. This is used when writing text and clearing the terminal.

### Parameters

1.  colour `number` The new background colour.

### See also

*   **`colors`** For a list of colour constants.

### Changes

*   **New in version 1.45**
*   **Changed in version 1.80pr1:** Standard computers can now use all 16 colors, being changed to grayscale on screen.

[](#ty:Redirect:isColour)Redirect.isColour()
Source

Determine if this terminal supports colour.

Terminals which do not support colour will still allow writing coloured text/backgrounds, but it will be displayed in greyscale.

### Returns

1.  `boolean` Whether this terminal supports colour.

### Changes

*   **New in version 1.45**

[](#ty:Redirect:isColor)Redirect.isColor()
Source

Determine if this terminal supports colour.

Terminals which do not support colour will still allow writing coloured text/backgrounds, but it will be displayed in greyscale.

### Returns

1.  `boolean` Whether this terminal supports colour.

### Changes

*   **New in version 1.45**

[](#ty:Redirect:blit)Redirect.blit(text, textColour, backgroundColour)
Source

Writes `text` to the terminal with the specific foreground and background colours.

As with `write`, the text will be written at the current cursor location, with the cursor moving to the end of the text.

`textColour` and `backgroundColour` must both be strings the same length as `text`. All characters represent a single hexadecimal digit, which is converted to one of CC's colours. For instance, `"a"` corresponds to purple.

### Parameters

1.  text `string` The text to write.
2.  textColour `string` The corresponding text colours.
3.  backgroundColour `string` The corresponding background colours.

### Throws

*   If the three inputs are not the same length.
    

### Usage

*   Prints "Hello, world!" in rainbow text.
    
    ```
term.blit("Hello, world!","01234456789ab","0000000000000")
```

    

### See also

*   **`colors`** For a list of colour constants, and their hexadecimal values.

### Changes

*   **New in version 1.74**
*   **Changed in version 1.80pr1:** Standard computers can now use all 16 colors, being changed to grayscale on screen.

[](#ty:Redirect:setPaletteColour)Redirect.setPaletteColour(...)
Source

Set the palette for a specific colour.

ComputerCraft's palette system allows you to change how a specific colour should be displayed. For instance, you can make `colors.red` _more red_ by setting its palette to #FF0000. This does now allow you to draw more colours - you are still limited to 16 on the screen at one time - but you can change _which_ colours are used.

### Parameters

1.  index `number` The colour whose palette should be changed.
2.  colour `number` A 24-bit integer representing the RGB value of the colour. For instance the integer `0xFF0000` corresponds to the colour #FF0000.

#### Or

1.  index `number` The colour whose palette should be changed.
2.  r `number` The intensity of the red channel, between 0 and 1.
3.  g `number` The intensity of the green channel, between 0 and 1.
4.  b `number` The intensity of the blue channel, between 0 and 1.

### Usage

*   Change the red colour from the default #CC4C4C to #FF0000.
    
*   As above, but specifying each colour channel separately.
    

### See also

*   **`colors.unpackRGB`** To convert from the 24-bit format to three separate channels.
*   **`colors.packRGB`** To convert from three separate channels to the 24-bit format.

### Changes

*   **New in version 1.80pr1**

[](#ty:Redirect:setPaletteColor)Redirect.setPaletteColor(...)
Source

Set the palette for a specific colour.

ComputerCraft's palette system allows you to change how a specific colour should be displayed. For instance, you can make `colors.red` _more red_ by setting its palette to #FF0000. This does now allow you to draw more colours - you are still limited to 16 on the screen at one time - but you can change _which_ colours are used.

### Parameters

1.  index `number` The colour whose palette should be changed.
2.  colour `number` A 24-bit integer representing the RGB value of the colour. For instance the integer `0xFF0000` corresponds to the colour #FF0000.

#### Or

1.  index `number` The colour whose palette should be changed.
2.  r `number` The intensity of the red channel, between 0 and 1.
3.  g `number` The intensity of the green channel, between 0 and 1.
4.  b `number` The intensity of the blue channel, between 0 and 1.

### Usage

*   Change the red colour from the default #CC4C4C to #FF0000.
    
*   As above, but specifying each colour channel separately.
    

### See also

*   **`colors.unpackRGB`** To convert from the 24-bit format to three separate channels.
*   **`colors.packRGB`** To convert from three separate channels to the 24-bit format.

### Changes

*   **New in version 1.80pr1**

[](#ty:Redirect:getPaletteColour)Redirect.getPaletteColour(colour)
Source

Get the current palette for a specific colour.

### Parameters

1.  colour `number` The colour whose palette should be fetched.

### Returns

1.  `number` The red channel, will be between 0 and 1.
2.  `number` The green channel, will be between 0 and 1.
3.  `number` The blue channel, will be between 0 and 1.

### Changes

*   **New in version 1.80pr1**

[](#ty:Redirect:getPaletteColor)Redirect.getPaletteColor(colour)
Source

Get the current palette for a specific colour.

### Parameters

1.  colour `number` The colour whose palette should be fetched.

### Returns

1.  `number` The red channel, will be between 0 and 1.
2.  `number` The green channel, will be between 0 and 1.
3.  `number` The blue channel, will be between 0 and 1.

### Changes

*   **New in version 1.80pr1**