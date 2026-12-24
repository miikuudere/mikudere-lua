# Como um script roda e para

Cada script roda sozinho, ao mesmo tempo que os outros. As variáveis de um não aparecem no outro.

Ele termina quando:

- chega na última linha
- dá um erro
- alguém clica em **Stop** ou **Stop All**
- o Roblox fecha

## O que é limpo sozinho

- Tudo que foi feito com `Drawing.new` some.
- As teclas seguradas com `keypress` são soltas.

**O que você criou ou mudou no jogo não volta sozinho.** Se o script fez uma luz com `Instance.new` ou trocou uma cor, é ele que precisa desfazer.

## Desfazer ao parar

Quando alguém clica em Stop, o mikudere causa um erro com o texto `unhooked` dentro do seu script. Com `pcall` dá para perceber isso e arrumar as coisas antes de sair:

```lua
-- Luz no personagem
local jogador = game:GetService("Players").LocalPlayer
local luz

local function tirar()
    if luz then luz:Destroy() end
    luz = nil
end

local function principal()
    local parte = jogador.Character:FindFirstChild("HumanoidRootPart")
    luz = Instance.new("PointLight", parte)
    luz.Range = 20
    while true do wait(0.5) end
end

local certo, erro = pcall(principal)
for _ = 1, 3 do -- o aviso de parada pode chegar de novo no meio
    if pcall(tirar) then break end
end
if not certo and not tostring(erro):find("unhooked") then error(erro, 0) end
```

Duas regras:

1. **Você tem 1,5 segundo.** Depois disso o script é cortado, terminando ou não.
2. **Não esconda o `unhooked`.** Se um `pcall` do meio do script engolir esse erro, o script continua como se nada tivesse acontecido. Passe ele adiante:

```lua
local certo, erro = pcall(fazer)
if not certo and tostring(erro):find("unhooked") then error(erro, 0) end
```

## O personagem morre

Quando o jogador renasce, o personagem é outro objeto, e o que estava no antigo se perde. Guarde a cabeça que você está usando e veja se mudou:

```lua
local usando
while true do
    local boneco = jogador.Character
    local cabeca = boneco and boneco:FindFirstChild("Head")
    if cabeca and cabeca ~= usando then
        wait(0.5) -- acabou de nascer, as partes ainda estão chegando
        usando = cabeca
        -- colocar tudo de novo aqui
    end
    wait(0.2)
end
```
