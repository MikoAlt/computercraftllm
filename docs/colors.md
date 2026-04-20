# colors
Constants and functions for colour values, suitable for working with `term` and `redstone`.

This is useful in conjunction with Bundled Cables from mods like Project Red, and colors on Advanced Computers and Advanced Monitors.

For the non-American English version just replace `colors` with `colours`. This alternative API is exactly the same, except the colours use British English (e.g. `colors.gray` is spelt `colours.grey`).

On basic terminals (such as the Computer and Monitor), all the colors are converted to grayscale. This means you can still use all 16 colors on the screen, but they will appear as the nearest tint of gray. You can check if a terminal supports color by using the function `term.isColor`.

Grayscale colors are calculated by taking the average of the three components, i.e. `(red + green + blue) / 3`.


|Default Colors  |     |                     |       |   |       |             |   |
|----------------|-----|---------------------|-------|---|-------|-------------|---|
|Color           |Value|Default Palette Color|       |   |       |             |   |
|Dec             |Hex  |Paint/Blit           |Preview|Hex|RGB    |Grayscale    |   |
|colors.white    |1    |0x1                  |0      |   |#F0F0F0|240, 240, 240|   |
|colors.orange   |2    |0x2                  |1      |   |#F2B233|242, 178, 51 |   |
|colors.magenta  |4    |0x4                  |2      |   |#E57FD8|229, 127, 216|   |
|colors.lightBlue|8    |0x8                  |3      |   |#99B2F2|153, 178, 242|   |
|colors.yellow   |16   |0x10                 |4      |   |#DEDE6C|222, 222, 108|   |
|colors.lime     |32   |0x20                 |5      |   |#7FCC19|127, 204, 25 |   |
|colors.pink     |64   |0x40                 |6      |   |#F2B2CC|242, 178, 204|   |
|colors.gray     |128  |0x80                 |7      |   |#4C4C4C|76, 76, 76   |   |
|colors.lightGray|256  |0x100                |8      |   |#999999|153, 153, 153|   |
|colors.cyan     |512  |0x200                |9      |   |#4C99B2|76, 153, 178 |   |
|colors.purple   |1024 |0x400                |a      |   |#B266E5|178, 102, 229|   |
|colors.blue     |2048 |0x800                |b      |   |#3366CC|51, 102, 204 |   |
|colors.brown    |4096 |0x1000               |c      |   |#7F664C|127, 102, 76 |   |
|colors.green    |8192 |0x2000               |d      |   |#57A64E|87, 166, 78  |   |
|colors.red      |16384|0x4000               |e      |   |#CC4C4C|204, 76, 76  |   |
|colors.black    |32768|0x8000               |f      |   |#111111|17, 17, 17   |   |


### See also

*   **`colours`**



