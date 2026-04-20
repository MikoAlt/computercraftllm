# vector

3D vector math for positions and directions.

## Creating Vectors
```
vector.new(x, y, z)      -- Create vector
```

## Methods
```
v:add(other)             -- Add vectors: v + other
v:sub(other)             -- Subtract: v - other
v:mul(n)                 -- Scale: v * n
v:div(n)                 -- Scale: v / n
v:unm()                  -- Negate: -v

v:dot(other)             -- Dot product
v:cross(other)           -- Cross product

v:length()               -- Magnitude
v:normalize()            -- Unit vector (length = 1)
v:round([tolerance])     -- Round to nearest integer
v:tostring()             -- "(x, y, z)"

v.x, v.y, v.z            -- Access components
```

## Operators
Vectors support +, -, * (by number), unary minus, == comparison, and tostring.

## Example
```lua
local pos = vector.new(10, 64, -30)
local dir = vector.new(0, 0, 1)
local newPos = pos:add(dir:mul(5))  -- Move 5 blocks in direction
print(newPos)  -- (10, 64, -25)
```
