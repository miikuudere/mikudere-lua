# Propriedades

As propriedades têm o nome e o significado da [documentação do Roblox](https://create.roblox.com/docs/reference/engine):

```lua
print(humanoid.Health)
luz.Brightness = 3
```

## Tipos que funcionam

| Tipo | Ler | Trocar | No script |
| --- | --- | --- | --- |
| número, boolean, texto | sim | sim | o próprio valor |
| Vector3, Vector2, Color3 | sim | sim | o tipo de mesmo nome |
| NumberRange, ColorSequence, NumberSequence | sim | sim | o tipo de mesmo nome |
| Enum | sim | sim | um número |
| Outro objeto (`Adornee`, `Attachment0`) | sim | sim | o objeto, ou `nil` para tirar |
| Endereço (`MeshId`, `Texture`, `SoundId`) | sim | sim | texto `"rbxassetid://123"` |
| BrickColor | não | sim | o número da cor |
| UDim2 | não | sim | `UDim2` |
| CFrame e os outros | não | não | |

- Uma propriedade que não dá para ler devolve `nil`.
- Uma que não dá para trocar causa erro.
- Nos endereços só servem os que têm número. Para tirar uma imagem, use `"rbxassetid://0"`.
- Uma sequência só pode ser lida depois que o script colocou uma do mesmo tipo em algum objeto.

## Quem vê a mudança

Só você. O que muda aqui muda no **seu** jogo. O servidor e os outros jogadores continuam vendo o de antes, e o servidor pode devolver o valor a qualquer momento. A exceção é o que o seu próprio personagem faz, como andar.

## Trocar com segurança

Um valor que o jogo não aceita vira erro. Num script que mexe em várias coisas, vale tentar uma por uma:

```lua
local function tentar(x, nome, valor)
    local certo, erro = pcall(function() x[nome] = valor end)
    if certo then return end
    if tostring(erro):find("unhooked") then error(erro, 0) end
    warn(x.ClassName .. "." .. nome .. ": " .. tostring(erro))
end
```

Se vai desfazer depois, leia e guarde o valor antigo **antes** de trocar.
