-- Caixas (Q liga e desliga)
local TECLA = string.byte("Q")
local COR = Color3.fromRGB(255, 90, 90)

local Players = game:GetService("Players")
local caixas = {}
local ligado, antes = true, false

while true do
    local agora = isrbxactive() and keydown(TECLA)
    if agora and not antes then ligado = not ligado end
    antes = agora

    local vistos = {}
    for _, jogador in ipairs(ligado and Players:GetChildren() or {}) do
        local boneco = jogador.ClassName == "Player" and jogador ~= Players.LocalPlayer and jogador.Character
        local centro = boneco and boneco:FindFirstChild("HumanoidRootPart")
        if centro then
            local posicao = centro.Position
            local cima, naTela = worldtoscreen(posicao + Vector3.new(0, 3, 0))
            local baixo, tambem = worldtoscreen(posicao - Vector3.new(0, 3.2, 0))
            if naTela and tambem then
                local nome = jogador.Name
                local caixa = caixas[nome]
                if not caixa then
                    caixa = Drawing.new("Square")
                    caixa.Color = COR
                    caixas[nome] = caixa
                end
                local altura = baixo.Y - cima.Y
                local largura = altura * 0.55
                caixa.Position = Vector2.new(cima.X - largura / 2, cima.Y)
                caixa.Size = Vector2.new(largura, altura)
                caixa.Visible = true
                vistos[nome] = true
            end
        end
    end
    for nome, caixa in pairs(caixas) do
        if not vistos[nome] then caixa.Visible = false end
    end
    wait(0.01)
end
