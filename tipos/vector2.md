# Vector2

Dois números: um ponto ou um tamanho na tela.

```lua
local v = Vector2.new(x, y) -- o que faltar é 0
Vector2.zero                -- 0, 0
```

| Campo | |
| --- | --- |
| `X` `Y` | Os números. Também `x`, `y` |
| `Magnitude` | O comprimento |
| `Unit` | A mesma direção com comprimento 1 |

As contas são as mesmas do [`Vector3`](vector3.md).

```lua
-- quanto um ponto está longe do cursor
local longe = (ponto - getmouse()).Magnitude
```
