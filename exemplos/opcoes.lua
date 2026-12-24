-- Opcoes guardadas
-- As setas para cima e para baixo mudam o raio do circulo, que fica salvo para a proxima vez.
local ARQUIVO = "exemplo-opcoes.txt"
local opcoes = { raio = 100 }

local certo, texto = pcall(readfile, ARQUIVO)
if certo then
    for nome, valor in texto:gmatch("(%w+)=([^\r\n]*)") do opcoes[nome] = tonumber(valor) or valor end
end

local function salvar()
    local linhas = {}
    for nome, valor in pairs(opcoes) do linhas[#linhas + 1] = nome .. "=" .. tostring(valor) end
    writefile(ARQUIVO, table.concat(linhas, "\n"))
end

local circulo = Drawing.new("Circle")
circulo.Visible = true

local mudou = false
while true do
    local passo = (keydown(0x26) and 2 or 0) - (keydown(0x28) and 2 or 0)
    if passo ~= 0 and isrbxactive() then
        opcoes.raio = math.max(10, math.min(500, opcoes.raio + passo))
        mudou = true
    elseif mudou then -- salva quando a tecla e solta, e nao a cada volta
        mudou = false
        salvar()
    end
    circulo.Radius = opcoes.raio
    circulo.Position = getscreensize() / 2
    wait(0.02)
end
