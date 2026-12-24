# Drawing

Desenha por cima do jogo. Funciona também com o Roblox fechado.

```lua
local linha = Drawing.new("Line")
linha.From = Vector2.new(100, 100)
linha.To = Vector2.new(300, 200)
linha.Color = Color3.fromRGB(255, 80, 80)
linha.Visible = true
```

O desenho fica na tela até você apagar ou o script terminar. Você cria **uma vez** e só muda os valores dentro do laço.

## Drawing.new

```lua
local desenho = Drawing.new(tipo)
```

Tipos: `"Line"` `"Square"` `"Circle"` `"Triangle"` `"Quad"` `"Text"`. Veja [Formas](formas.md) e [Text e fontes](text.md).

## Em todos

| Propriedade | Tipo | No começo | |
| --- | --- | --- | --- |
| `Visible` | boolean | `false` | **Precisa ligar** para aparecer |
| `Color` | Color3 | branco | |
| `Transparency` | número | `1` | `1` é sólido e `0` é invisível, o contrário do Roblox |
| `ZIndex` | inteiro | `0` | O maior fica na frente |

## Apagar

```lua
desenho:Remove()  -- um. Destroy() faz o mesmo
Drawing.clear()   -- todos deste script
```

Se algo vai voltar logo, use `Visible = false` em vez de apagar e criar de novo.
