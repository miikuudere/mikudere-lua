# getgc, findgc e setgc

Os scripts do jogo guardam as coisas em tabelas na memória. Com estas funções dá para procurar, ler e trocar valores delas.

São pesadas, porque olham a memória inteira do Lua do jogo. Use uma vez e guarde o resultado, nunca dentro de um laço rápido.

## findgc

```lua
local achados = findgc(chave, valor, limite)
```

Procura as tabelas que têm essa chave.

- `chave`: texto
- `valor`: se tiver, só as que têm esse valor. Número, boolean ou texto
- `limite`: quantas no máximo, `100` se faltar

Devolve uma lista de `{ value = valor, table = tabela }`.

```lua
for _, a in ipairs(findgc("FireRate")) do
    print(a.value, a.table)
end
```

## setgc

```lua
local quantos = setgc(chave, valor)
local quantos = setgc({ chave1 = valor1, chave2 = valor2 })
```

Troca o valor dessa chave em **todas** as tabelas que a têm, e devolve quantas foram. O valor é um número ou um boolean, e só troca onde já havia o mesmo tipo.

Um nome comum como `Speed` pode estar em lugares que não têm nada a ver. Veja antes com `findgc`.

## getgc

```lua
local conta = getgc()
local tabelas = getgc(true, limite)
```

Sem nada, devolve só quantidades: `pages`, `strings`, `tables`, `functions`, `userdata` e `threads`. Com `true`, devolve uma lista de tabelas, no máximo `20000` se faltar o limite.

## As tabelas do jogo

As que vêm daqui funcionam quase como as normais:

```lua
local t = findgc("FireRate")[1].table
print(t.FireRate, #t)
for chave, valor in pairs(t) do print(chave, valor) end
t.FireRate = 0.05
```

- Só dá para trocar números e booleans por outro do mesmo tipo, em chaves que já existem.
- Funções e objetos aparecem como texto, tipo `function: 0x1F2A...`, e não podem ser chamados.
- Vetores aparecem como `{ x = , y = , z = }`.
- Se o jogo jogou a tabela fora, ler devolve `nil` e escrever dá erro.