* white = 0x1: orange = 0x2
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Orange: Written as 1 in paint files and term.blit, has a default terminal colour of #F2B233.
* white = 0x1: magenta = 0x4
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Magenta: Written as 2 in paint files and term.blit, has a default terminal colour of #E57FD8.
* white = 0x1: lightBlue = 0x8
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Light blue: Written as 3 in paint files and term.blit, has a default terminal colour of #99B2F2.
* white = 0x1: yellow = 0x10
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Yellow: Written as 4 in paint files and term.blit, has a default terminal colour of #DEDE6C.
* white = 0x1: lime = 0x20
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Lime: Written as 5 in paint files and term.blit, has a default terminal colour of #7FCC19.
* white = 0x1: pink = 0x40
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Pink: Written as 6 in paint files and term.blit, has a default terminal colour of #F2B2CC.
* white = 0x1: gray = 0x80
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Gray: Written as 7 in paint files and term.blit, has a default terminal colour of #4C4C4C.
* white = 0x1: lightGray = 0x100
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Light gray: Written as 8 in paint files and term.blit, has a default terminal colour of #999999.
* white = 0x1: cyan = 0x200
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Cyan: Written as 9 in paint files and term.blit, has a default terminal colour of #4C99B2.
* white = 0x1: purple = 0x400
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Purple: Written as a in paint files and term.blit, has a default terminal colour of #B266E5.
* white = 0x1: blue = 0x800
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Blue: Written as b in paint files and term.blit, has a default terminal colour of #3366CC.
* white = 0x1: brown = 0x1000
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Brown: Written as c in paint files and term.blit, has a default terminal colour of #7F664C.
* white = 0x1: green = 0x2000
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Green: Written as d in paint files and term.blit, has a default terminal colour of #57A64E.
* white = 0x1: red = 0x4000
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Red: Written as e in paint files and term.blit, has a default terminal colour of #CC4C4C.
* white = 0x1: black = 0x8000
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Black: Written as f in paint files and term.blit, has a default terminal colour of #111111.
* white = 0x1: combine(...)
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Combines a set of colors (or sets of colors) into a larger set.
* white = 0x1: subtract(colors, ...)
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Removes one or more colors (or sets of colors) from an initial set.
* white = 0x1: test(colors, color)
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Tests whether color is contained within colors.
* white = 0x1: packRGB(r, g, b)
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Combine a three-colour RGB value into one hexadecimal representation.
* white = 0x1: unpackRGB(rgb)
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Separate a hexadecimal RGB colour into its three constituent channels.
* white = 0x1: rgb8(...)
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Either calls colors.packRGB or colors.unpackRGB, depending on how many arguments it receives.
* white = 0x1: toBlit(color)
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Converts the given color to a paint/blit hex character (0-9a-f).
* white = 0x1: fromBlit(hex)
  * White: Written as 0 in paint files and term.blit, has a default terminal colour of #F0F0F0.: Converts the given paint/blit hex character (0-9a-f) to a color.


