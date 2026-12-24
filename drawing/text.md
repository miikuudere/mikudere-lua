# Text e fontes

| Propriedade | Tipo | No começo | |
| --- | --- | --- | --- |
| `Text` | string | vazio | |
| `Position` | Vector2 | `0, 0` | Canto de cima, à esquerda |
| `Size` | número | `16` | Altura da letra |
| `Center` | boolean | `false` | A posição passa a ser o meio do texto, na horizontal |
| `Outline` | boolean | `false` | Contorno de 1 pixel |
| `OutlineColor` | Color3 | preto | |
| `Font` | inteiro | `0` | |

## Fontes prontas

| Nome | Número | Letra |
| --- | --- | --- |
| `Drawing.Fonts.UI` | `0` | A do menu do mikudere |
| `Drawing.Fonts.System` | `1` | Segoe UI |
| `Drawing.Fonts.Plex` | `2` | Verdana |
| `Drawing.Fonts.Monospace` | `3` | Consolas |

## Drawing.loadfont

```lua
local fonte = Drawing.loadfont(caminho, tamanho, suave)
```

Carrega uma fonte `.ttf` do computador e devolve o número dela.

- `caminho`: o caminho inteiro do arquivo
- `tamanho`: o tamanho em que ela é preparada, `13` se faltar
- `suave`: `true` para bordas suaves, `false` para pixels secos

```lua
local fonte = Drawing.loadfont("C:\\Windows\\Fonts\\arialbd.ttf", 18, true)
texto.Font = fonte
texto.Size = 18
```

No caminho, cada `\` é escrita duas vezes. Carregue a fonte uma vez, no começo do script.
