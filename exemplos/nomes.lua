-- Nomes, distancia e vida
local COR = Color3.fromRGB(120, 230, 220)
local LONGE = 1000 -- studs

local Players = game:GetService("Players")
local textos = {}

local volta = 0
while true do
    volta = volta + 1
    local eu = Players.LocalPlayer
    local camera = workspace.CurrentCamera.Position
    local vistos = {}
    for _, jogador in ipairs(Players:GetChildren()) do
        local boneco = jogador.ClassName == "Player" and jogador ~= eu and jogador.Character
        local cabeca = boneco and boneco:FindFirstChild("Head")
        if cabeca then
            local nome = jogador.Name
            local t = textos[nome]
            if not t then
                t = { desenho = Drawing.new("Text"), vida = 0 }
                t.desenho.Center = true
                t.desenho.Color = COR
                t.desenho.Size = 14
                textos[nome] = t
            end
            local posicao = cabeca.Position
            local distancia = (posicao - camera).Magnitude
            local ponto, naTela = worldtoscreen(posicao + Vector3.new(0, 1.5, 0))
            naTela = naTela and distancia < LONGE
            if naTela then
                if volta % 20 == 1 then -- a vida nao precisa ser lida sempre
                    local humanoid = boneco:FindFirstChildOfClass("Humanoid")
                    t.vida = humanoid and humanoid.Health or 0
                end
                t.desenho.Text = string.format("%s  %.0fm  %.0f", nome, distancia, t.vida)
                t.desenho.Position = ponto - Vector2.new(0, 14)
            end
            t.desenho.Visible = naTela
            vistos[nome] = true
        end
    end
    for nome, t in pairs(textos) do -- quem saiu
        if not vistos[nome] then
            t.desenho:Remove()
            textos[nome] = nil
        end
    end
    wait(0.01)
end
