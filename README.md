# Minecraft, But... — by Caesar Kairos

**Minecraft Java Edition 1.21.11 · v0.7.0 · Survival multiplayer**

[**Baixar o datapack (.zip)**](dist/Minecraft-But-by-Caesar-Kairos.zip) · [Como jogar](#como-jogar) · [Todos os comandos](COMANDOS.md) · [Testes e resultados](TESTES.md) · [Versões publicadas](https://github.com/CaesarKairos/Minecraft-But-by-Caesar-Kairos/releases)

Você passou cinco minutos preparando uma armadilha de lava. Faltam três segundos para a troca. **Quem vai aparecer no seu lugar?**

Escolha um dos seis desafios e chame os amigos. Em Linked Fate, a última dupla viva vence. Basta instalar o datapack no mundo. Ninguém precisa de mods.

[![Random Laws anuncia a lei Não pule no centro da tela. A barra superior marca cinco segundos de tolerância.](assets/screenshots/17-lei-anuncio.png)](assets/screenshots/17-lei-anuncio.png)

## Qual modo escolher?

| Modo | O que acontece | Sua próxima jogada |
| --- | --- | --- |
| [Position Swap](#position-swap) | Você vai parar no lugar de outro jogador. | Prepare uma armadilha e escape na hora certa. |
| [Inventory Swap](#inventory-swap) | Seus 41 slots vão para outra pessoa. Você recebe os de alguém do grupo. | Guarde seus melhores itens num baú antes da surpresa. |
| [Random Laws](#random-laws) | Uma das 50 leis vale para todo mundo. | Se sair **Não pule**, encontre outro jeito de subir a montanha. |
| [Random Inventory](#random-inventory) | Seus itens desaparecem e o jogo sorteia novas pilhas. | Monte um plano com o que cair na barra rápida. |
| [Linked Fate](#linked-fate) | A morte de um jogador elimina a dupla inteira. | Salve seu parceiro, mesmo que ele esteja do outro lado do mapa. |
| [Hot Potato](#hot-potato) | Quem estiver com a maldição quando o relógio zerar perde. | Chegue perto de alguém, passe a maldição e corra. |

## Como jogar

1. Baixe o [ZIP](dist/Minecraft-But-by-Caesar-Kairos.zip) e coloque-o inteiro na pasta `datapacks` do mundo. Abra o mundo em LAN ou use um servidor Java vanilla.
2. Como operador, execute `/reload` e `/function minecraft_but:menu`. Escolha um desafio, clique em **Configurar** e selecione `quick_test` para começar com 15 segundos de preparação. Abra as inscrições.
3. Cada jogador em Survival no Overworld entra com `/trigger mb_join set 1`. No **Random Inventory**, use `/trigger mb_confirm set 1` para aceitar a perda dos itens. O **Shared Vault** também exige confirmação e inventário vazio.
4. Execute `/function minecraft_but:start` com pelo menos dois inscritos. Nos modos de dupla, reúna quatro ou mais jogadores em número par ou ative o treino para dois.

| Seleção do desafio | Configuração e presets |
| --- | --- |
| [![Menu com os seis desafios e o cofre experimental](assets/screenshots/menu-v070.png)](assets/screenshots/menu-v070.png) | [![Menu com presets, borda, relógio surpresa e troca em grupos](assets/screenshots/config-v060.png)](assets/screenshots/config-v060.png) |

[Instalação e atualização](COMANDOS.md#instalação-e-atualização) · [Iniciar pelo chat](COMANDOS.md#primeira-partida) · [Comandos do operador](COMANDOS.md#comandos-do-operador)

## Os seis desafios

### Position Swap

| Três segundos antes | Depois do teleporte |
| --- | --- |
| [![Contagem regressiva diante da parede azul, com espada de diamante](assets/screenshots/10-posicao-aviso.png)](assets/screenshots/10-posicao-aviso.png) | [![Rodada 1 diante da parede laranja, com a mesma espada](assets/screenshots/11-posicao-troca.png)](assets/screenshots/11-posicao-troca.png) |

A espada continua na sua mão. O chão embaixo dos seus pés muda. Em dupla, vocês trocam de lugar. Com mais gente, cada sobrevivente recebe a posição e a direção do olhar de outra pessoa.

### Inventory Swap

| Aviso de cinco segundos | Depois da troca |
| --- | --- |
| [![Espada de diamante na barra rápida e aviso para guardar o item do cursor](assets/screenshots/13-inventario-aviso.png)](assets/screenshots/13-inventario-aviso.png) | [![A mesma parede laranja, com 12 maçãs douradas na barra rápida e um escudo na mão secundária](assets/screenshots/15-inventario-troca.png)](assets/screenshots/15-inventario-troca.png) |

Você continua diante da mesma parede. Na imagem, você recebe 12 maçãs douradas no lugar da espada e um escudo na mão secundária. A troca inclui a barra rápida, o inventário, as quatro peças de armadura e a mão secundária.

Por padrão, o intervalo varia de **1 a 5 minutos**. Você só descobre que a troca está chegando nos últimos **5 segundos**. Guarde o item do cursor e feche as telas quando o aviso aparecer.

### Random Laws

| A tolerância acabou | Um salto decidiu a partida |
| --- | --- |
| [![Barra superior com Não pule e Lei ativa](assets/screenshots/18-lei-ativa.png)](assets/screenshots/18-lei-ativa.png) | [![Chat registra o pulo de Visitante, sua eliminação e a vitória de Captura](assets/screenshots/20-lei-chat.png)](assets/screenshots/20-lei-chat.png) |

Você tem **5 segundos** para se adaptar. Depois disso, uma infração já elimina você. A cada minuto, o jogo sorteia outra lei entre as que o anfitrião habilitou.

[Veja as 50 leis e o que elimina você](COMANDOS.md#random-laws).

### Random Inventory

| Aviso de substituição | Nove pilhas sorteadas |
| --- | --- |
| [![Espada, maçãs e madeira na barra, escudo e aviso de cinco segundos](assets/screenshots/random-inventory-warning.png)](assets/screenshots/random-inventory-warning.png) | [![Novos itens na mesma posição, com flores silvestres na mão e nove slots preenchidos](assets/screenshots/random-inventory-result.png)](assets/screenshots/random-inventory-result.png) |

A cada rodada, o jogo apaga os itens que você carrega, esvazia a armadura e a mão secundária e sorteia de **1 a 36 pilhas**. O padrão é nove. Escolha entre o catálogo completo de 1.504 itens e o filtro de 1.400.

**Faça um backup antes de jogar.** Encerrar a partida não devolve os itens. [Veja como ficou o inventário](assets/screenshots/random-inventory-slots.png).

### Hot Potato

| Portador | Transferência | Eliminação |
| --- | --- | --- |
| [![Aviso de portador e cronômetro do Hot Potato](assets/screenshots/hot-potato-carrier.png)](assets/screenshots/hot-potato-carrier.png) | [![Você passou, com chamas acima do novo portador](assets/screenshots/hot-potato-transfer.png)](assets/screenshots/hot-potato-transfer.png) | [![Efeito visual e chat com eliminação de Visitante e vitória de Captura](assets/screenshots/hot-potato-elimination.png)](assets/screenshots/hot-potato-elimination.png) |

As chamas entregam quem está com a maldição. Por padrão, **20% dos sobreviventes** começam com ela. Chegue a **2 blocos** ou menos de outro jogador para passar a maldição. Durante **3 segundos**, nenhum dos dois pode passar ou receber a maldição.

### Linked Fate

| [Reunião da dupla](assets/screenshots/duos-join.png) | Duas duplas vivas | Vitória |
| --- | --- | --- |
| [![Visitante aparece no mesmo ponto que Captura, com o nome do parceiro no chat](assets/screenshots/duos-join.png)](assets/screenshots/duos-join.png) | [![Visitante e o HUD com duas duplas vivas](assets/screenshots/duos-hud.png)](assets/screenshots/duos-hud.png) | [![Jade e Nilo morrem e o chat anuncia a vitória de Captura e Visitante](assets/screenshots/duos-result.png)](assets/screenshots/duos-result.png) |

Você está quase vencendo. Seu parceiro está na beira de um penhasco. **Se ele cair e morrer, você também morre.**

O jogo sorteia as duplas e leva um jogador até o outro antes da preparação. O parceiro fica no lugar. Cada um conserva seus itens e sua vida. Se alguém abandonar a partida, a dupla sai da disputa.

Jogue com **4 ou mais pessoas, em número par**. Para treinar em dupla, escolha o preset e depois use `/function minecraft_but:config/training`. [Regras das duplas](COMANDOS.md#linked-fate).

## Em desenvolvimento

| Depósito no cofre experimental | Retirada pelo parceiro |
| --- | --- |
| [![Visitante deposita a pilha e o chat avisa a dupla](assets/screenshots/vault-deposit.png)](assets/screenshots/vault-deposit.png) | [![Cinco diamantes na mão secundária de Captura](assets/screenshots/vault-take.png)](assets/screenshots/vault-take.png) |

**Shared Vault** é um cofre experimental para duas pessoas. Guarde a pilha da mão principal com `/trigger mb_deposit set 1`. Seu parceiro pode retirá-la na mão secundária com `/trigger mb_take set 1`. Os dois continuam com inventários individuais. Para jogar, use uma cópia de teste e confirme a inscrição com `/trigger mb_confirm set 1`.

[Como usar e recuperar uma pilha](COMANDOS.md#shared-vault-experimental) · [Por que o espelhamento de inventários ficou fora do ZIP](TESTES.md#inventários-compartilhados)

## Monte a sua partida

- **Com amigos** · Use `friends` para jogar numa área menor. A borda virtual encolhe a cada rodada.
- **Para gravar** · Use `quick_test` para acelerar a partida. O anfitrião pode pausar, retomar, excluir participantes e antecipar a rodada.
- **Com muitos jogadores** · Nos dois modos de inventário, você pode distribuir a troca em grupos com limite de 3 a 20 pessoas. Depois de escolher o preset, use `/function minecraft_but:config/groups`. O padrão é trocar todo mundo ao mesmo tempo.

[Configuração e presets](COMANDOS.md#configuração-e-presets) · [Escolher quem participa](COMANDOS.md#excluir-e-liberar-jogadores)

## Requisitos e capacidade

Use **Minecraft Java Edition 1.21.11** com o datapack no formato 94.1. Para jogar, você precisa de pelo menos duas pessoas e de um operador. O servidor deve ter vagas para jogadores e espectadores.

| Modo | Capacidade ajustável | Limite do preset `large_event` |
| --- | ---: | ---: |
| Position Swap | 2 a 500 | 300 |
| Inventory Swap | 2 a 500 | 50 |
| Random Laws | 2 a 500 | 500 |
| Random Inventory | 2 a 500 | 500 |
| Hot Potato | 2 a 500 | 500 |
| Linked Fate | 4 a 500, pares · treino com 2 | 500 |
| Shared Vault experimental | 4 a 500, pares · treino com 2 | 500 |

Os testes de carga usaram jogadores simulados. Para ver exemplos de partidas, medições e limites observados, consulte [Testes e resultados](TESTES.md).

*Capturas das versões 0.5.0 a 0.7.0 no Minecraft Java 1.21.11, com um jogador local e até três participantes simulados. Clique nas imagens para ampliar.*

**Vai publicar um vídeo?** Cite **Caesar Kairos** no vídeo ou na descrição. [Licença](LICENSE).
