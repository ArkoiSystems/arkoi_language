# Control flow

Arkoi uses simple structured control flow that is easy to read and easy for the compiler to lower.

## If and else

Conditionals use `if`, optional `else if` branches, and a final `else` branch.

```arkoi
if foo1 > 5.0:
    foo1 = 0.0
else if foo1 >= 10.0:
    foo1 = 20.0
else:
    foo1 = 21.0
```

A condition of another type is converted to `@bool`, where every number except for zero is `true`.

Short single-line branches are also supported.

```arkoi
if foo2 < bar: return bar * foo2
```

## While loops

The language supports `while` loops for repeated execution.

```arkoi
while n != 0:
    result = result * n
    n = n - 1
```

## Return

`return` exits the current function immediately.

```arkoi
return result
```

Every path through a function must reach a `return`, otherwise it's an error:

```arkoi
fun sign(n @s32) @s32:
    if n > 0:
        return 1
    else if n < 0:
        return -1
    # Error: nothing is returned if n is 0
```

The code after `while true` is never reached, so no `return` is needed there:

```arkoi
fun next_power(n @u32) @u32:
    mut power @u32 = 1
    while true:
        if power >= n: return power
        power = power * 2
```
