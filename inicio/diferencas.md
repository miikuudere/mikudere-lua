# Diferenças do Roblox

O mikudere usa o **Lua 5.4**, não o Luau do Roblox. E os objetos do jogo são lidos de fora, então só existe o que está nesta documentação.

## Na linguagem

| No Luau | Aqui |
| --- | --- |
| `x += 1` | `x = x + 1` |
| `continue` | `goto continua` e `::continua::` no fim do laço |
| `` `Oi {nome}` `` | `"Oi " .. nome` |
| `local x: number = 1` | `local x = 1` |
| `if a then b else c` dentro de uma conta | `a and b or c` |
| `table.find`, `table.clear`, `string.split` | não existem, faça com um laço |
| `table.unpack`, `string.format`, `math`, `utf8`, `coroutine` | iguais |

```lua
for _, jogador in ipairs(game:GetService("Players"):GetChildren()) do
    if jogador.ClassName ~= "Player" then goto continua end
    print(jogador.Name)
    ::continua::
end
```

As bibliotecas `os`, `io`, `debug` e `require` não existem.

## No jogo

| No Roblox | Aqui |
| --- | --- |
| `evento:Connect(...)` | Não há eventos. Use um laço com `wait` e veja se mudou |
| `RunService.RenderStepped` | `while true do ... wait(0.01) end` |
| `UserInputService.InputBegan` | `keydown` dentro do laço |
| `task.spawn`, `task.delay` | Não existem. Rode outro script, ou faça tudo num laço só |
| `:WaitForChild(nome)` | Repita `:FindFirstChild(nome)` com `wait` |
| `CFrame` | Não existe. Use `Position`, `RightVector`, `UpVector` e `LookVector` |
| `:GetDescendants()` | Faça uma função que chama `:GetChildren()` |
| `:IsA("BasePart")` | Compara só a classe exata: `"Part"` não é `"BasePart"` |
| `Players:GetPlayers()` | `Players:GetChildren()`, olhando `ClassName == "Player"` |
| `Enum.Material.Neon` | O número dele: `288` |
| `loadstring(texto)` | `load(texto)` |
| `game:HttpGet(...)` | Não existe |

`Enum` tem apenas `Enum.RaycastFilterType`. Para os outros, use o número que está na documentação do Roblox.

## Funções prontas para o que falta

```lua
local function esperar(pai, nome, segundos)
    local fim = tick() + (segundos or 5)
    while tick() < fim do
        local x = pai:FindFirstChild(nome)
        if x then return x end
        wait(0.1)
    end
end

local function descendentes(x, lista)
    lista = lista or {}
    for _, filho in ipairs(x:GetChildren()) do
        lista[#lista + 1] = filho
        descendentes(filho, lista)
    end
    return lista
end
```

Cuidado com `descendentes(workspace)`: num mapa grande são milhares de objetos. Chame uma vez, não dentro do laço.
