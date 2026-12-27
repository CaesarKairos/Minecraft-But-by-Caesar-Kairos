# Minecraft, But... — by Caesar Kairos

**Minecraft Java Edition 1.21.11 · Datapack v0.6.0 · Survival multiplayer**

[**Baixar o datapack (.zip)**](dist/Minecraft-But-by-Caesar-Kairos.zip) · [Como jogar](#comece-em-três-passos) · [Comandos](#comandos-do-operador) · [Versões publicadas](https://github.com/CaesarKairos/Minecraft-But-by-Caesar-Kairos/releases)

**Um datapack, cinco desafios, sem mods no cliente.** O último sobrevivente vence. Em Random Laws, se a lei sorteada for **Não pule**, você tem cinco segundos para se adaptar. Depois, um único salto elimina você.

[![Random Laws anuncia a lei Não pule no centro da tela. A barra superior marca cinco segundos de tolerância.](assets/screenshots/17-lei-anuncio.png)](assets/screenshots/17-lei-anuncio.png)

*Capturas das versões 0.5.0 e 0.6.0 no Minecraft Java 1.21.11, com um jogador local e um participante simulado. Clique nas imagens para ampliá-las.*

| Modo | Comando de seleção | Desafio |
| --- | --- | --- |
| [Position Swap](#position-swap) | `/function minecraft_but:setgame/position_swap` | Troque de posição e orientação. |
| [Inventory Swap](#inventory-swap) | `/function minecraft_but:setgame/inventory_swap` | Receba os 41 slots de outro jogador. |
| [Random Laws](#random-laws) | `/function minecraft_but:setgame/random_laws` | Obedeça a uma das 50 leis. |
| [Random Inventory](#random-inventory) | `/function minecraft_but:setgame/random_inventory` | Perca seus itens e receba novas pilhas sorteadas. |
| [Hot Potato](#hot-potato) | `/function minecraft_but:setgame/hot_potato` | Passe a maldição antes que o tempo acabe. |

## Comece em três passos

1. Baixe o [ZIP](dist/Minecraft-But-by-Caesar-Kairos.zip) e coloque-o inteiro em `saves/<mundo>/datapacks/` ou `<pasta-do-mundo>/datapacks/` no servidor.
2. Com permissão de operador, execute `/reload` e `/function minecraft_but:menu`. Escolha um modo, selecione **quick_test** em Configurar e abra as inscrições.
3. Cada participante usa `/trigger mb_join set 1`. No **Random Inventory**, use `/trigger mb_confirm set 1` para aceitar a perda dos itens. Com pelo menos dois inscritos, o anfitrião executa `/function minecraft_but:start`.

Você pode instalar e consultar o menu sozinho. Para jogar, use LAN ou servidor Java vanilla. A capacidade configurável é **2 a 500**. Consulte os [requisitos e medições](#requisitos-e-medições) antes de organizar um evento.

**Crédito obrigatório em vídeos.** Ao publicar um vídeo com o datapack, cite **Caesar Kairos** no vídeo ou na descrição. Consulte a [licença](LICENSE).

<details>
<summary>Ver o menu e os botões de configuração</summary>

| Seleção do desafio | Configuração e presets |
| --- | --- |
| [![Menu principal com os cinco modos e os controles de partida](assets/screenshots/menu-v060.png)](assets/screenshots/menu-v060.png) | [![Menu com presets, borda, relógio surpresa e troca em grupos](assets/screenshots/config-v060.png)](assets/screenshots/config-v060.png) |

</details>

## Índice

- [Requisitos e medições](#requisitos-e-medições)
- [Qual modo escolher](#qual-modo-escolher)
- [Instalação e atualização](#instalação-e-atualização)
- [Primeira partida](#primeira-partida)
- [Comandos dos jogadores](#comandos-dos-jogadores)
- [Comandos do operador](#comandos-do-operador)
- [Excluir e liberar jogadores](#excluir-e-liberar-jogadores)
- [Configuração e presets](#configuração-e-presets)
- [Regras e fases](#regras-e-fases)
- [Recuperação e desinstalação](#recuperação-e-desinstalação)
- [Funções internas](#funções-internas)

## Requisitos e medições

Java Edition **1.21.11**, formato **94.1**. A hospedagem precisa comportar os jogadores e os espectadores. O limite `max-players` do servidor é independente da capacidade do datapack.

O servidor de testes vanilla, com Java 21, Windows 11, Core i3-1215U e 16 GB de RAM, executou os três modos originais com até 500 instâncias simuladas de jogador. As medições abaixo são da série de funções da v0.4.0, sem clientes conectados. Foram duas rodadas por modo de troca e um avanço de lei. **Não há homologação para 500 conexões reais.**

| Modo | Unidades da cadeia em 500 | Maior duração observada de uma rodada em 500 |
| --- | ---: | ---: |
| Position Swap | 20.601 | 224 ms |
| Inventory Swap, 41 slots cheios | 54.302 | 5.346 ms |
| Random Laws, avanço de lei | 674 | 32 ms |

Em outra execução, a troca de inventários levou até 14,96 s. Na série final, a lei de movimento atingiu 62 ms em um tick de fiscalização, acima dos 50 ms disponíveis a 20 TPS. Uma rodada com muitos jogadores pode suspender o processamento do servidor por vários segundos. No formato simultâneo, o Inventory Swap mantém a transferência no mesmo tick para evitar interações com inventários parcialmente alterados. Antes de um evento, teste seu mapa, hospedagem e número de jogadores. O limite padrão de comandos observado foi 65.536.

Na v0.6.0, o teste de 500 jogadores simulados mediu 4,32 s para 9 pilhas e 7,61 s para 36 pilhas no Random Inventory simultâneo. Em outro ensaio com 36 pilhas e grupos de 10, o grupo mais lento levou 1,40 s. O Hot Potato registrou 135 ms no tick de 100 transferências simultâneas e 369 ms no encerramento da rodada. A capacidade é configurável de 2 a 500. Esses tempos excedem os 50 ms de um tick a 20 TPS. Teste com o seu servidor antes de um evento.

## Qual modo escolher

| A cada rodada | Position Swap | Inventory Swap |
| --- | --- | --- |
| O que você recebe | A posição X, Y, Z e a orientação de outro jogador | Os 41 slots de outro jogador |
| O que você mantém | Seus itens e equipamentos | Sua posição e orientação |
| Comando de seleção | `/function minecraft_but:setgame/position_swap` | `/function minecraft_but:setgame/inventory_swap` |
| Estratégia | Prepare um destino perigoso e escape antes da troca | Prepare o que o próximo jogador vai receber e planeje como sobreviver com o que chegar |

Nos dois modos de troca, o datapack sorteia um ciclo entre os sobreviventes. Em dupla, A e B trocam entre si. Em trio, por exemplo, A recebe de B, B recebe de C e C recebe de A. Cada origem é usada uma vez. Vida, fome, experiência e efeitos pertencem ao próprio jogador.

### Position Swap

| Três segundos antes | Depois do teleporte |
| --- | --- |
| [![Contagem regressiva diante da parede azul, com espada de diamante](assets/screenshots/10-posicao-aviso.png)](assets/screenshots/10-posicao-aviso.png) | [![Rodada 1 diante da parede laranja, com a mesma espada](assets/screenshots/11-posicao-troca.png)](assets/screenshots/11-posicao-troca.png) |

O jogador saiu do piso de madeira e apareceu sobre tijolos de pedra, diante da parede laranja. A espada continuou na mão.

O datapack registra todas as posições antes do primeiro teleporte. Você pode chegar a um penhasco, à lava ou a uma armadilha. Dois jogadores no mesmo lugar podem continuar nas mesmas coordenadas. O Minecraft controla os efeitos do teleporte sobre montarias, voo, velocidade e queda.

### Inventory Swap

| Aviso de cinco segundos | Depois da troca |
| --- | --- |
| [![Espada de diamante na barra rápida e aviso para guardar o item do cursor](assets/screenshots/13-inventario-aviso.png)](assets/screenshots/13-inventario-aviso.png) | [![A mesma parede laranja, com 12 maçãs douradas na barra rápida e um escudo na mão secundária](assets/screenshots/15-inventario-troca.png)](assets/screenshots/15-inventario-troca.png) |

O jogador continuou diante da parede laranja. A espada deu lugar a **12 maçãs douradas** e um **escudo** apareceu na mão secundária.

A transferência inclui **9 slots da barra rápida, 27 do inventário, 4 de armadura e 1 da mão secundária**. Cada item vai para o slot correspondente. Um slot vazio também substitui o conteúdo anterior. A mão principal usa o slot selecionado da barra rápida.

O datapack lê `Inventory` e `equipment`, transfere os itens com seus componentes e confere o resultado. Quantidade, nome, dano, encantamentos e conteúdo de trouxas ou caixas de shulker acompanham o item. Baú do Ender, contêineres do mundo, cursor e grade de fabricação ficam fora da troca.

**A troca é surpresa.** Depois da preparação e a cada rodada, o datapack sorteia um intervalo de 1 a 5 minutos. A barra fica cheia até o aviso de 5 segundos. O operador pode alternar para o relógio fixo com `/function minecraft_but:config/surprise`. A troca manual com `swap_now` é imediata e sorteia o próximo intervalo após o sucesso.

Fechar telas é uma precaução. A troca acontece mesmo com a interface aberta. Um item no cursor ou na grade de fabricação pode ficar com o jogador e voltar ao inventário quando ele fechar a tela. Para evitar essa situação, guarde os itens e feche a interface ao receber o aviso. Itens depositados em baús ficam protegidos da troca. O intervalo surpresa reduz a oportunidade de guardar tudo no último instante, mas permite usar baús durante a partida.

### Inventory Swap e Random Inventory por grupos (opcional)

A troca simultânea é o padrão. Para alternar entre os dois formatos, use `/function minecraft_but:config/groups` antes do início. Para escolher o tamanho máximo do grupo, use `/function minecraft_but:config/set {key:"group_size",value:10}` com valores de 3 a 20. Aplique o preset antes de habilitar a opção.

O primeiro grupo é sorteado imediatamente. A cada 20 ticks, o jogo sorteia outro grupo entre os sobreviventes que ainda aguardam. A operação usa os itens presentes naquele momento. Quem espera pode movimentar itens, inclusive guardá-los em baús.

No **Inventory Swap**, cada grupo troca os 41 slots no mesmo tick. O jogo ajusta o tamanho para evitar um grupo de uma pessoa. Se uma saída deixar alguém sozinho, o inventário dessa pessoa é preservado.

No **Random Inventory**, cada participante recebe seus próprios itens sorteados quando chega sua vez. Com 21 jogadores e tamanho 10, os grupos têm 10, 10 e 1 pessoa. O último jogador também recebe itens. A confirmação individual continua obrigatória.

O relógio até a próxima rodada recomeça após o último grupo. A borda diminui uma vez. A pausa congela a espera e `swap_now` fica bloqueado durante a sequência. Parar a partida conserva as trocas já concluídas.

No teste de Inventory Swap da v0.5.0 com 500 jogadores simulados e inventários cheios, a maior pausa por grupo foi de 1.064 ms com grupos de 5, 308 ms com grupos de 10 e 400 ms com grupos de 20. Por isso, a opção começa com grupos de 10. Com 500 pessoas, o último grupo começa 49 segundos lógicos depois do primeiro. Os tempos variam com o servidor.

### Random Laws

| A tolerância acabou | Um salto decidiu a partida |
| --- | --- |
| [![Barra superior com Não pule e Lei ativa](assets/screenshots/18-lei-ativa.png)](assets/screenshots/18-lei-ativa.png) | [![Chat registra o pulo de Visitante, sua eliminação e a vitória de Captura](assets/screenshots/20-lei-chat.png)](assets/screenshots/20-lei-chat.png) |

Quando a barra mostrou **Lei ativa**, Visitante pulou. O chat registrou a infração e anunciou a vitória do sobrevivente.

Uma das 50 leis aparece ao fim da preparação. Ela vale para todos os sobreviventes. A cada intervalo fixo, o jogo sorteia outra lei entre as habilitadas. Com pelo menos duas opções, a lei anterior fica fora do próximo sorteio. Uma opção única se repete.

A tolerância padrão de **5 segundos** faz parte do intervalo de 60 segundos. A barra mostra a lei, a tolerância e o tempo até a próxima mudança. A borda só diminui ao concluir uma rodada. `swap_now` encerra a rodada e sorteia a próxima lei. A pausa suspende a fiscalização e a retomada reinicia a leitura das estatísticas.

As condições são verificadas a cada tick após a tolerância. Ações registradas durante a preparação, a pausa ou a tolerância ficam fora da avaliação. Uma condição contínua ainda presente após a tolerância conta como infração.

| ID | Lei | O que causa eliminação |
| --- | --- | --- |
| 1 | Não pule | Novo pulo registrado em `jump`. |
| 2 | Não corra | Movimento registrado em `sprint_one_cm`. |
| 3 | Não agache | Tempo agachado registrado em `sneak_time`. |
| 4 | Mão vazia | Qualquer item na mão principal. |
| 5 | Sem armadura | Uma peça equipada na cabeça, peito, pernas ou pés. |
| 6 | Não cause dano | Aumento de `damage_dealt`. Um clique sem dano fica fora da regra. |
| 7 | Não entre na água | Contato com água detectado por `is_in_water`. |
| 8 | Não fique parado | Posição idêntica por 100 ticks. Girar a câmera não reinicia o contador. |
| 9 | Não solte itens | Descarte registrado em `drop`. |
| 10 | Não saia do chão | Estado `is_on_ground` falso, inclusive em quedas. |
| 11 | Não abra baús | Abertura registrada em `open_chest`. |
| 12 | Segure um item | Mão principal vazia. |
| 13 | Não sofra dano | Aumento de `damage_taken`, inclusive ambiental. |
| 14 | Mão secundária vazia | Qualquer item na mão secundária. |
| 15 | Não pegue fogo | Estado `is_on_fire` verdadeiro. |
| 16 | Não caia | Distância registrada em `fall_one_cm`. |
| 17 | Não use bancadas | Interação registrada com uma bancada de trabalho. |
| 18 | Não use fornalhas | Interação registrada com uma fornalha comum. |
| 19 | Não nade | Distância registrada em `swim_one_cm`. |
| 20 | Não navegue em barcos | Distância registrada em `boat_one_cm`. |
| 21 | Não coma nem beba | Consumo registrado pelo avanço `consume_item`. |
| 22 | Não coloque blocos | Colocação registrada pelo avanço `placed_block`. |
| 23 | Mantenha distância | Outro sobrevivente a até 3 blocos, inclusive na mesma posição. |
| 24 | Não fique sozinho | Nenhum outro sobrevivente a até 12 blocos. |
| 25 | Não olhe para baixo | Inclinação de pelo menos 45° para baixo. |
| 26 | Não olhe para cima | Inclinação de pelo menos 45° para cima. |
| 27 | Não vire a câmera | Qualquer mudança de orientação após a tolerância. |
| 28 | Não troque de slot | Mudança do slot selecionado após a tolerância. |
| 29 | Alterne o slot a cada 5 s | Permanecer por 100 ticks no mesmo slot. |
| 30 | Não selecione o primeiro slot | Selecionar o primeiro slot da barra. |
| 31 | Só os três slots centrais | Selecionar um slot fora das posições 4, 5 e 6. |
| 32 | Sem escudo nas mãos | Escudo em qualquer mão. |
| 33 | Não segure espadas | Espada na mão principal. |
| 34 | Não segure machados | Machado na mão principal. |
| 35 | Não segure picaretas | Picareta na mão principal. |
| 36 | Não segure arcos | Arco na mão principal. |
| 37 | Não segure comida | Item com componente de alimento na mão principal. |
| 38 | Não segure blocos de construção | Tábuas, troncos, terra, areia, cascalho, pedra, pedregulho ou ardósia na mão principal. |
| 39 | Segure só um por vez | Pilha com pelo menos dois itens na mão principal. |
| 40 | Deixe espaço na barra | Todos os nove slots da barra ocupados. |
| 41 | Mantenha mais de 3 corações | Vida de 3 corações ou menos. |
| 42 | Mantenha a fome acima de 6 | Alimentação de 6 pontos ou menos. |
| 43 | Fique abaixo de Y 128 | Y igual ou superior a 128. |
| 44 | Não desça de Y 0 | Y inferior a zero. |
| 45 | Evite a borda | Entrar nos últimos 8 blocos da área da partida ou ultrapassar o limite. |
| 46 | Não pise na grama | Bloco de grama logo abaixo dos pés. |
| 47 | Não pise em pedra | Pedra logo abaixo dos pés. |
| 48 | Não pise em madeira | Tábuas ou troncos logo abaixo dos pés. |
| 49 | Sem teto baixo | Bloco a dois metros acima dos pés. |
| 50 | Fique sob um bloco | Ar a dois metros acima dos pés. |

### Random Inventory

| Aviso de substituição | Nove pilhas sorteadas |
| --- | --- |
| [![Espada, maçãs e madeira na barra, escudo e aviso de cinco segundos](assets/screenshots/random-inventory-warning.png)](assets/screenshots/random-inventory-warning.png) | [![Novos itens na mesma posição, com flores silvestres na mão e nove slots preenchidos](assets/screenshots/random-inventory-result.png)](assets/screenshots/random-inventory-result.png) |

[Ver os slots após a rodada](assets/screenshots/random-inventory-slots.png). A captura mostra um sorteio real do cliente local. Cada pessoa recebe sua própria seleção, com possibilidade de repetição.

**Os itens originais são removidos.** Use um mundo novo ou faça backup. Cada participante deve aceitar com `/trigger mb_confirm set 1`. O comando administrativo `admin/add` não substitui essa confirmação. Para mudar de modo, encerre as inscrições com `stop` e abra outra sessão.

Depois da preparação, o primeiro intervalo completo começa. No padrão, a primeira substituição acontece aos 360 segundos. O jogo ocupa de 1 a 36 slots, começando pela barra rápida. O padrão é **9 pilhas de uma unidade**. A armadura, a mão secundária e os demais slots ficam vazios. Posição, vida, fome, XP, efeitos e slot selecionado são preservados. Itens guardados em baús, no baú do Ender ou descartados no mundo ficam fora da substituição. O cursor e a grade de fabricação também ficam fora. Feche as telas antes da troca para evitar cliques concorrentes. Parar a partida não recupera os itens antigos.

O registro de itens da versão 1.21.11 contém 1.505 entradas. O datapack exclui apenas `minecraft:air`, a única pilha vazia. O catálogo completo tem **1.504 IDs** com a mesma probabilidade por sorteio. O filtro opcional reduz o total para **1.400** e exclui ovos de criaturas e itens técnicos como barreiras, blocos de comando e blocos de estrutura. A lista está em [tools/catalog.py](tools/catalog.py). O filtro não garante que um item seja obtível em Survival. A posse de um bloco de comando não concede permissões de operador.

```mcfunction
/function minecraft_but:config/set {key:"stacks",value:18}
/function minecraft_but:config/random_count
/function minecraft_but:config/set {key:"amount",value:8}
/function minecraft_but:config/filter
```

Os dois comandos sem argumentos alternam suas opções. Com quantidade aleatória ligada, cada pilha recebe de 1 ao limite escolhido, respeitando o máximo do item. A substituição usa `/loot replace` em todos os slots principais após validar a tabela e registrar o inventário de cada participante. Uma falha interrompe a rodada e preserva o registro para inspeção.

### Hot Potato

| Portador | Transferência | Eliminação |
| --- | --- | --- |
| [![Aviso de portador e cronômetro do Hot Potato](assets/screenshots/hot-potato-carrier.png)](assets/screenshots/hot-potato-carrier.png) | [![Você passou, com chamas acima do novo portador](assets/screenshots/hot-potato-transfer.png)](assets/screenshots/hot-potato-transfer.png) | [![Efeito visual e chat com eliminação de Visitante e vitória de Captura](assets/screenshots/hot-potato-elimination.png)](assets/screenshots/hot-potato-elimination.png) |

A primeira rodada começa ao fim da preparação. O jogo sorteia **20% dos vivos**, arredondando para cima e mantendo pelo menos uma pessoa livre. Em dupla, há um portador. Com 500 vivos, são 100. As [partículas de fogo](assets/screenshots/hot-potato-signal.png) identificam o portador. A barra mostra o tempo restante e o aviso individual indica quem está seguro.

A cada dois ticks, um portador sem espera passa a maldição ao sobrevivente elegível mais próximo em até **2 blocos**. A distância é tridimensional e paredes podem permitir a passagem. Os dois envolvidos ficam bloqueados por **3 segundos**. A pausa congela essa espera. A maldição não é um item e a explosão é visual, sem destruir blocos.

**`swap_now` elimina os portadores imediatamente.** Ao zerar o relógio, todos os portadores são eliminados antes de decidir o resultado. Com dois ou mais sobreviventes, a borda diminui e começa outro sorteio. Se todos os portadores saírem, a rodada termina sem outra eliminação. Se todos os sobreviventes estiverem amaldiçoados, o jogo libera um deles por sorteio.

```mcfunction
/function minecraft_but:config/set {key:"percent",value:20}
/function minecraft_but:config/set {key:"reach",value:2}
/function minecraft_but:config/set {key:"cooldown",value:3}
```

## Instalação e atualização

Use **Java Edition 1.21.11** com formato de datapack 94.1. A partida exige de 2 a 500 pessoas e permite uma sessão por mundo. O anfitrião precisa de permissão para executar funções. Os demais jogadores usam `/trigger`.

1. Baixe o [ZIP da v0.6.0](dist/Minecraft-But-by-Caesar-Kairos.zip).
2. Em um mundo novo, importe o ZIP pela tela de datapacks e habilite-o. Em um mundo existente, faça um backup e copie o ZIP inteiro para `saves/<mundo>/datapacks/`. No servidor vanilla, use `<pasta-do-mundo>/datapacks/`.
3. Para jogar em LAN, abra o mundo para a rede local. No mundo ou no servidor, execute os comandos abaixo.

```mcfunction
/reload
/datapack list
/function minecraft_but:version
/function minecraft_but:menu
```

`/reload` recarrega os datapacks. `/datapack list` mostra os pacotes habilitados e disponíveis. `version` confirma a versão instalada. `menu` abre os controles clicáveis. A instalação deixa a partida inativa.

**Atualização.** Encerre a partida, faça um backup e substitua o ZIP. As versões anteriores à v0.2.1 podiam apagar armaduras e itens da mão secundária no Inventory Swap. Mantenha apenas uma versão instalada.

## Primeira partida

Selecione **uma** destas funções ou use o botão correspondente no menu.

```mcfunction
/function minecraft_but:setgame/position_swap
/function minecraft_but:setgame/inventory_swap
/function minecraft_but:setgame/random_laws
/function minecraft_but:setgame/random_inventory
/function minecraft_but:setgame/hot_potato
```

Todos os participantes precisam estar vivos, em **Survival**, no **Overworld** e sem equipe. O anfitrião pode administrar de fora da partida.

1. Abra `/function minecraft_but:menu` e clique em um dos cinco modos. Para escolher pelo chat, use um dos comandos de seleção da tabela acima.
2. Para testar rapidamente, use o preset rápido. O centro será o local do anfitrião. Abra as inscrições.

```mcfunction
/function minecraft_but:config/preset/quick_test
/function minecraft_but:config/set_center
/function minecraft_but:open
```

3. Cada pessoa que vai participar, inclusive o anfitrião se quiser jogar, executa `/trigger mb_join set 1` ou, no Random Inventory, `/trigger mb_confirm set 1`.
4. O operador confere o número de inscritos e inicia.

```mcfunction
/function minecraft_but:status
/function minecraft_but:start
```

Com o preset rápido, são 15 segundos de preparação. A primeira troca ocorre aos 30 segundos no Position Swap ou entre 25 e 35 segundos no Inventory Swap surpresa. No Random Laws, a primeira lei aparece aos 15 segundos e muda aos 30. Para experimentar outro modo, encerre com `/function minecraft_but:stop`, selecione o novo modo, abra as inscrições novamente e repita os passos 3 e 4. No Random Inventory, a primeira substituição ocorre aos 30 segundos. No Hot Potato, o primeiro sorteio ocorre aos 15 segundos e a maldição explode aos 30. O preset e o centro continuam selecionados.

## Comandos dos jogadores

Os comandos abaixo dispensam OP. Use o valor `1`. O atalho `/trigger mb_join` equivale a `/trigger mb_join set 1` quando o comando está habilitado.

| Comando | Quando usar | Resultado |
| --- | --- | --- |
| `/trigger mb_confirm set 1` | Inscrições de Random Inventory | Confirma a remoção dos itens e entra na partida. |
| `/trigger mb_join set 1` | Inscrições dos outros quatro modos | Entra na lista de participantes se houver vaga e você cumprir os requisitos. |
| `/trigger mb_leave set 1` | Inscrições, preparação, jogo ou pausa | Sai da sessão. Durante o jogo, deixa de contar como sobrevivente. Se estiver assistindo, volta ao Survival. |
| `/trigger mb_watch set 1` | Preparação, jogo ou pausa | Entra como espectador. Exige Survival, Overworld, ausência de equipe e de exclusão na sessão. |

Se o jogo disser que o trigger está indisponível, confira a fase, sua inscrição e se o operador excluiu você. Aguarde um tick depois de abrir as inscrições ou liberar um jogador.

## Comandos do operador

As funções abaixo exigem permissão para usar `/function`. **Todos** significa que o comando funciona com qualquer um dos cinco modos. Os números de fase aparecem em `status` e estão explicados em [Regras e fases](#regras-e-fases).

| Comando | Modo | Fase | O que faz |
| --- | --- | --- | --- |
| `/function minecraft_but:menu` | Todos | Todas | Mostra os botões de seleção, inscrições, início, pausa, retomada, troca, parada, configuração e ajuda. |
| `/function minecraft_but:help` | Todos | Todas | Mostra os códigos das fases, os triggers e a sintaxe de exclusão e liberação. |
| `/function minecraft_but:version` | Todos | Todas | Mostra o nome, a versão do datapack e a edição do Minecraft. |
| `/function minecraft_but:status` | Todos | Todas | Mostra modo, fase, inscritos ou sobreviventes, rodadas, diâmetro, configurações e centro. |
| `/function minecraft_but:setgame/position_swap` | Position Swap | 0 ou 1 | Seleciona a troca de posições e orientação. |
| `/function minecraft_but:setgame/inventory_swap` | Inventory Swap | 0 ou 1 | Seleciona a troca de inventários e equipamentos. |
| `/function minecraft_but:setgame/random_laws` | Random Laws | 0 ou 1 | Seleciona o desafio de leis. |
| `/function minecraft_but:setgame/random_inventory` | Random Inventory | 0 | Seleciona a substituição destrutiva e exibe o aviso. |
| `/function minecraft_but:setgame/hot_potato` | Hot Potato | 0 ou 1 | Seleciona o desafio da maldição. |
| `/function minecraft_but:open` | Todos | 0 | Abre uma sessão de inscrições com o modo escolhido. |
| `/function minecraft_but:start` | Todos | 1 | Valida os inscritos, define a área, aplica a distribuição inicial se habilitada e inicia a preparação. |
| `/function minecraft_but:pause` | Todos | 2 ou 3 | Suspende o relógio, as trocas e o dano da borda. O mundo continua ativo. |
| `/function minecraft_but:resume` | Todos | 4 | Retoma a preparação ou o jogo com o tempo restante. |
| `/function minecraft_but:swap_now` | Todos | 3 | Executa a rodada do modo selecionado. Em Hot Potato, elimina os portadores imediatamente. Após sucesso, conta a rodada, reduz a borda se ativa e reinicia o intervalo. |
| `/function minecraft_but:stop` | Todos | 1 a 4 | Encerra a sessão, remove a interface e restaura os espectadores do desafio. Os itens e as consequências da partida permanecem. |
| `/function minecraft_but:admin/add` | Exceto Random Inventory | 1 | Inscreve o jogador que executa a função, exceto em Random Inventory, que exige confirmação pessoal. |
| `/function minecraft_but:admin/remove` | Todos | 1 | Remove a inscrição do jogador que executa a função. Ele pode entrar novamente. |
| `/function minecraft_but:exclude` | Todos | 1 a 4 | Retira o jogador da sessão e bloqueia sua adesão até a liberação ou o fim da partida. |
| `/function minecraft_but:include` | Todos | 1 a 4 | Remove o bloqueio. O jogador precisa solicitar a adesão. |
| `/function minecraft_but:admin/resolve` | Todos | 6 | Descarta o registro de recuperação e encerra a sessão. Use apenas após conferir os dados. |
| `/function minecraft_but:uninstall` | Todos | 0 | Remove os recursos do desafio. Retire o ZIP antes do próximo recarregamento. |

## Excluir e liberar jogadores

Use `/execute as <alvo> run function minecraft_but:<função>` para executar uma função em nome de um jogador online. Substitua o alvo pelo nome ou por um seletor. `@s` é quem executa o comando, `@a` seleciona todos os jogadores online e `@p` seleciona o mais próximo de quem executa.

```mcfunction
/execute as Alex run function minecraft_but:admin/add
/execute as Alex run function minecraft_but:admin/remove
/execute as Alex run function minecraft_but:exclude
/execute as @s run function minecraft_but:exclude
/execute as @a[tag=convidados] run function minecraft_but:exclude
/execute as Alex run function minecraft_but:include
```

Para excluir a si mesmo, também basta `/function minecraft_but:exclude`. O seletor `@a[tag=convidados]` usa uma tag que você já atribuiu aos jogadores. Usar `@a` sem filtro exclui todos e pode encerrar a partida em empate.

**Quando usar cada opção**

- `admin/remove` cancela uma inscrição e permite que a pessoa entre novamente.
- `exclude` impede novas inscrições e a entrada como espectador naquela sessão, inclusive após reconexão. O jogador fica fora das trocas, da borda, da equipe e da contagem de sobreviventes. Se restar só um, ele vence no próximo tick.
- `include` libera a pessoa. Durante as inscrições ela pode usar `mb_join`. Depois do início, só pode assistir com `mb_watch`. A próxima sessão começa sem as exclusões anteriores.

## Configuração e presets

As configurações gerais valem para os cinco modos. As leis e o relógio surpresa têm opções próprias. Altere os valores antes de iniciar, nas fases 0 ou 1. Os menus de consulta ficam disponíveis em qualquer fase.

| Comando | O que faz |
| --- | --- |
| `/function minecraft_but:config/menu` | Mostra os valores e botões para presets, centro e opções. |
| `/function minecraft_but:config/show` | Mostra os valores atuais e as coordenadas X/Z do centro. |
| `/function minecraft_but:config/preset/default` | Restaura a configuração padrão. |
| `/function minecraft_but:config/preset/large_event` | Define diâmetro 6.000 e distribuição inicial com separação de 32 blocos. Use em área preparada. |
| `/function minecraft_but:config/preset/friends` | Usa os tempos padrão com uma área menor. |
| `/function minecraft_but:config/preset/quick_test` | Encurta os tempos e reduz a área para testar rapidamente. |
| `/function minecraft_but:config/pvp` | Alterna a permissão de PvP direto entre participantes após a preparação. |
| `/function minecraft_but:config/border` | Alterna o dano e a redução da borda virtual. |
| `/function minecraft_but:config/spread` | Alterna a distribuição inicial dos participantes pelo terreno. |
| `/function minecraft_but:config/sound` | Alterna o som do aviso de troca. |
| `/function minecraft_but:config/surprise` | Apenas Inventory Swap. Alterna entre sorteio oculto com aviso de 5 s e intervalo fixo com aviso configurável. |
| `/function minecraft_but:config/laws` | Abre o menu de leis. 1 indica habilitada e 0 indica desabilitada. |
| `/function minecraft_but:config/laws/page/1` até `/function minecraft_but:config/laws/page/5` | Mostram as páginas de dez leis cada. |
| `/function minecraft_but:config/laws/all` | Habilita as 50 leis. |
| `/function minecraft_but:config/groups` | Alterna o processamento em grupos no Inventory Swap e no Random Inventory. |
| `/function minecraft_but:config/set {key:"group_size",value:10}` | Ajusta o tamanho máximo do grupo entre 3 e 20. |
| `/function minecraft_but:config/random_inventory` | Mostra atalhos para pilhas e quantidade. |
| `/function minecraft_but:config/random_count` | Alterna quantidades aleatórias. |
| `/function minecraft_but:config/filter` | Alterna o catálogo completo e o filtrado. |
| `/function minecraft_but:config/hot_potato` | Mostra atalhos para percentual, alcance e espera. |
| `/function minecraft_but:config/set_center` | Usa o X/Z do jogador que executa a função no Overworld. |
| `/function minecraft_but:config/coordinates {x:120,z:-40}` | Define o centro por coordenadas inteiras. Cada eixo aceita de −29.980.000 a 29.980.000. |
| `/function minecraft_but:config/set {key:"interval",value:45}` | Altera uma opção numérica. Neste exemplo, o intervalo passa a 45 segundos. |

### Leis individuais

Antes da partida, clique em uma lei no menu ou execute a função correspondente. Cada chamada alterna a opção. Mantenha pelo menos uma habilitada. A seleção é preservada ao trocar de preset.

| Comando | Lei |
| --- | --- |
| `/function minecraft_but:config/laws/jump` | Não pule |
| `/function minecraft_but:config/laws/sprint` | Não corra |
| `/function minecraft_but:config/laws/crouch` | Não agache |
| `/function minecraft_but:config/laws/empty_hand` | Mão vazia |
| `/function minecraft_but:config/laws/no_armor` | Sem armadura |
| `/function minecraft_but:config/laws/no_damage` | Não cause dano |
| `/function minecraft_but:config/laws/dry` | Não entre na água |
| `/function minecraft_but:config/laws/move` | Não fique parado |
| `/function minecraft_but:config/laws/drop` | Não solte itens |
| `/function minecraft_but:config/laws/ground` | Não saia do chão |
| `/function minecraft_but:config/laws/chest` | Não abra baús |
| `/function minecraft_but:config/laws/hold` | Segure um item |
| `/function minecraft_but:config/laws/hurt` | Não sofra dano |
| `/function minecraft_but:config/laws/offhand` | Mão secundária vazia |
| `/function minecraft_but:config/laws/fire` | Não pegue fogo |
| `/function minecraft_but:config/laws/fall` | Não caia |
| `/function minecraft_but:config/laws/crafting` | Não use bancadas |
| `/function minecraft_but:config/laws/furnace` | Não use fornalhas |
| `/function minecraft_but:config/laws/swim` | Não nade |
| `/function minecraft_but:config/laws/boat` | Não navegue em barcos |
| `/function minecraft_but:config/laws/consume` | Não coma nem beba |
| `/function minecraft_but:config/laws/place` | Não coloque blocos |
| `/function minecraft_but:config/laws/near` | Mantenha distância |
| `/function minecraft_but:config/laws/alone` | Não fique sozinho |
| `/function minecraft_but:config/laws/look_down` | Não olhe para baixo |
| `/function minecraft_but:config/laws/look_up` | Não olhe para cima |
| `/function minecraft_but:config/laws/turn` | Não vire a câmera |
| `/function minecraft_but:config/laws/slot_lock` | Não troque de slot |
| `/function minecraft_but:config/laws/slot_move` | Alterne o slot a cada 5 s |
| `/function minecraft_but:config/laws/first_slot` | Não selecione o primeiro slot |
| `/function minecraft_but:config/laws/center_slot` | Só os três slots centrais |
| `/function minecraft_but:config/laws/shield` | Sem escudo nas mãos |
| `/function minecraft_but:config/laws/sword` | Não segure espadas |
| `/function minecraft_but:config/laws/axe` | Não segure machados |
| `/function minecraft_but:config/laws/pickaxe` | Não segure picaretas |
| `/function minecraft_but:config/laws/bow` | Não segure arcos |
| `/function minecraft_but:config/laws/food` | Não segure comida |
| `/function minecraft_but:config/laws/blocks` | Não segure blocos de construção |
| `/function minecraft_but:config/laws/stack` | Segure só um por vez |
| `/function minecraft_but:config/laws/free_slot` | Deixe espaço na barra |
| `/function minecraft_but:config/laws/health` | Mantenha mais de 3 corações |
| `/function minecraft_but:config/laws/hunger` | Mantenha a fome acima de 6 |
| `/function minecraft_but:config/laws/height` | Fique abaixo de Y 128 |
| `/function minecraft_but:config/laws/depth` | Não desça de Y 0 |
| `/function minecraft_but:config/laws/edge` | Evite a borda |
| `/function minecraft_but:config/laws/grass` | Não pise na grama |
| `/function minecraft_but:config/laws/stone` | Não pise em pedra |
| `/function minecraft_but:config/laws/wood` | Não pise em madeira |
| `/function minecraft_but:config/laws/sky` | Sem teto baixo |
| `/function minecraft_but:config/laws/roof` | Fique sob um bloco |

### Valores dos presets com relógio fixo

| Preset | Preparação | Intervalo | Primeira troca | Aviso | Diâmetro inicial | Redução por rodada | Diâmetro mínimo |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `default` | 300 s | 60 s | 360 s | 10 s | 1.200 | 50 | 50 |
| `large_event` | 300 s | 60 s | 360 s | 10 s | 6.000 | 100 | 256 |
| `friends` | 300 s | 60 s | 360 s | 10 s | 256 | 20 | 32 |
| `quick_test` | 15 s | 15 s | 30 s | 10 s | 128 | 8 | 32 |

Os quatro presets desligam os grupos, restauram o tamanho 10 e definem `pvp=1`, `border=1`, `sound=1`, `surprise=1` e tolerância de 5 s. Só `large_event` ativa a distribuição inicial por padrão. Aplicar um preset substitui os ajustes individuais e preserva o centro e o modo. Em opções de ligar e desligar, **1** significa ligado e **0** desligado. Cada chamada alterna o valor.

**Capacidade.** O padrão é 500. Para um evento, escolha o modo antes de aplicar `large_event`. Esse preset sugere 300 no Position Swap, 50 no Inventory Swap e 500 no Random Laws. O operador pode substituir qualquer sugestão usando `config/set` com `capacity` entre 2 e 500. A escolha considera o custo medido da rodada, especialmente ao transferir inventários completos.

No Inventory Swap com surpresa ligada, `default`, `large_event` e `friends` sorteiam 60 a 300 segundos por rodada. `quick_test` sorteia 10 a 20 segundos. O aviso é sempre de 5 segundos. Os ajustes `interval` e `warning` valem para Position Swap, Random Laws e Inventory Swap com surpresa desligada.

### Todos os ajustes numéricos

Use números inteiros. O datapack valida cada mudança contra a configuração atual. Para reduzir o intervalo para 8 segundos, primeiro ajuste o aviso e a tolerância para valores inferiores a 8.

| Comando de exemplo | Efeito e valores aceitos |
| --- | --- |
| `/function minecraft_but:config/set {key:"prep",value:120}` | Preparação em segundos, de 1 a 86.400. |
| `/function minecraft_but:config/set {key:"interval",value:45}` | Segundos entre trocas, de 5 a 86.400. Precisa superar o aviso. |
| `/function minecraft_but:config/set {key:"warning",value:5}` | Antecedência do aviso em segundos, de 4 até o intervalo menos 1. |
| `/function minecraft_but:config/set {key:"initial",value:600}` | Diâmetro inicial em blocos, de 32 a 30.000. Precisa ser pelo menos igual ao mínimo e à redução. |
| `/function minecraft_but:config/set {key:"step",value:25}` | Redução por rodada em blocos, de 1 até o diâmetro inicial. |
| `/function minecraft_but:config/set {key:"minimum",value:64}` | Diâmetro mínimo em blocos, de 32 até o diâmetro inicial. |
| `/function minecraft_but:config/set {key:"grace",value:5}` | Tolerância de Random Laws em segundos. De 1 até o intervalo menos 1. |
| `/function minecraft_but:config/set {key:"spacing",value:16}` | Distância mínima da distribuição inicial, de 1 a 128 blocos. |
| `/function minecraft_but:config/set {key:"stacks",value:9}` | Random Inventory, 1 a 36 pilhas. |
| `/function minecraft_but:config/set {key:"amount",value:16}` | Limite da quantidade aleatória, 1 a 16. |
| `/function minecraft_but:config/set {key:"percent",value:20}` | Hot Potato, 1 a 99% dos vivos. |
| `/function minecraft_but:config/set {key:"reach",value:2}` | Alcance de 1 a 8 blocos. |
| `/function minecraft_but:config/set {key:"cooldown",value:3}` | Espera de 1 a 30 segundos, inferior ao intervalo. |
| `/function minecraft_but:config/set {key:"capacity",value:6}` | Limite de participantes, de 2 a 500. Se houver inscritos demais, remova o excesso antes de iniciar. |

### Centro, distribuição e borda

Na primeira partida, se ninguém definiu um centro, `start` usa o local do anfitrião no Overworld. Ao iniciar pelo console, defina as coordenadas antes. O centro fica salvo para as próximas partidas.

Com `spread=0`, todos começam onde estão. Com `spread=1`, o Minecraft usa `spreadplayers` no início, com separação configurável de 8 blocos por padrão ou 32 no `large_event` e alcance igual à metade do diâmetro inicial. Essa opção também move os jogadores no início do Inventory Swap. Se a distribuição falhar, confira o terreno e aumente a área.

A borda é um quadrado virtual em torno do centro. O datapack compara os blocos X/Z de cada sobrevivente com metade do diâmetro, arredondada para baixo. Fora da área, aplica um ponto de dano por segundo lógico. A borda encolhe após cada troca bem-sucedida até o mínimo. A borda global do mundo permanece intacta.

## Regras e fases

| Código | Fase | O que acontece |
| --- | --- | --- |
| 0 | Livre | Escolha um modo, configure e abra as inscrições. |
| 1 | Inscrições | Jogadores entram e saem. O operador ainda pode trocar o modo. |
| 2 | Preparação | Os inscritos podem explorar, coletar itens e preparar armadilhas. A equipe `mb_game` bloqueia PvP direto entre eles. |
| 3 | Jogo | O relógio conta até a próxima troca. O PvP entre participantes segue a opção `pvp` e as regras do servidor. |
| 4 | Pausa | O relógio, as trocas e o dano da borda param. Mobs, quedas, fome e eliminações continuam. |
| 5 | Encerramento | O datapack limpa a sessão e retorna ao estado livre. |
| 6 | Transferência ou recuperação | Estado transitório da rodada. Se persistir, consulte a recuperação antes de continuar. |

O relógio usa 20 ticks por segundo lógico. Com TPS baixo, a espera real aumenta. Nos modos de troca, a primeira troca ocorre após **preparação + intervalo**. No relógio fixo, a barra superior mostra a contagem regressiva. No modo surpresa, ela só revela o tempo nos últimos 5 segundos. A barra de ação mostra sobreviventes, rodada e modo. O aviso é seguido da contagem 3, 2, 1. Em Random Laws, a primeira lei começa imediatamente após a preparação e cada rodada dura um intervalo.

Morte, desconexão, saída voluntária, mudança de dimensão ou perda da condição de participante ativo retiram o jogador da disputa. Mortes durante a preparação também contam. O bloqueio de PvP direto deixa possíveis danos indiretos, armadilhas e ataques de mobs. Após o respawn, o eliminado passa a espectador. Um sobrevivente vence. Se restarem zero, há empate.

O fim da partida devolve os espectadores do desafio ao Survival. Quem estiver offline recebe a restauração ao retornar com o datapack instalado. Os demais jogadores do mundo ficam fora das rodadas.

## Recuperação e desinstalação

### Se o estado 6 persistir

Se o limite de comandos for insuficiente ou algum chunk não estiver carregado, a rodada pode parar antes de escrever. Em outros casos, uma troca pode ter sido aplicada parcialmente. Suspenda as ações dos jogadores, faça uma cópia do mundo e consulte o registro. Substitua Alex pelo nome de cada participante.

```mcfunction
/data get storage minecraft_but:round record
/scoreboard players get Alex mb_id
/data get entity Alex Pos
/data get entity Alex Rotation
/data get entity Alex Inventory
/data get entity Alex equipment
```

Quando o registro estiver disponível, ele identifica a sessão, a rodada e os jogadores por `pN`, onde N é o valor de `mb_id`. Em Random Inventory, o registro contém os itens anteriores, sem doador. O campo `writing` indica que a escrita foi iniciada. Nos modos de troca, `donor` indica a origem prevista. Compare a posição e a orientação no Position Swap ou os itens e equipamentos no Inventory Swap. Evite distribuir cópias dos itens salvos. Se o resultado for incerto, restaure um backup completo.

**Somente depois de confirmar a integridade**, use `/function minecraft_but:admin/resolve`. A função descarta o registro e encerra a sessão. Ela não desfaz a troca.

### Remover o datapack

1. Encerre a partida com `/function minecraft_but:stop` se estiver nas fases 1 a 4. Em recuperação, siga o procedimento acima.
2. Aguarde todos os antigos participantes retornarem e recuperarem o modo de jogo.
3. Em estado 0, execute `/function minecraft_but:uninstall`.
4. Retire o ZIP de `datapacks/` e execute `/reload`. Confirme com `/datapack list`.

## Funções internas

A v0.6.0 acrescenta `core/upgrade6` para migrar as configurações. Em `modes/random_inventory/`, as funções `join`, `round`, `snapshot`, `save` e `commit` confirmam a adesão, validam a rodada, guardam os dados e aplicam o sorteio. Em `modes/hot_potato/`, `draw` e `select` sorteiam os portadores, `tick`, `scan`, `near` e `pass` controlam as transferências, `signal` e `ui` exibem o estado, `disarm` libera um portador quando necessário e `explode`, `eliminate` e `clear` encerram a rodada ou limpam a sessão.

<details>
<summary>Referência técnica das funções automáticas da v0.6.0</summary>

Os nomes abaixo são caminhos no namespace `minecraft_but`. O motor chama essas funções com o contexto da sessão, do jogador ou de uma macro. Para jogar, use os comandos públicos acima. Executar funções internas diretamente pode alterar a partida ou os itens.

| Função | Responsabilidade |
| --- | --- |
| `load` | Verifica a instalação e a recuperação ao carregar o pack. |
| `init` | Cria placares, equipe, barra e configuração inicial. |
| `tick` | Atualiza a sessão e restaura jogadores de sessões antigas. |
| `core/exclusions` | Inicializa o placar de exclusões. |
| `core/surprise_init` | Inicializa a opção de surpresa ao instalar ou atualizar o pack. |
| `core/lobby` | Processa inscrições e saídas antes do início. |
| `core/join` | Valida e registra um participante. |
| `core/restore` | Retira as marcas da sessão e restaura o jogador. |
| `core/spread` | Prepara os argumentos da distribuição inicial. |
| `core/spread_at` | Executa a distribuição com as coordenadas escolhidas. |
| `core/activate` | Atribui ID e inicializa os contadores de morte e saída. |
| `core/game` | Processa eliminações, espectadores, resultado e relógio. |
| `core/watch` | Registra um espectador voluntário. |
| `core/lose` | Marca um jogador como eliminado. |
| `core/result` | Anuncia vitória ou empate, duração e rodadas. |
| `core/end` | Encerra a sessão e limpa os recursos da partida. |
| `core/border` | Calcula a distância do centro e aplica dano fora da área. |
| `core/clock/init` | Inicializa o contador e a barra superior. |
| `core/clock/interval` | Escolhe o relógio fixo ou o sorteio de intervalo para a rodada. |
| `core/clock/tick` | Avança um tick lógico. |
| `core/clock/second` | Atualiza o segundo, os avisos, a borda e a fase. |
| `core/clock/active` | Inicia o jogo e o primeiro intervalo. |
| `core/clock/warn` | Envia o aviso e o som opcional. |
| `core/clock/ui` | Atualiza o relógio e a barra de ação. |
| `core/clock/pad_minutes` | Acrescenta zero aos minutos de um dígito. |
| `core/clock/pad_seconds` | Acrescenta zero aos segundos de um dígito. |
| `core/clock/prep` | Exibe o tempo de preparação. |
| `core/clock/run` | Exibe o tempo até a troca. |
| `core/distance` | Mede a distância ao centro para a borda e a lei de distância. |
| `core/round/transfer` | Processa a transferência de uma rodada ou grupo. |
| `core/round/start` | Valida sobreviventes, organiza a troca e finaliza a rodada. |
| `core/round/pair` | Liga um integrante ao anterior na ordem sorteada. |
| `core/round/finish` | Conta a rodada, reduz a borda e reinicia o relógio. |
| `core/round/snapshot` | Prepara os IDs do destinatário e da origem. |
| `core/round/save` | Registra a identidade e chama a captura do modo. |
| `core/round/commit` | Executa o teleporte da posição capturada. |
| `core/round/fail` | Interrompe a rodada e mantém o registro de recuperação. |
| `modes/position_swap/save` | Captura coordenadas e orientação. |
| `modes/position_swap/validate` | Confere a sintaxe e a disponibilidade de cada destino antes do primeiro teleporte. |
| `modes/position_swap/commit` | Busca o destino e registra o sucesso do teleporte. |
| `modes/position_swap/teleport` | Teleporta o jogador para o destino capturado. |
| `modes/inventory_swap/save` | Captura inventário e equipamentos. |
| `modes/inventory_swap/surprise` | Sorteia o intervalo e oculta o tempo até o aviso. |
| `modes/inventory_swap/prepare` | Cria e verifica o intermediário temporário para fechar o ciclo. |
| `modes/inventory_swap/commit` | Seleciona a origem, executa a cópia e confere o resultado. |
| `modes/inventory_swap/rotate` | Percorre os participantes em ordem inversa. |
| `modes/inventory_swap/step` | Calcula os índices da próxima transferência. |
| `modes/inventory_swap/select` | Identifica o doador e o destinatário. |
| `modes/inventory_swap/copy` | Copia os 41 slots diretamente do doador. |
| `modes/inventory_swap/close` | Usa o snapshot da última origem e confere o buffer antes de cada escrita. |
| `modes/inventory_swap/verify` | Compara inventário e equipamentos com a origem. |
| `modes/inventory_swap/groups/init` | Inicializa a opção desligada. |
| `modes/inventory_swap/groups/reset` | Limpa as marcas de grupo e o temporizador. |
| `modes/inventory_swap/groups/begin` | Marca os sobreviventes que aguardam transferência. |
| `modes/inventory_swap/groups/next` | Calcula o tamanho e inicia o próximo grupo. |
| `modes/inventory_swap/groups/select` | Sorteia participantes ainda pendentes. |
| `modes/inventory_swap/groups/complete` | Marca o grupo como concluído e inicia a espera. |
| `modes/inventory_swap/groups/tick` | Conta os 20 ticks de espera. |
| `modes/inventory_swap/groups/alone` | Preserva o inventário do último jogador sem parceiro. |
| `modes/inventory_swap/groups/finish` | Finaliza a rodada depois dos grupos. |
| `config/value/group_size` | Valida o tamanho máximo dos grupos. |
| `modes/random_laws/upgrade` | Atualiza o catálogo em mundos existentes. |
| `modes/random_laws/rotation` | Compara a orientação do jogador. |
| `modes/random_laws/event/consume` e `event/place` | Registram consumo e colocação durante a janela válida. |
| `modes/random_laws/check/page1` até `check/page5` | Encaminham a verificação para a página da lei. |
| `modes/random_laws/read/<lei>` | Lê valores ou estados individuais para regras de distância, altura, barra, vida, fome e orientação. |
| `modes/random_laws/init` | Cria os contadores e habilita as leis na instalação. |
| `modes/random_laws/clear` | Limpa os dados da lei vigente. |
| `modes/random_laws/draw` | Seleciona uma lei e inicia a tolerância. |
| `modes/random_laws/random` | Sorteia a posição entre as opções elegíveis. |
| `modes/random_laws/tick` | Avança o contador de tolerância. |
| `modes/random_laws/baseline` | Zera a janela de observação da lei. |
| `modes/random_laws/check` | Executa a verificação da única lei vigente. |
| `modes/random_laws/position` | Identifica o jogador na lei de movimento. |
| `modes/random_laws/motion` | Compara a posição e conta ticks sem deslocamento. |
| `modes/random_laws/ui` | Exibe a lei e os tempos. |
| `config/value/grace` | Valida a duração da tolerância. |
| `config/value/spacing` | Valida a distância entre posições iniciais. |
| `config/center` | Confirma o centro escolhido. |
| `config/value/prep` | Valida a duração da preparação. |
| `config/value/interval` | Valida o intervalo de troca. |
| `config/value/warning` | Valida a antecedência do aviso. |
| `config/value/initial` | Valida o diâmetro inicial. |
| `config/value/step` | Valida a redução por rodada. |
| `config/value/minimum` | Valida o diâmetro mínimo. |
| `config/value/capacity` | Valida o limite de participantes. |

### Funções específicas de cada lei

O prefixo de cada caminho nesta tabela é `modes/random_laws/`. As funções candidate participam do sorteio, announce apresentam a lei, check detectam a infração e violation explicam o motivo e acionam a eliminação. As funções baseline inicializam os contadores de eventos.

| Lei | Sorteio | Anúncio | Verificação | Infração | Contador |
| --- | --- | --- | --- | --- | --- |
| Não pule | `candidate/jump` | `announce/jump` | `check/jump` | `violation/jump` | `baseline/jump` |
| Não corra | `candidate/sprint` | `announce/sprint` | `check/sprint` | `violation/sprint` | `baseline/sprint` |
| Não agache | `candidate/crouch` | `announce/crouch` | `check/crouch` | `violation/crouch` | `baseline/crouch` |
| Mão vazia | `candidate/empty_hand` | `announce/empty_hand` | `check/empty_hand` | `violation/empty_hand` | — |
| Sem armadura | `candidate/no_armor` | `announce/no_armor` | `check/no_armor` | `violation/no_armor` | — |
| Não cause dano | `candidate/no_damage` | `announce/no_damage` | `check/no_damage` | `violation/no_damage` | `baseline/no_damage` |
| Não entre na água | `candidate/dry` | `announce/dry` | `check/dry` | `violation/dry` | — |
| Não fique parado | `candidate/move` | `announce/move` | `check/move` | `violation/move` | — |
| Não solte itens | `candidate/drop` | `announce/drop` | `check/drop` | `violation/drop` | `baseline/drop` |
| Não saia do chão | `candidate/ground` | `announce/ground` | `check/ground` | `violation/ground` | — |
| Não abra baús | `candidate/chest` | `announce/chest` | `check/chest` | `violation/chest` | `baseline/chest` |
| Segure um item | `candidate/hold` | `announce/hold` | `check/hold` | `violation/hold` | — |
| Não sofra dano | `candidate/hurt` | `announce/hurt` | `check/hurt` | `violation/hurt` | `baseline/hurt` |
| Mão secundária vazia | `candidate/offhand` | `announce/offhand` | `check/offhand` | `violation/offhand` | — |
| Não pegue fogo | `candidate/fire` | `announce/fire` | `check/fire` | `violation/fire` | — |
| Não caia | `candidate/fall` | `announce/fall` | `check/fall` | `violation/fall` | `baseline/fall` |
| Não use bancadas | `candidate/crafting` | `announce/crafting` | `check/crafting` | `violation/crafting` | `baseline/crafting` |
| Não use fornalhas | `candidate/furnace` | `announce/furnace` | `check/furnace` | `violation/furnace` | `baseline/furnace` |
| Não nade | `candidate/swim` | `announce/swim` | `check/swim` | `violation/swim` | `baseline/swim` |
| Não navegue em barcos | `candidate/boat` | `announce/boat` | `check/boat` | `violation/boat` | `baseline/boat` |
| Não coma nem beba | `candidate/consume` | `announce/consume` | `check/consume` | `violation/consume` | `baseline/consume` |
| Não coloque blocos | `candidate/place` | `announce/place` | `check/place` | `violation/place` | `baseline/place` |
| Mantenha distância | `candidate/near` | `announce/near` | `check/near` | `violation/near` | — |
| Não fique sozinho | `candidate/alone` | `announce/alone` | `check/alone` | `violation/alone` | — |
| Não olhe para baixo | `candidate/look_down` | `announce/look_down` | `check/look_down` | `violation/look_down` | — |
| Não olhe para cima | `candidate/look_up` | `announce/look_up` | `check/look_up` | `violation/look_up` | — |
| Não vire a câmera | `candidate/turn` | `announce/turn` | `check/turn` | `violation/turn` | — |
| Não troque de slot | `candidate/slot_lock` | `announce/slot_lock` | `check/slot_lock` | `violation/slot_lock` | `baseline/slot_lock` |
| Alterne o slot a cada 5 s | `candidate/slot_move` | `announce/slot_move` | `check/slot_move` | `violation/slot_move` | `baseline/slot_move` |
| Não selecione o primeiro slot | `candidate/first_slot` | `announce/first_slot` | `check/first_slot` | `violation/first_slot` | — |
| Só os três slots centrais | `candidate/center_slot` | `announce/center_slot` | `check/center_slot` | `violation/center_slot` | — |
| Sem escudo nas mãos | `candidate/shield` | `announce/shield` | `check/shield` | `violation/shield` | — |
| Não segure espadas | `candidate/sword` | `announce/sword` | `check/sword` | `violation/sword` | — |
| Não segure machados | `candidate/axe` | `announce/axe` | `check/axe` | `violation/axe` | — |
| Não segure picaretas | `candidate/pickaxe` | `announce/pickaxe` | `check/pickaxe` | `violation/pickaxe` | — |
| Não segure arcos | `candidate/bow` | `announce/bow` | `check/bow` | `violation/bow` | — |
| Não segure comida | `candidate/food` | `announce/food` | `check/food` | `violation/food` | — |
| Não segure blocos de construção | `candidate/blocks` | `announce/blocks` | `check/blocks` | `violation/blocks` | — |
| Segure só um por vez | `candidate/stack` | `announce/stack` | `check/stack` | `violation/stack` | — |
| Deixe espaço na barra | `candidate/free_slot` | `announce/free_slot` | `check/free_slot` | `violation/free_slot` | — |
| Mantenha mais de 3 corações | `candidate/health` | `announce/health` | `check/health` | `violation/health` | — |
| Mantenha a fome acima de 6 | `candidate/hunger` | `announce/hunger` | `check/hunger` | `violation/hunger` | — |
| Fique abaixo de Y 128 | `candidate/height` | `announce/height` | `check/height` | `violation/height` | — |
| Não desça de Y 0 | `candidate/depth` | `announce/depth` | `check/depth` | `violation/depth` | — |
| Evite a borda | `candidate/edge` | `announce/edge` | `check/edge` | `violation/edge` | — |
| Não pise na grama | `candidate/grass` | `announce/grass` | `check/grass` | `violation/grass` | — |
| Não pise em pedra | `candidate/stone` | `announce/stone` | `check/stone` | `violation/stone` | — |
| Não pise em madeira | `candidate/wood` | `announce/wood` | `check/wood` | `violation/wood` | — |
| Sem teto baixo | `candidate/sky` | `announce/sky` | `check/sky` | `violation/sky` | — |
| Fique sob um bloco | `candidate/roof` | `announce/roof` | `check/roof` | `violation/roof` | — |

</details>
