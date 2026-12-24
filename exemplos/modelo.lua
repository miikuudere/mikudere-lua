-- Nome do script
-- O que ele faz, em uma linha.

-- ---- opcoes
local TECLA = string.byte("Q") -- liga e desliga

-- ---- o jogo
local Players = game:GetService("Players")
local eu = Players.LocalPlayer

-- ---- o que foi criado no jogo e precisa sair no fim
local criados = {}

local function tirar()
    while #criados > 0 do
        local x = criados[#criados]
        if x.Parent ~= nil then x:Destroy() end
        criados[#criados] = nil
    end
end

local function volta()
    -- o script vai aqui
end

local function principal()
    local ligado, antes = true, false
    while true do
        local agora = isrbxactive() and keydown(TECLA)
        if agora and not antes then
            ligado = not ligado
            print(ligado and "ligado" or "desligado")
        end
        antes = agora
        if ligado then volta() end
        wait(0.01)
    end
end

local certo, erro = pcall(principal)
for _ = 1, 3 do
    if pcall(tirar) then break end
end
if not certo and not tostring(erro):find("unhooked") then error(erro, 0) end
