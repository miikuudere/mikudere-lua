-- Luz no personagem
-- Volta quando voce renasce e some quando o script para.
local COR = Color3.fromRGB(255, 200, 120)
local ALCANCE = 25

local jogador = game:GetService("Players").LocalPlayer
local luz, usando

local function tirar()
    if luz and luz.Parent ~= nil then luz:Destroy() end
    luz = nil
end

local function principal()
    while true do
        local boneco = jogador.Character
        local centro = boneco and boneco:FindFirstChild("HumanoidRootPart")
        if centro and centro ~= usando then
            wait(0.5) -- acabou de nascer
            tirar()
            luz = Instance.new("PointLight")
            luz.Color = COR
            luz.Range = ALCANCE
            luz.Brightness = 2
            luz.Parent = centro
            usando = centro
        end
        wait(0.2)
    end
end

local certo, erro = pcall(principal)
for _ = 1, 3 do
    if pcall(tirar) then break end
end
if not certo and not tostring(erro):find("unhooked") then error(erro, 0) end
