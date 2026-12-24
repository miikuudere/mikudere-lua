# Arquivos

Os scripts só leem e escrevem dentro de `C:\mikudere\scripts`.

O nome do arquivo:

- termina em `.lua` ou `.txt`
- tem de 5 a 64 letras
- usa só letras sem acento, números, `_`, `-` e `.`
- não tem pasta: `config.txt` pode, `pasta/config.txt` não

## writefile

```lua
writefile(nome, texto)
```

Cria o arquivo, ou troca tudo que estava nele. O limite é 1 MB. Dá erro se o nome não serve.

## readfile

```lua
local texto = readfile(nome)
```

Devolve o que está no arquivo. **Dá erro se ele não existe**, então use com `pcall`.

## Guardar opções

```lua
local ARQUIVO = "meu-script-config.txt"
local opcoes = { distancia = 200, cor = "azul" }

local certo, texto = pcall(readfile, ARQUIVO)
if certo then
    for nome, valor in texto:gmatch("(%w+)=([^\r\n]*)") do
        opcoes[nome] = tonumber(valor) or valor
    end
end

local function salvar()
    local linhas = {}
    for nome, valor in pairs(opcoes) do linhas[#linhas + 1] = nome .. "=" .. tostring(valor) end
    writefile(ARQUIVO, table.concat(linhas, "\n"))
end

opcoes.distancia = 300
salvar()
```
