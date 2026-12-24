# Deixar o script leve

Cada leitura no jogo tem um custo, e chamar uma função dele custa bem mais. Do mais barato ao mais caro:

1. Contas, tabelas e `Drawing`
2. `Position`, `Size`, `Name`, `ClassName`, `Transparency`, `Character`, `GetChildren`
3. As outras propriedades, como `Health` e `Color`
4. `Instance.new`, `Destroy`, trocar propriedades e `Raycast`
5. `getgc`, `findgc` e `setgc`

## O que ajuda

**Leia uma vez por volta.** Se vai usar três vezes, guarde numa variável:

```lua
local posicao = cabeca.Position
```

**Separe o que é rápido do que é lento.** A posição precisa mudar sempre, a vida não:

```lua
local volta = 0
while true do
    volta = volta + 1
    if volta % 20 == 0 then
        -- vida, time, distância: 5 vezes por segundo
    end
    -- posição na tela: sempre
    wait(0.01)
end
```

**Pule quem não aparece.** Se `naTela` é `false`, esconda o desenho e não calcule o resto.

**Não crie dentro do laço.** Um `Drawing.new` por volta enche a memória até o script parar. Crie uma vez e mude os valores.

**Só troque o que mudou:**

```lua
if luz.Brightness ~= alvo then luz.Brightness = alvo end
```