[](#v:white)white = 0x1Source

White: Written as `0` in paint files and `term.blit`, has a default terminal colour of #F0F0F0.

[](#v:orange)orange = 0x2Source

Orange: Written as `1` in paint files and `term.blit`, has a default terminal colour of #F2B233.

[](#v:magenta)magenta = 0x4Source

Magenta: Written as `2` in paint files and `term.blit`, has a default terminal colour of #E57FD8.

[](#v:lightBlue)lightBlue = 0x8Source

Light blue: Written as `3` in paint files and `term.blit`, has a default terminal colour of #99B2F2.

[](#v:yellow)yellow = 0x10Source

Yellow: Written as `4` in paint files and `term.blit`, has a default terminal colour of #DEDE6C.

[](#v:lime)lime = 0x20Source

Lime: Written as `5` in paint files and `term.blit`, has a default terminal colour of #7FCC19.

[](#v:pink)pink = 0x40Source

Pink: Written as `6` in paint files and `term.blit`, has a default terminal colour of #F2B2CC.

[](#v:gray)gray = 0x80Source

Gray: Written as `7` in paint files and `term.blit`, has a default terminal colour of #4C4C4C.

[](#v:lightGray)lightGray = 0x100Source

Light gray: Written as `8` in paint files and `term.blit`, has a default terminal colour of #999999.

[](#v:cyan)cyan = 0x200Source

Cyan: Written as `9` in paint files and `term.blit`, has a default terminal colour of #4C99B2.

[](#v:purple)purple = 0x400Source

Purple: Written as `a` in paint files and `term.blit`, has a default terminal colour of #B266E5.

[](#v:blue)blue = 0x800Source

Blue: Written as `b` in paint files and `term.blit`, has a default terminal colour of #3366CC.

[](#v:brown)brown = 0x1000Source

Brown: Written as `c` in paint files and `term.blit`, has a default terminal colour of #7F664C.

[](#v:green)green = 0x2000Source

Green: Written as `d` in paint files and `term.blit`, has a default terminal colour of #57A64E.

[](#v:red)red = 0x4000Source

Red: Written as `e` in paint files and `term.blit`, has a default terminal colour of #CC4C4C.

[](#v:black)black = 0x8000Source

Black: Written as `f` in paint files and `term.blit`, has a default terminal colour of #111111.

[](#v:combine)combine(...)
Source

Combines a set of colors (or sets of colors) into a larger set. Useful for Bundled Cables.

### Parameters

1.  ... `number` The colors to combine.

### Returns

1.  `number` The union of the color sets given in `...`

### Usage

### Changes

*   **New in version 1.2**

[](#v:subtract)subtract(colors, ...)
Source

Removes one or more colors (or sets of colors) from an initial set. Useful for Bundled Cables.

Each parameter beyond the first may be a single color or may be a set of colors (in the latter case, all colors in the set are removed from the original set).

### Parameters

1.  colors `number` The color from which to subtract.
2.  ... `number` The colors to subtract.

### Returns

1.  `number` The resulting color.

### Usage

### Changes

*   **New in version 1.2**

[](#v:test)test(colors, color)
Source

Tests whether `color` is contained within `colors`. Useful for Bundled Cables.

### Parameters

1.  colors `number` A color, or color set
2.  color `number` A color or set of colors that `colors` should contain.

### Returns

1.  `boolean` If `colors` contains all colors within `color`.

### Usage

### Changes

*   **New in version 1.2**

[](#v:packRGB)packRGB(r, g, b)
Source

Combine a three-colour RGB value into one hexadecimal representation.

### Parameters

1.  r `number` The red channel, should be between 0 and 1.
2.  g `number` The green channel, should be between 0 and 1.
3.  b `number` The blue channel, should be between 0 and 1.

### Returns

1.  `number` The combined hexadecimal colour.

### Usage

### Changes

*   **New in version 1.81.0**

[](#v:unpackRGB)unpackRGB(rgb)
Source

Separate a hexadecimal RGB colour into its three constituent channels.

### Parameters

1.  rgb `number` The combined hexadecimal colour.

### Returns

1.  `number` The red channel, will be between 0 and 1.
2.  `number` The green channel, will be between 0 and 1.
3.  `number` The blue channel, will be between 0 and 1.

### Usage

### See also

*   **`colors.packRGB`**

### Changes

*   **New in version 1.81.0**

[](#v:rgb8)rgb8(...)
Source

Either calls `colors.packRGB` or `colors.unpackRGB`, depending on how many arguments it receives.

### Parameters

1.  r `number` The red channel, as an argument to `colors.packRGB`.
2.  g `number` The green channel, as an argument to `colors.packRGB`.
3.  b `number` The blue channel, as an argument to `colors.packRGB`.

#### Or

1.  rgb `number` The combined hexadecimal color, as an argument to `colors.unpackRGB`.

### Returns

1.  `number` The combined hexadecimal colour, as returned by `colors.packRGB`.

#### Or

1.  `number` The red channel, as returned by `colors.unpackRGB`
2.  `number` The green channel, as returned by `colors.unpackRGB`
3.  `number` The blue channel, as returned by `colors.unpackRGB`

### Usage

### Changes

*   **New in version 1.80pr1**
*   **Changed in version 1.81.0:** Deprecated in favor of colors.(un)packRGB.

[](#v:toBlit)toBlit(color)
Source

Converts the given color to a paint/blit hex character (0-9a-f).

This is equivalent to converting `floor(log_2(color))` to hexadecimal. Values outside the range of a valid colour will error.

### Parameters

1.  color `number` The color to convert.

### Returns

1.  `string` The blit hex code of the color.

### Usage

### See also

*   **`colors.fromBlit`**

### Changes

*   **New in version 1.94.0**

[](#v:fromBlit)fromBlit(hex)
Source

Converts the given paint/blit hex character (0-9a-f) to a color.

This is equivalent to converting the hex character to a number and then 2 ^ decimal

### Parameters

1.  hex `string` The paint/blit hex character to convert

### Returns

1.  `number` The color

### Usage

### See also

*   **`colors.toBlit`**

### Changes

*   **New in version 1.105.0**