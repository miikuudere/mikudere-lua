# Remotes e ProximityPrompt

## FireServer

```lua
remote:FireServer(...)
```

Manda uma mensagem ao servidor por um `RemoteEvent`.

| Pode mandar | Não pode |
| --- | --- |
| número, boolean, texto (até 2048 letras), objeto do jogo, Vector3 | `nil`, tabela, função, Color3, CFrame |

```lua
local loja = game:GetService("ReplicatedStorage"):FindFirstChild("Comprar", true)
if loja then loja:FireServer("Espada", 1) end
```

Quem decide o que fazer com a mensagem é o servidor. Mandar valores errados, ou rápido demais, é um dos jeitos mais comuns de ser banido.

`InvokeServer`, de `RemoteFunction`, não é suportado: não há como receber a resposta.

## fireproximityprompt

```lua
fireproximityprompt(prompt)
```

Ativa um `ProximityPrompt`, segurando pelo tempo que ele pede em `HoldDuration`. O script espera terminar. O servidor ainda pode conferir a distância.
