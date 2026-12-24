# Câmera

```lua
local camera = workspace.CurrentCamera
```

| Propriedade | Tipo |
| --- | --- |
| `Position` | Vector3 |
| `RightVector` `UpVector` `LookVector` | Vector3 |
| `FieldOfView` | número, em graus |
| `ViewportSize` | Vector2 |

A posição e as direções são só para ler: a câmera não pode ser movida por aqui.

Para saber onde um ponto do mapa aparece, use [`worldtoscreen`](../funcoes/tela.md).

```lua
-- para onde a câmera aponta, 500 studs à frente
local fim = camera.Position + camera.LookVector * 500
```
