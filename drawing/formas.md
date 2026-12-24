# Formas

Pontos são [`Vector2`](../tipos/vector2.md). `Thickness` é a grossura da linha, em pixels inteiros, e começa em `1`. `Filled` pinta por dentro e começa em `false`.

## Line

| Propriedade | Tipo |
| --- | --- |
| `From` | Vector2 |
| `To` | Vector2 |
| `Thickness` | número |

## Square

Um retângulo.

| Propriedade | Tipo | |
| --- | --- | --- |
| `Position` | Vector2 | Canto de cima, à esquerda |
| `Size` | Vector2 | Largura e altura |
| `Thickness` | número | |
| `Filled` | boolean | |

## Circle

| Propriedade | Tipo | |
| --- | --- | --- |
| `Position` | Vector2 | O centro |
| `Radius` | número | |
| `NumSides` | inteiro | `0` escolhe sozinho. `6` faz um hexágono |
| `Thickness` | número | |
| `Filled` | boolean | |

## Triangle

| Propriedade | Tipo |
| --- | --- |
| `PointA` `PointB` `PointC` | Vector2 |
| `Thickness` | número |
| `Filled` | boolean |

## Quad

Quatro pontos, na ordem em que as linhas passam por eles.

| Propriedade | Tipo |
| --- | --- |
| `PointA` `PointB` `PointC` `PointD` | Vector2 |
| `Thickness` | número |
| `Filled` | boolean |
