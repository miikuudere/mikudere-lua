# Raycast

Lança uma linha no mapa e diz no que ela bateu primeiro.

```lua
local batida = workspace:Raycast(origem, direcao, parametros)
```

- `origem`: Vector3
- `direcao`: Vector3. **O comprimento é o alcance**: para ir 100 studs, use `vetor.Unit * 100`
- `parametros`: pode faltar

Devolve `nil` se não bateu em nada, ou uma tabela:

| Campo | |
| --- | --- |
| `Instance` | A peça |
| `Position` | O ponto da batida |
| `Normal` | Para onde a superfície está virada |
| `Distance` | A distância, em studs |
| `Material` | O número do material |

## Parâmetros

```lua
local p = RaycastParams.new()
p.FilterType = Enum.RaycastFilterType.Exclude
p.FilterDescendantsInstances = { eu.Character }
```

| Campo | No começo | |
| --- | --- | --- |
| `FilterType` | `Exclude` | `Exclude` ignora a lista, `Include` só vê a lista |
| `FilterDescendantsInstances` | `{}` | Vale também para o que está dentro de cada objeto |
| `IgnoreWater` | `false` | |
| `RespectCanCollide` | `false` | Com `true`, ignora o que não tem colisão |

`CollisionGroup` não é usado.

Cada objeto ignorado no caminho custa uma volta a mais, e depois de 48 a busca desiste. Coloque na lista o personagem inteiro em vez de várias peças pequenas.

## Tem parede no meio?

```lua
local function visivel(alvo, meuBoneco)
    local camera = workspace.CurrentCamera
    local p = RaycastParams.new()
    p.FilterDescendantsInstances = { meuBoneco, alvo.Parent }
    return workspace:Raycast(camera.Position, alvo.Position - camera.Position, p) == nil
end
```
