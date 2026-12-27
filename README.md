# Minecraft, But... — by Caesar Kairos

**Minecraft Java Edition 1.21.11 · Datapack v0.4.0 · Survival multiplayer**

[ZIP desta versão](dist/Minecraft-But-by-Caesar-Kairos.zip) · [Versões publicadas](https://github.com/CaesarKairos/Minecraft-But-by-Caesar-Kairos/releases)

**Um datapack, três desafios, sem mods no cliente.** Escolha um modo por partida. O último participante vivo vence.

| Modo | Desafio | Você mantém |
| --- | --- | --- |
| **Position Swap** | Troque de posição e orientação com outro jogador. | Inventário e equipamentos |
| **Inventory Swap** | Receba os 41 slots de outro jogador. | Posição e orientação |
| **Random Laws** | Obedeça à lei sorteada. Uma infração após a tolerância elimina você. | Posição, orientação e itens |

### Comece em três passos

1. Baixe o [ZIP](dist/Minecraft-But-by-Caesar-Kairos.zip) e coloque-o inteiro em `saves/<mundo>/datapacks/` ou `<pasta-do-mundo>/datapacks/` no servidor.
2. Com permissão de operador, execute `/reload` e `/function minecraft_but:menu`. Escolha um modo, selecione **quick_test** em Configurar e abra as inscrições.
3. Cada participante usa `/trigger mb_join set 1`. Com pelo menos dois inscritos, o anfitrião executa `/function minecraft_but:start`.

Você pode instalar e consultar o menu sozinho. Para jogar, use LAN ou servidor Java vanilla. A capacidade configurável é **2 a 500**. Consulte os [requisitos e medições](#requisitos-e-medições) antes de organizar um evento.

**Crédito obrigatório em vídeos.** Ao publicar um vídeo com o datapack, cite **Caesar Kairos** no vídeo ou na descrição. Consulte a [licença](LICENSE).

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

O servidor de testes vanilla, com Java 21, Windows 11, Core i3-1215U e 16 GB de RAM, executou os três modos com até 500 instâncias simuladas de jogador. As medições abaixo são da série final de funções, sem clientes conectados. Foram duas rodadas por modo de troca e um avanço de lei. **Não há homologação para 500 conexões reais.**

| Modo | Unidades da cadeia em 500 | Maior duração observada de uma rodada em 500 |
| --- | ---: | ---: |
| Position Swap | 20.601 | 224 ms |
| Inventory Swap, 41 slots cheios | 54.302 | 5.346 ms |
| Random Laws, avanço de lei | 674 | 32 ms |

Em outra execução, a troca de inventários levou até 14,96 s. Na série final, a lei de movimento atingiu 62 ms em um tick de fiscalização, acima dos 50 ms disponíveis a 20 TPS. Uma rodada com muitos jogadores pode suspender o processamento do servidor por vários segundos. O Inventory Swap mantém a transferência no mesmo tick para evitar interações com inventários parcialmente alterados. Antes de um evento, teste seu mapa, hospedagem e número de jogadores. O limite padrão de comandos observado foi 65.536.

## Qual modo escolher

| A cada rodada | Position Swap | Inventory Swap |
| --- | --- | --- |
| O que você recebe | A posição X, Y, Z e a orientação de outro jogador | Os 41 slots de outro jogador |
| O que você mantém | Seus itens e equipamentos | Sua posição e orientação |
| Comando de seleção | `/function minecraft_but:setgame/position_swap` | `/function minecraft_but:setgame/inventory_swap` |
| Estratégia | Prepare um destino perigoso e escape antes da troca | Prepare o que o próximo jogador vai receber e planeje como sobreviver com o que chegar |

Nos dois modos de troca, o datapack sorteia um ciclo entre os sobreviventes. Em dupla, A e B trocam entre si. Em trio, por exemplo, A recebe de B, B recebe de C e C recebe de A. Cada origem é usada uma vez. Vida, fome, experiência e efeitos pertencem ao próprio jogador.

### Position Swap

O datapack registra todas as posições antes do primeiro teleporte. Você pode chegar a um penhasco, à lava ou a uma armadilha. Dois jogadores no mesmo lugar podem continuar nas mesmas coordenadas. O Minecraft controla os efeitos do teleporte sobre montarias, voo, velocidade e queda.

### Inventory Swap

A transferência inclui **9 slots da barra rápida, 27 do inventário, 4 de armadura e 1 da mão secundária**. Cada item vai para o slot correspondente. Um slot vazio também substitui o conteúdo anterior. A mão principal usa o slot selecionado da barra rápida.

O datapack lê `Inventory` e `equipment`, transfere os itens com seus componentes e confere o resultado. Quantidade, nome, dano, encantamentos e conteúdo de trouxas ou caixas de shulker acompanham o item. Baú do Ender, contêineres do mundo, cursor e grade de fabricação ficam fora da troca.

**A troca é surpresa.** Depois da preparação e a cada rodada, o datapack sorteia um intervalo de 1 a 5 minutos. A barra fica cheia até o aviso de 5 segundos. O operador pode alternar para o relógio fixo com `/function minecraft_but:config/surprise`. A troca manual com `swap_now` é imediata e sorteia o próximo intervalo após o sucesso.

Fechar telas é uma precaução. A troca acontece mesmo com a interface aberta. Um item no cursor ou na grade de fabricação pode ficar com o jogador e voltar ao inventário quando ele fechar a tela. Para evitar essa situação, guarde os itens e feche a interface ao receber o aviso. Itens depositados em baús ficam protegidos da troca. O intervalo surpresa reduz a oportunidade de guardar tudo no último instante, mas permite usar baús durante a partida.

### Random Laws

Uma das 16 leis aparece ao fim da preparação. Ela vale para todos os sobreviventes. A cada intervalo fixo, o jogo sorteia outra lei entre as habilitadas. Com pelo menos duas opções, a lei anterior fica fora do próximo sorteio. Uma opção única se repete.

A tolerância padrão de **5 segundos** faz parte do intervalo de 60 segundos. A barra mostra a lei, a tolerância e o tempo até a próxima mudança. A borda só diminui ao concluir uma rodada. `swap_now` encerra a rodada e sorteia a próxima lei. A pausa suspende a fiscalização e a retomada reinicia a leitura das estatísticas.

As condições são verificadas a cada tick após a tolerância. Ações registradas durante a preparação, a pausa ou a tolerância ficam fora da avaliação. Uma condição contínua ainda presente após a tolerância conta como infração.

| ID | Lei | O que causa eliminação |
| --- | --- | --- |
| 1 | Não pule | Incremento de `jump`. Quedas e empurrões por si só não contam. |
| 2 | Não corra | Distância registrada em `sprint_one_cm`. Caminhar ou só apertar a tecla não basta. |
| 3 | Não agache | Tempo registrado em `sneak_time`. |
| 4 | Mão vazia | Qualquer item na mão principal. Outros slots são permitidos. |
| 5 | Sem armadura | Qualquer peça nos slots de cabeça, peito, pernas ou pés. Guarde-as no inventário. |
| 6 | Não cause dano | Aumento de `damage_dealt`. Um clique sem dano não conta. A atribuição de dano indireto depende da estatística vanilla. |
| 7 | Não entre na água | A condição `is_in_water` da entidade fica verdadeira. Chuva e água adjacente ficam fora da regra. |
| 8 | Não fique parado | Posição X/Y/Z idêntica por 100 ticks após a tolerância. Girar a câmera não conta. Qualquer deslocamento registrado, inclusive de veículo ou queda, reinicia o contador. |
| 9 | Não solte itens | Incremento de `drop` ao soltar itens. A morte segue a eliminação normal. |
| 10 | Não escale | Distância registrada em `climb_one_cm`, como ao subir escadas de mão. |
| 11 | Não abra baús | Incremento de `open_chest`. Outros contêineres têm estatísticas próprias. |
| 12 | Não durma | Incremento de `sleep_in_bed`. Clicar em uma cama sem conseguir dormir não basta. |
| 13 | Não sofra dano | Aumento de `damage_taken`, inclusive por dano ambiental registrado. |
| 14 | Mão secundária vazia | Qualquer item na mão secundária. A mão principal fica livre. |
| 15 | Não pegue fogo | Condição `is_on_fire` verdadeira. O fogo do ambiente por si só não conta. |
| 16 | Não caia | Distância registrada em `fall_one_cm`. A estatística depende da queda reconhecida pelo jogo. |

## Instalação e atualização

Use **Java Edition 1.21.11** com formato de datapack 94.1. A partida exige de 2 a 500 pessoas e permite uma sessão por mundo. O anfitrião precisa de permissão para executar funções. Os demais jogadores usam `/trigger`.

1. Baixe o [ZIP da v0.4.0](dist/Minecraft-But-by-Caesar-Kairos.zip).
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
```

Todos os participantes precisam estar vivos, em **Survival**, no **Overworld** e sem equipe. O anfitrião pode administrar de fora da partida.

1. Abra `/function minecraft_but:menu` e clique em **Position Swap** ou **Inventory Swap**. Para escolher pelo chat, use um dos comandos de seleção da tabela acima.
2. Para testar rapidamente, use o preset rápido. O centro será o local do anfitrião. Abra as inscrições.

```mcfunction
/function minecraft_but:config/preset/quick_test
/function minecraft_but:config/set_center
/function minecraft_but:open
```

3. Cada pessoa que vai participar, inclusive o anfitrião se quiser jogar, executa `/trigger mb_join set 1`.
4. O operador confere o número de inscritos e inicia.

```mcfunction
/function minecraft_but:status
/function minecraft_but:start
```

Com o preset rápido, são 15 segundos de preparação. A primeira troca ocorre aos 30 segundos no Position Swap ou entre 25 e 35 segundos no Inventory Swap surpresa. No Random Laws, a primeira lei aparece aos 15 segundos e muda aos 30. Para experimentar outro modo, encerre com `/function minecraft_but:stop`, selecione o novo modo, abra as inscrições novamente e repita os passos 3 e 4. O preset e o centro continuam selecionados.

## Comandos dos jogadores

Os três comandos funcionam **nos três modos** e dispensam OP. Use o valor `1`. O atalho `/trigger mb_join` equivale a `/trigger mb_join set 1` quando o comando está habilitado.

| Comando | Quando usar | Resultado |
| --- | --- | --- |
| `/trigger mb_join set 1` | Inscrições abertas | Entra na lista de participantes se houver vaga e você cumprir os requisitos. |
| `/trigger mb_leave set 1` | Inscrições, preparação, jogo ou pausa | Sai da sessão. Durante o jogo, deixa de contar como sobrevivente. Se estiver assistindo, volta ao Survival. |
| `/trigger mb_watch set 1` | Preparação, jogo ou pausa | Entra como espectador. Exige Survival, Overworld, ausência de equipe e de exclusão na sessão. |

Se o jogo disser que o trigger está indisponível, confira a fase, sua inscrição e se o operador excluiu você. Aguarde um tick depois de abrir as inscrições ou liberar um jogador.

## Comandos do operador

As funções abaixo exigem permissão para usar `/function`. **Todos** significa que o comando funciona com qualquer um dos três modos. Os números de fase aparecem em `status` e estão explicados em [Regras e fases](#regras-e-fases).

| Comando | Modo | Fase | O que faz |
| --- | --- | --- | --- |
| `/function minecraft_but:menu` | Todos | Todas | Mostra os botões de seleção, inscrições, início, pausa, retomada, troca, parada, configuração e ajuda. |
| `/function minecraft_but:help` | Todos | Todas | Mostra os códigos das fases, os triggers e a sintaxe de exclusão e liberação. |
| `/function minecraft_but:version` | Todos | Todas | Mostra o nome, a versão do datapack e a edição do Minecraft. |
| `/function minecraft_but:status` | Todos | Todas | Mostra modo, fase, inscritos ou sobreviventes, rodadas, diâmetro, configurações e centro. |
| `/function minecraft_but:setgame/position_swap` | Position Swap | 0 ou 1 | Seleciona a troca de posições e orientação. |
| `/function minecraft_but:setgame/inventory_swap` | Inventory Swap | 0 ou 1 | Seleciona a troca de inventários e equipamentos. |
| `/function minecraft_but:setgame/random_laws` | Random Laws | 0 ou 1 | Seleciona o desafio de leis. |
| `/function minecraft_but:open` | Todos | 0 | Abre uma sessão de inscrições com o modo escolhido. |
| `/function minecraft_but:start` | Todos | 1 | Valida os inscritos, define a área, aplica a distribuição inicial se habilitada e inicia a preparação. |
| `/function minecraft_but:pause` | Todos | 2 ou 3 | Suspende o relógio, as trocas e o dano da borda. O mundo continua ativo. |
| `/function minecraft_but:resume` | Todos | 4 | Retoma a preparação ou o jogo com o tempo restante. |
| `/function minecraft_but:swap_now` | Todos | 3 | Executa a rodada do modo selecionado. Após sucesso, conta a rodada, reduz a borda se ativa e reinicia o intervalo. |
| `/function minecraft_but:stop` | Todos | 1 a 4 | Encerra a sessão, remove a interface e restaura os espectadores do desafio. Os itens e as consequências da partida permanecem. |
| `/function minecraft_but:admin/add` | Todos | 1 | Inscreve o jogador que executa a função, sujeito aos requisitos e à capacidade. |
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

As configurações gerais valem para os três modos. As leis e o relógio surpresa têm opções próprias. Altere os valores antes de iniciar, nas fases 0 ou 1. Os menus de consulta ficam disponíveis em qualquer fase.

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
| `/function minecraft_but:config/laws` | Exibe o menu de leis. 1 indica habilitada e 0 indica desabilitada. |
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
| `/function minecraft_but:config/laws/climb` | Não escale |
| `/function minecraft_but:config/laws/chest` | Não abra baús |
| `/function minecraft_but:config/laws/sleep` | Não durma |
| `/function minecraft_but:config/laws/hurt` | Não sofra dano |
| `/function minecraft_but:config/laws/offhand` | Mão secundária vazia |
| `/function minecraft_but:config/laws/fire` | Não pegue fogo |
| `/function minecraft_but:config/laws/fall` | Não caia |

### Valores dos presets com relógio fixo

| Preset | Preparação | Intervalo | Primeira troca | Aviso | Diâmetro inicial | Redução por rodada | Diâmetro mínimo |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `default` | 300 s | 60 s | 360 s | 10 s | 1.200 | 50 | 50 |
| `large_event` | 300 s | 60 s | 360 s | 10 s | 6.000 | 100 | 256 |
| `friends` | 300 s | 60 s | 360 s | 10 s | 256 | 20 | 32 |
| `quick_test` | 15 s | 15 s | 30 s | 10 s | 128 | 8 | 32 |

Os quatro presets definem `pvp=1`, `border=1`, `sound=1`, `surprise=1` e tolerância de 5 s. Só `large_event` ativa a distribuição inicial por padrão. Aplicar um preset substitui os ajustes individuais e preserva o centro e o modo. Em opções de ligar e desligar, **1** significa ligado e **0** desligado. Cada chamada alterna o valor.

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

Quando o registro estiver disponível, ele identifica a sessão, a rodada e os jogadores por `pN`, onde N é o valor de `mb_id`. O campo `donor` indica a origem prevista. Compare a posição e a orientação no Position Swap ou os itens e equipamentos no Inventory Swap. Evite distribuir cópias dos itens salvos. Se o resultado for incerto, restaure um backup completo.

**Somente depois de confirmar a integridade**, use `/function minecraft_but:admin/resolve`. A função descarta o registro e encerra a sessão. Ela não desfaz a troca.

### Remover o datapack

1. Encerre a partida com `/function minecraft_but:stop` se estiver nas fases 1 a 4. Em recuperação, siga o procedimento acima.
2. Aguarde todos os antigos participantes retornarem e recuperarem o modo de jogo.
3. Em estado 0, execute `/function minecraft_but:uninstall`.
4. Retire o ZIP de `datapacks/` e execute `/reload`. Confirme com `/datapack list`.

## Funções internas

<details>
<summary>Referência técnica das funções automáticas da v0.4.0</summary>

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
| Não escale | `candidate/climb` | `announce/climb` | `check/climb` | `violation/climb` | `baseline/climb` |
| Não abra baús | `candidate/chest` | `announce/chest` | `check/chest` | `violation/chest` | `baseline/chest` |
| Não durma | `candidate/sleep` | `announce/sleep` | `check/sleep` | `violation/sleep` | `baseline/sleep` |
| Não sofra dano | `candidate/hurt` | `announce/hurt` | `check/hurt` | `violation/hurt` | `baseline/hurt` |
| Mão secundária vazia | `candidate/offhand` | `announce/offhand` | `check/offhand` | `violation/offhand` | — |
| Não pegue fogo | `candidate/fire` | `announce/fire` | `check/fire` | `violation/fire` | — |
| Não caia | `candidate/fall` | `announce/fall` | `check/fall` | `violation/fall` | `baseline/fall` |

</details>
