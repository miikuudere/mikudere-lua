# Criar objetos

```lua
local x = Instance.new(classe, pai)
```

O `pai` pode ficar de fora. O melhor é colocar as propriedades primeiro e o `Parent` por último, para o objeto já aparecer pronto.

Só **você** vê o que é criado. E nada disso some sozinho: veja [Desfazer ao parar](../inicio/ciclo-de-vida.md).

## Uma peça

```lua
local cabeca = game:GetService("Players").LocalPlayer.Character:FindFirstChild("Head")

local parte = Instance.new("Part")
parte.Size = Vector3.new(2, 2, 2)
parte.Position = cabeca.Position + Vector3.new(0, 6, 0)
parte.Color = Color3.fromRGB(120, 230, 220)
parte.Material = 288 -- Neon
parte.Anchored = true
parte.CanCollide = false
parte.Parent = workspace
```

## Prender numa parte do corpo

Sem `CFrame`, o jeito de prender é com dois `Attachment` e um `RigidConstraint`:

```lua
local function prender(parte, corpo, posicao, giro)
    parte.CanCollide = false
    parte.Massless = true
    local nele = Instance.new("Attachment", parte)
    local preso = Instance.new("Attachment", corpo)
    preso.Position = posicao
    preso.Orientation = giro -- em graus
    local liga = Instance.new("RigidConstraint", parte)
    liga.Attachment0 = preso
    liga.Attachment1 = nele
    return preso -- fica no corpo: apague junto com a peça
end
```

A peça não pode estar com `Anchored`.

## Uma malha

A malha de um `MeshPart` não pode ser escolhida num objeto novo. Use uma `Part` com `SpecialMesh` dentro:

```lua
local malha = Instance.new("SpecialMesh", parte)
malha.MeshType = 5 -- arquivo
malha.MeshId = "rbxassetid://1125478"
malha.TextureId = "rbxassetid://1125479"
malha.Scale = Vector3.new(1, 1, 1)
```

## Partículas

```lua
local fogo = Instance.new("ParticleEmitter")
fogo.Color = ColorSequence.new(Color3.new(1, 0.8, 0.2), Color3.new(1, 0.1, 0))
fogo.Size = NumberSequence.new(1, 0)
fogo.Lifetime = NumberRange.new(0.5, 1)
fogo.Rate = 40
fogo.Parent = parte
```

## Classes que valem a pena

`Part` `Attachment` `SpecialMesh` `Decal` `PointLight` `SpotLight` `Fire` `Smoke` `Sparkles` `ParticleEmitter` `Trail` `Beam` `Highlight` `Sound` `RigidConstraint` `Accessory`

Algumas classes não podem ser criadas, e aí o erro diz `is not creatable`.
