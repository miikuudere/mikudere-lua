# Usar com uma IA (MCP)

O mikudere pode deixar um programa de IA no seu computador olhar o jogo e rodar scripts. Isso usa o MCP, um padrão que vários deles aceitam.

1. Em **Lua > MCP**, ligue **MCP Server**.
2. No programa de IA, adicione um servidor MCP do tipo HTTP com o endereço `http://127.0.0.1:8765/mcp`.

| Ferramenta | O que faz |
| --- | --- |
| `game_children` | Lista os filhos de um objeto |
| `game_find` | Procura objetos pelo nome e pela classe |
| `decompile` | Mostra o código de um script do jogo |
| `executor_get` `executor_set` | Lê e troca o texto do editor |
| `executor_run` | Roda um script |
| `output` | Lê a saída |
| `scripts` | Lista os scripts que estão rodando |

O endereço só funciona no próprio computador. Mesmo assim, qualquer programa dele pode usar enquanto está ligado, e rodar scripts por ali. **Desligue quando não estiver usando.**

Dica: passe para a IA o link desta documentação. Sem isso ela escreve scripts com coisas do Roblox que aqui não existem.
