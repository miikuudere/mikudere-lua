# Básico

## print

```lua
print(...)
```

Escreve na saída do mikudere. Aceita vários valores, de qualquer tipo.

## warn

```lua
warn(...)
```

Igual ao `print`, em amarelo. Bom para avisar de algo errado sem parar o script.

## rprint

```lua
rprint(...)
```

Escreve no console do próprio Roblox (F9). O texto é cortado em 2000 letras. Só funciona com o Roblox aberto.

## wait

```lua
local segundos = wait(tempo)
```

Para o script por um tempo, em segundos. Sem número, espera `0.03`. Devolve o tempo pedido.

O menor valor útil é por volta de `0.001`. `task.wait` é a mesma função.

> Todo laço que não termina precisa de um `wait`. Sem ele, o script usa um núcleo inteiro do processador.

## tick

```lua
local agora = tick()
```

Segundos, com casas decimais. Serve para medir quanto tempo passou. **Não** é a hora do dia.

```lua
local ultimo = 0
while true do
    if tick() - ultimo >= 5 then
        ultimo = tick()
        print("passaram 5 segundos")
    end
    wait(0.05)
end
```

## Do próprio Lua

`pairs` `ipairs` `next` `type` `tostring` `tonumber` `select` `error` `assert` `pcall` `xpcall` `load` `setmetatable` `getmetatable` `rawget` `rawset` `rawequal` `rawlen`, e as bibliotecas `string` `table` `math` `coroutine` `utf8`. São as do [Lua 5.4](https://www.lua.org/manual/5.4/).
