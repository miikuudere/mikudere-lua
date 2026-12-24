# Primeiro script

1. Abra o Roblox, entre num jogo e abra o mikudere.
2. No menu, vá em **Lua > Editor**.
3. Apague o que estiver lá e cole:

```lua
-- Meu primeiro script
print("Oi! Eu sou " .. game:GetService("Players").LocalPlayer.Name)
```

4. Clique em **Execute**. O texto aparece embaixo, na saída.

## Os botões

| Botão | O que faz |
| --- | --- |
| **Execute** | Roda o que está no editor |
| **Stop All** | Para todos os scripts |
| **Clear** | Limpa o editor |
| **Save** | Salva com o nome da caixinha ao lado |
| **Clear Output** | Limpa a saída |
| **Refresh** | Lê a pasta de novo |
| **Open Folder** | Abre a pasta dos scripts |
| **Delete** | Manda o arquivo para a lixeira |

Na aba **Running** aparecem os scripts que ainda estão rodando, cada um com o seu **Stop**. O nome que aparece ali é a **primeira linha** do script, então comece com um comentário: `-- Nome do script`.

## Onde ficam os arquivos

Em `C:\mikudere\scripts`. A lista do editor mostra os arquivos `.lua`, `.luau` e `.txt` de lá. Você pode escrever o script em outro editor, como o VS Code, salvar nessa pasta e abrir pelo menu.

## Vendo erros

Um erro aparece em vermelho na saída, com o número da linha:

```
[3] script:7: attempt to index a nil value (local 'boneco')
```

`[3]` é o número do script e `:7:` é a linha. A saída também fica gravada em `C:\mikudere\mikudere.log`, junto com cada chamada feita ao jogo. É o lugar para olhar quando o jogo fecha sozinho.
