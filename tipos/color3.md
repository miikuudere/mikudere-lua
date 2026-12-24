# Color3

```lua
Color3.new(r, g, b)     -- cada um de 0 a 1
Color3.fromRGB(r, g, b) -- cada um de 0 a 255
Color3.fromHSV(h, s, v) -- cada um de 0 a 1
```

Os campos são `R`, `G` e `B`, sempre de 0 a 1. Eles não mudam: crie outra cor.

```lua
-- cor que passa pelo arco-íris
texto.Color = Color3.fromHSV(tick() * 0.2 % 1, 0.8, 1)

-- do vermelho ao verde, conforme a vida
local vida = humanoid.Health / humanoid.MaxHealth
barra.Color = Color3.new(1 - vida, vida, 0)
```
