# Vector3

Três números: uma posição, um tamanho ou uma direção no mapa.

```lua
local v = Vector3.new(x, y, z) -- o que faltar é 0
Vector3.zero                   -- 0, 0, 0
Vector3.one                    -- 1, 1, 1
```

| Campo | |
| --- | --- |
| `X` `Y` `Z` | Os números. Também `x`, `y`, `z` |
| `Magnitude` | O comprimento |
| `Unit` | A mesma direção com comprimento 1 |

Contas: `a + b`, `a - b`, `-a`, `a * 2`, `2 * a`, `a / 2`, `a * b`, `a / b`, `a == b`. Com dois vetores, `*` e `/` fazem cada número separado.

Os campos não mudam: em vez de `v.Y = 5`, crie outro com `Vector3.new(v.X, 5, v.Z)`.

```lua
-- distância entre dois pontos, em studs
local distancia = (a.Position - b.Position).Magnitude
```

`Dot`, `Cross` e `Lerp` não existem:

```lua
local function dot(a, b) return a.X * b.X + a.Y * b.Y + a.Z * b.Z end
local function lerp(a, b, t) return a + (b - a) * t end
```
