# mikudere lua

documentação ai pra quem quer escrever scripts para o mikudere (texto foi feito com IA fds)

o mikudere tem um lua proprio. Ele roda **fora do Roblox**, num programa separado, e enxerga o jogo de lá: lê jogadores e peças, desenha na tela, cria objetos e chama algumas funções do jogo. Muita coisa tem o mesmo nome que no Roblox, mas não é igual. Se você já fez scripts para outro programa, leia primeiro [Diferenças do Roblox](inicio/diferencas.md).

## Um script completo

Escreve o nome de cada jogador em cima da cabeça dele:

```lua
-- Nomes
local Players = game:GetService("Players")
local textos = {}

while true do
    local vistos = {}
    for _, jogador in ipairs(Players:GetChildren()) do
        local boneco = jogador.ClassName == "Player" and jogador ~= Players.LocalPlayer and jogador.Character
        local cabeca = boneco and boneco:FindFirstChild("Head")
        if cabeca then
            local texto = textos[jogador.Name]
            if not texto then
                texto = Drawing.new("Text")
                texto.Center = true
                texto.Color = Color3.fromRGB(120, 230, 220)
                textos[jogador.Name] = texto
            end
            local ponto, naTela = worldtoscreen(cabeca.Position + Vector3.new(0, 1.5, 0))
            texto.Text = jogador.Name
            texto.Position = ponto
            texto.Visible = naTela
            vistos[jogador.Name] = true
        end
    end
    for nome, texto in pairs(textos) do
        if not vistos[nome] then
            texto:Remove()
            textos[nome] = nil
        end
    end
    wait(0.01)
end
```

Para rodar: **Lua > Editor**, cole, clique em **Execute**. Para parar: **Stop All**.

## Por onde começar

1. [Primeiro script](inicio/primeiro-script.md): o editor e a pasta de scripts
2. [Diferenças do Roblox](inicio/diferencas.md): o que existe e o que não existe
3. [Como um script roda e para](inicio/ciclo-de-vida.md): importante se o seu script cria coisas no jogo

Depois use o resto como consulta. Os scripts da pasta [`exemplos`](exemplos/README.md) podem ser copiados e mudados à vontade.

## Tudo que existe

| Parte | Nomes |
| --- | --- |
| [Básico](funcoes/basico.md) | `print` `warn` `rprint` `wait` `task.wait` `tick` |
| [Arquivos](funcoes/arquivos.md) | `readfile` `writefile` |
| [Teclado e mouse](funcoes/entrada.md) | `isrbxactive` `keydown` `keypress` `keyrelease` `mouse1click` `getmouse` |
| [Tela](funcoes/tela.md) | `worldtoscreen` `getscreensize` |
| [Tipos](tipos/vector3.md) | `Vector3` `Vector2` `Color3` `UDim2` `ColorSequence` `NumberSequence` `NumberRange` |
| [Drawing](drawing/README.md) | `Line` `Square` `Circle` `Triangle` `Quad` `Text` |
| [Jogo](jogo/instance.md) | `game` `workspace` `Instance.new` `RaycastParams` `cham` `fireproximityprompt` |
| [Memória do Lua do jogo](avancado/gc.md) | `getgc` `findgc` `setgc` |

## Aviso

Scripts mudam o jogo e isso pode dar banimento. Teste numa conta que você não se importa de perder e leia o código de scripts feitos por outras pessoas antes de rodar.
