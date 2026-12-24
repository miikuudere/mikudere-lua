# Instance

Tudo que existe no jogo: peças, jogadores, scripts, luzes. As duas portas de entrada são `game` e `workspace`.

```lua
local Players = game:GetService("Players")
local mapa = workspace:FindFirstChild("Map")
```

## Sempre existem

| Propriedade | |
| --- | --- |
| `Name` | Dá para ler e trocar |
| `ClassName` | Só ler |
| `Parent` | Dá para ler e trocar |

Para as outras, veja [Propriedades](propriedades.md).

## Filhos

`x.Nome` devolve a propriedade com esse nome. Se não há uma, devolve o filho com esse nome, e se também não há, `nil`.

Quando você quer um filho, prefira `FindFirstChild`: um filho chamado `Name` ou `Size` seria confundido com a propriedade.

## Métodos

```lua
x:GetChildren()
```

Lista com os filhos.

```lua
x:FindFirstChild(nome, fundo)
```

O primeiro filho com esse nome, ou `nil`. Com `fundo` igual a `true`, procura também dentro dos filhos.

```lua
x:FindFirstChildOfClass(classe)
```

O primeiro filho dessa classe. Compara a classe exata.

```lua
game:GetService(classe)
```

Um serviço do jogo. Devolve `nil` se o jogo ainda não usa esse serviço.

```lua
x:IsA(classe)
```

`true` se a classe é **exatamente** essa. Diferente do Roblox, `part:IsA("BasePart")` é `false`.

```lua
x:GetFullName()
```

O caminho inteiro, começando pelo nome do jogo: `Game.Workspace.Map.Porta`.

```lua
x:GetAttribute(nome)
x:SetAttribute(nome, numero)
```

`GetAttribute` lê números e textos, e devolve `nil` se não achou. `SetAttribute` só troca **números** de atributos **que já existem**, e devolve se conseguiu.

```lua
x:Destroy()
```

Apaga o objeto.

## Outros métodos do Roblox

Métodos que não pedem nada e não devolvem nada podem ser chamados pelo nome, como `prompt:InputHoldBegin()`. Os que têm argumentos ou devolvem algo não funcionam, fora os desta documentação.

## Comparar

`a == b` diz se é o mesmo objeto. Dá para guardar objetos em listas, mas **não use um objeto como chave de tabela**: a cada leitura ele vem num valor novo, e a chave não é achada. Use o nome:

```lua
textos[jogador.Name] = texto -- certo
textos[jogador] = texto      -- não funciona
```

## Sumiu

Um objeto guardado pode ser apagado pelo jogo enquanto você usa. O sinal é `x.Parent == nil`. Em laços, procure os objetos de novo em vez de guardar por muito tempo.
