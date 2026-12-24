# Tela

Todas as medidas são em pixels, contadas a partir do canto de cima, à esquerda, do jogo.

## worldtoscreen

```lua
local ponto, naTela = worldtoscreen(posicao)
```

Diz onde um ponto do mapa aparece na tela.

- `posicao`: [`Vector3`](../tipos/vector3.md)
- `ponto`: [`Vector2`](../tipos/vector2.md)
- `naTela`: `false` se está fora da tela ou atrás da câmera

Atrás da câmera o ponto é `0, 0`, então olhe sempre o `naTela` antes de desenhar. `WorldToScreen` é a mesma função.

## getscreensize

```lua
local tamanho = getscreensize()
```

O tamanho da imagem do jogo, um `Vector2`. O centro da tela é `getscreensize() / 2`.

```lua
-- Círculo no meio da tela
local circulo = Drawing.new("Circle")
circulo.Radius = 100
circulo.Visible = true
while true do
    circulo.Position = getscreensize() / 2
    wait(0.05)
end
```
