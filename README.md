# ZzzAs — Scripts para Roblox

Sistema simples de **coleta de moedas** com placar e salvamento de dados.

## Arquivos

| Arquivo | Onde colocar no Roblox Studio | O que faz |
|---|---|---|
| `src/ServerScriptService/Leaderstats.server.lua` | `ServerScriptService` → **Script** | Cria o placar "Moedas" e salva/carrega com DataStore |
| `src/ServerScriptService/Moedas.server.lua` | `ServerScriptService` → **Script** | Gera moedas giratórias pelo mapa; tocar nelas dá pontos |

## Como usar

1. Abra seu jogo no Roblox Studio.
2. No **Explorer**, clique com o botão direito em `ServerScriptService` → *Insert Object* → **Script**.
3. Cole o conteúdo de cada arquivo `.lua` em um Script separado.
4. Para o salvamento funcionar no Studio: *Game Settings → Security → Enable Studio Access to API Services*.
5. Aperte **Play**.

As configurações (quantidade de moedas, valor, área, tempo de reaparecimento) ficam no topo de `Moedas.server.lua`.
