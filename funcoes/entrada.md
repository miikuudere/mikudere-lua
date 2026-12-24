# Teclado e mouse

As teclas são números, os [códigos virtuais do Windows](https://learn.microsoft.com/windows/win32/inputdev/virtual-key-codes).

| Tecla | Código | Tecla | Código |
| --- | --- | --- | --- |
| Botão esquerdo | `0x01` | Shift | `0x10` |
| Botão direito | `0x02` | Ctrl | `0x11` |
| Botão do meio | `0x04` | Alt | `0x12` |
| Lateral 1 | `0x05` | Espaço | `0x20` |
| Lateral 2 | `0x06` | A a Z | `0x41` a `0x5A` |
| Enter | `0x0D` | 0 a 9 | `0x30` a `0x39` |
| Esc | `0x1B` | F1 a F12 | `0x70` a `0x7B` |

Para uma letra dá para usar `string.byte("Q")`, sempre maiúscula.

## keydown

```lua
local apertada = keydown(codigo)
```

`true` enquanto a tecla está apertada. Funciona com qualquer janela na frente.

Para agir **uma vez** por aperto, compare com o valor de antes:

```lua
local ligado, antes = false, false
while true do
    local agora = keydown(string.byte("Q"))
    if agora and not antes then
        ligado = not ligado
        print(ligado and "ligado" or "desligado")
    end
    antes = agora
    wait(0.01)
end
```

## isrbxactive

```lua
local naFrente = isrbxactive()
```

`true` quando a janela do Roblox é a que está em uso.

## keypress e keyrelease

```lua
local certo = keypress(codigo)
keyrelease(codigo)
```

Aperta e solta uma tecla. `keypress` só funciona com o Roblox na frente e devolve se funcionou, assim o script nunca digita em outro programa. O que ficou apertado é solto quando o script termina.

```lua
if keypress(0x20) then -- pula
    wait(0.05)
    keyrelease(0x20)
end
```

## mouse1click

```lua
local certo = mouse1click()
```

Um clique com o botão esquerdo, onde o cursor está. Também só com o Roblox na frente.

## getmouse

```lua
local ponto = getmouse()
```

A posição do cursor, um [`Vector2`](../tipos/vector2.md), contada a partir do canto de cima, à esquerda, do jogo. É a mesma medida que o `Drawing` usa.
