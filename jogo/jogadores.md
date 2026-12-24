# Jogadores e personagens

```lua
local Players = game:GetService("Players")
local eu = Players.LocalPlayer
```

## Player

| Propriedade | |
| --- | --- |
| `Name` | O nome de usuário |
| `DisplayName` | O nome que aparece |
| `UserId` | O número da conta |
| `Team` | O time, ou `nil` |
| `Character` | O personagem, ou `nil` se ainda não nasceu |

## Todos os jogadores

```lua
for _, jogador in ipairs(Players:GetChildren()) do
    if jogador.ClassName == "Player" and jogador ~= Players.LocalPlayer then
        print(jogador.Name)
    end
end
```

Do mesmo time:

```lua
local meuTime = eu.Team
local amigo = meuTime ~= nil and jogador.Team == meuTime
```

## O personagem

Tem dois formatos:

| | R6 | R15 |
| --- | --- | --- |
| Cabeça | `Head` | `Head` |
| Tronco | `Torso` | `UpperTorso` e `LowerTorso` |
| Centro | `HumanoidRootPart` | `HumanoidRootPart` |
| Braço direito | `Right Arm` | `RightUpperArm`, `RightLowerArm`, `RightHand` |
| Perna direita | `Right Leg` | `RightUpperLeg`, `RightLowerLeg`, `RightFoot` |

`Head` e `HumanoidRootPart` existem nos dois, por isso são as mais usadas.

```lua
local boneco = jogador.Character
local tronco = boneco and (boneco:FindFirstChild("UpperTorso") or boneco:FindFirstChild("Torso"))
```

## Humanoid

```lua
local humanoid = boneco:FindFirstChildOfClass("Humanoid")
```

| Propriedade | |
| --- | --- |
| `Health` `MaxHealth` | A vida |
| `WalkSpeed` | A velocidade |
| `JumpPower` `JumpHeight` | O pulo. Qual vale depende de `UseJumpPower` |
| `MoveDirection` | Para onde está andando |

```lua
local vivo = humanoid ~= nil and humanoid.Health > 0
```

## O jogador mais perto do cursor

```lua
local function maisPerto(raio)
    local melhor, menor = nil, raio
    for _, jogador in ipairs(Players:GetChildren()) do
        local boneco = jogador.ClassName == "Player" and jogador ~= Players.LocalPlayer and jogador.Character
        local cabeca = boneco and boneco:FindFirstChild("Head")
        if cabeca then
            local ponto, naTela = worldtoscreen(cabeca.Position)
            local longe = (ponto - getmouse()).Magnitude
            if naTela and longe < menor then
                melhor, menor = jogador, longe
            end
        end
    end
    return melhor
end
```
