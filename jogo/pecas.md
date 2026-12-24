# Peças

Vale para `Part`, `MeshPart`, `WedgePart`, `CornerWedgePart`, `TrussPart`, `SpawnLocation`, `Seat`, `VehicleSeat` e as uniões.

| Propriedade | Tipo | Trocar |
| --- | --- | --- |
| `Position` | Vector3 | sim |
| `Size` | Vector3 | sim |
| `AssemblyLinearVelocity` | Vector3 | sim |
| `RightVector` `UpVector` `LookVector` | Vector3 | não |
| `Transparency` | número | sim |
| `Color` | Color3 | sim |
| `Material` | número | sim |
| `Anchored` `CanCollide` `CanTouch` `CanQuery` | boolean | sim |

`MeshPart` tem também `MeshSize`, o tamanho original da malha. Ele é medido na hora, então a primeira leitura pode demorar um pouco.

## Direções

Não há `CFrame`, mas os três vetores dizem para onde a peça está virada:

```lua
local frente = parte.Position + parte.LookVector * 5  -- 5 studs na frente
local direita = parte.Position + parte.RightVector * 2
```

## Transparency que não aparece

Nas peças que já estavam no jogo, às vezes a troca de `Transparency` não aparece na hora. `LocalTransparencyModifier` faz o jogo desenhar a peça de novo:

```lua
parte.Transparency = 0.5
parte.LocalTransparencyModifier = 1
parte.LocalTransparencyModifier = 0
```

## cham

```lua
local pintou = cham(objeto)
```

Pinta as peças de dentro de um objeto de um azul claro que aparece através das paredes. Pega no máximo 8 peças por vez e pula as que já foram pintadas. Devolve `1` se pintou alguma e `0` quando não falta nenhuma.

```lua
while cham(boneco) == 1 do wait() end
```

Para tirar, apague o `BoxHandleAdornment` de cada peça.
