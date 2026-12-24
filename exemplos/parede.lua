-- Atras da parede?
-- Mostra o nome do jogador mais perto do cursor: verde = da para ver, vermelho = tem algo na frente.
local RAIO = 250 -- pixels

local Players = game:GetService("Players")
local texto = Drawing.new("Text")
texto.Center = true

local function maisPerto()
    local mouse = getmouse()
    local melhor, onde, menor = nil, nil, RAIO
    for _, jogador in ipairs(Players:GetChildren()) do
        local boneco = jogador.ClassName == "Player" and jogador ~= Players.LocalPlayer and jogador.Character
        local cabeca = boneco and boneco:FindFirstChild("Head")
        if cabeca then
            local ponto, naTela = worldtoscreen(cabeca.Position)
            local longe = (ponto - mouse).Magnitude
            if naTela and longe < menor then
                melhor, onde, menor = jogador, ponto, longe
            end
        end
    end
    return melhor, onde
end

local function visivel(boneco)
    local origem = workspace.CurrentCamera.Position
    local p = RaycastParams.new()
    p.FilterType = Enum.RaycastFilterType.Exclude
    p.FilterDescendantsInstances = { boneco, Players.LocalPlayer.Character }
    return workspace:Raycast(origem, boneco:FindFirstChild("Head").Position - origem, p) == nil
end

while true do
    local jogador, ponto = maisPerto()
    if jogador then
        texto.Text = jogador.Name
        texto.Position = ponto - Vector2.new(0, 30)
        texto.Color = visivel(jogador.Character) and Color3.new(0.3, 1, 0.4) or Color3.new(1, 0.3, 0.3)
    end
    texto.Visible = jogador ~= nil
    wait(0.03)
end
