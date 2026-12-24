# Erros comuns

| Mensagem | O que é |
| --- | --- |
| `attempt to index a nil value` | Algo não foi achado. Confira o `FindFirstChild` antes de usar o resultado |
| `syntax error near '+'`, ou perto de um `continue` | É Luau. Veja [Diferenças do Roblox](../inicio/diferencas.md) |
| `attempt to index a nil value (field 'Changed')` ao usar `:Connect` | Não há eventos aqui |
| `attempt to call a nil value (method 'WaitForChild')` | Use a função `esperar` de [Diferenças do Roblox](../inicio/diferencas.md) |
| `number has no integer representation` | Era preciso um número inteiro, como em `ZIndex`. Use `math.floor(x)` |
| `cannot set X` | Essa propriedade não existe nessa classe |
| `X is read only` | Só dá para ler |
| `X: unsupported type` | O tipo dela não funciona aqui, como `CFrame` |
| `only addresses with a number` | O endereço precisa ser como `rbxassetid://123` |
| `X expects a Vector3` | Foi passado outro tipo |
| `readfile: ... was not found` | O arquivo não existe. Use `pcall` |
| `Roblox is not open` | O script rodou sem o jogo: `game` não existe |
| `gate ...` | Não deu para falar com o jogo. Entre num mapa e tente de novo |
| `unhooked` | Alguém parou o script, ou o jogo fechou. Não é um erro |

## O desenho não aparece

1. Falta `Visible = true`.
2. `Transparency` está em `0`. No `Drawing`, sólido é `1`.
3. O script terminou, e os desenhos somem junto. Coloque um laço no fim.

## Parou de funcionar quando eu morri

O personagem é outro depois de renascer. Procure as partes de novo dentro do laço, ou veja [O personagem morre](../inicio/ciclo-de-vida.md).

## O jogo fechou

Veja o fim do `C:\mikudere\mikudere.log`: a última linha com `call` é o que o script fazia. Tire essa parte, ou confira se o objeto ainda existia.
