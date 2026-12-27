# Minecraft, But... — by Caesar Kairos

**Minecraft Java Edition 1.21.11 · Datapack v0.3.0 · Survival multiplayer**

[ZIP desta versão](dist/Minecraft-But-by-Caesar-Kairos.zip) · [Versões publicadas](https://github.com/CaesarKairos/Minecraft-But/releases)

Um único datapack reúne **Position Swap** e **Inventory Swap**. O anfitrião escolhe um modo por partida. Os amigos entram por vontade própria e o último participante vivo vence.

**Crédito obrigatório em vídeos.** Ao publicar um vídeo com o datapack, cite **Caesar Kairos** no vídeo ou na descrição. Consulte a [licença](LICENSE).

## Índice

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

## Qual modo escolher

| A cada rodada | Position Swap | Inventory Swap |
| --- | --- | --- |
| O que você recebe | A posição X, Y, Z e a orientação de outro jogador | Os 41 slots de outro jogador |
| O que você mantém | Seus itens e equipamentos | Sua posição e orientação |
| Comando de seleção | `/function minecraft_but:setgame/position_swap` | `/function minecraft_but:setgame/inventory_swap` |
| Estratégia | Prepare um destino perigoso e escape antes da troca | Prepare o que o próximo jogador vai receber e planeje como sobreviver com o que chegar |

Nos dois modos, o datapack sorteia um ciclo entre os sobreviventes. Em dupla, A e B trocam entre si. Em trio, por exemplo, A recebe de B, B recebe de C e C recebe de A. Cada origem é usada uma vez. Vida, fome, experiência e efeitos pertencem ao próprio jogador.

### Position Swap

O datapack registra todas as posições antes do primeiro teleporte. Você pode chegar a um penhasco, à lava ou a uma armadilha. Dois jogadores no mesmo lugar podem continuar nas mesmas coordenadas. O Minecraft controla os efeitos do teleporte sobre montarias, voo, velocidade e queda.

### Inventory Swap

A transferência inclui **9 slots da barra rápida, 27 do inventário, 4 de armadura e 1 da mão secundária**. Cada item vai para o slot correspondente. Um slot vazio também substitui o conteúdo anterior. A mão principal usa o slot selecionado da barra rápida.

O datapack lê `Inventory` e `equipment`, transfere os itens com seus componentes e confere o resultado. Quantidade, nome, dano, encantamentos e conteúdo de trouxas ou caixas de shulker acompanham o item. Baú do Ender, contêineres do mundo, cursor e grade de fabricação ficam fora da troca.

**A troca é surpresa.** Depois da preparação e a cada rodada, o datapack sorteia um intervalo de 1 a 5 minutos. A barra fica cheia até o aviso de 5 segundos. O operador pode alternar para o relógio fixo com `/function minecraft_but:config/surprise`. A troca manual com `swap_now` é imediata e sorteia o próximo intervalo após o sucesso.

Fechar telas é uma precaução. A troca acontece mesmo com a interface aberta. Um item no cursor ou na grade de fabricação pode ficar com o jogador e voltar ao inventário quando ele fechar a tela. Para evitar essa situação, guarde os itens e feche a interface ao receber o aviso. Itens depositados em baús ficam protegidos da troca. O intervalo surpresa reduz a oportunidade de guardar tudo no último instante, mas permite usar baús durante a partida.

## Instalação e atualização

Use **Java Edition 1.21.11** com formato de datapack 94.1. A partida exige de 2 a 20 pessoas e permite uma sessão por mundo. O anfitrião precisa de permissão para executar funções. Os demais jogadores usam `/trigger`.

1. Baixe o [ZIP da v0.3.0](dist/Minecraft-But-by-Caesar-Kairos.zip).
2. Em um mundo novo, importe o ZIP pela tela de datapacks e habilite-o. Em um mundo existente, faça um backup e copie o ZIP inteiro para `saves/<mundo>/datapacks/`. No servidor vanilla, use `<pasta-do-mundo>/datapacks/`.
3. Para jogar em LAN, abra o mundo para a rede local. No mundo ou no servidor, execute os comandos abaixo.

```mcfunction
/reload
/datapack list
/function minecraft_but:version
/function minecraft_but:menu
```

`/reload` recarrega os datapacks. `/datapack list` mostra os pacotes habilitados e disponíveis. `version` confirma a versão instalada. `menu` abre os controles clicáveis. A instalação deixa a partida inativa.

**Atualização da v0.2.0 ou anterior.** Encerre a partida, faça um backup e substitua o ZIP. A v0.2.1 corrige uma falha que podia apagar armadura e itens da mão secundária no Inventory Swap. Mantenha apenas uma versão instalada.

## Primeira partida

Todos os participantes precisam estar vivos, em **Survival**, no **Overworld** e sem equipe. O anfitrião pode administrar de fora da partida.

1. Abra `/function minecraft_but:menu` e clique em **Position Swap** ou **Inventory Swap**. Para escolher pelo chat, use um dos comandos de seleção da tabela acima.
2. Para testar em 30 segundos, use o preset rápido. O centro será o local do anfitrião. Abra as inscrições.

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

Com o preset rápido, são 15 segundos de preparação. A primeira troca ocorre aos 30 segundos no Position Swap ou entre 25 e 35 segundos no Inventory Swap surpresa. Para experimentar o outro modo, encerre com `/function minecraft_but:stop`, selecione o novo modo, abra as inscrições novamente e repita os passos 3 e 4. O preset e o centro continuam selecionados.

## Comandos dos jogadores

Os três comandos funcionam **nos dois modos** e dispensam OP. Use o valor `1`. O atalho `/trigger mb_join` equivale a `/trigger mb_join set 1` quando o comando está habilitado.

| Comando | Quando usar | Resultado |
| --- | --- | --- |
| `/trigger mb_join set 1` | Inscrições abertas | Entra na lista de participantes se houver vaga e você cumprir os requisitos. |
| `/trigger mb_leave set 1` | Inscrições, preparação, jogo ou pausa | Sai da sessão. Durante o jogo, deixa de contar como sobrevivente. Se estiver assistindo, volta ao Survival. |
| `/trigger mb_watch set 1` | Preparação, jogo ou pausa | Entra como espectador. Exige Survival, Overworld, ausência de equipe e de exclusão na sessão. |

Se o jogo disser que o trigger está indisponível, confira a fase, sua inscrição e se o operador excluiu você. Aguarde um tick depois de abrir as inscrições ou liberar um jogador.

## Comandos do operador

As funções abaixo exigem permissão para usar `/function`. **Ambos** significa que o comando funciona com qualquer um dos modos. Os números de fase aparecem em `status` e estão explicados em [Regras e fases](#regras-e-fases).

| Comando | Modo | Fase | O que faz |
| --- | --- | --- | --- |
| `/function minecraft_but:menu` | Ambos | Todas | Mostra os botões de seleção, inscrições, início, pausa, retomada, troca, parada, configuração e ajuda. |
| `/function minecraft_but:help` | Ambos | Todas | Mostra os códigos das fases, os triggers e a sintaxe de exclusão e liberação. |
| `/function minecraft_but:version` | Ambos | Todas | Mostra o nome, a versão do datapack e a edição do Minecraft. |
| `/function minecraft_but:status` | Ambos | Todas | Mostra modo, fase, inscritos ou sobreviventes, rodadas, diâmetro, configurações e centro. |
| `/function minecraft_but:setgame/position_swap` | Position Swap | 0 ou 1 | Seleciona a troca de posições e orientação. |
| `/function minecraft_but:setgame/inventory_swap` | Inventory Swap | 0 ou 1 | Seleciona a troca de inventários e equipamentos. |
| `/function minecraft_but:open` | Ambos | 0 | Abre uma sessão de inscrições com o modo escolhido. |
| `/function minecraft_but:start` | Ambos | 1 | Valida os inscritos, define a área, aplica a distribuição inicial se habilitada e inicia a preparação. |
| `/function minecraft_but:pause` | Ambos | 2 ou 3 | Suspende o relógio, as trocas e o dano da borda. O mundo continua ativo. |
| `/function minecraft_but:resume` | Ambos | 4 | Retoma a preparação ou o jogo com o tempo restante. |
| `/function minecraft_but:swap_now` | Ambos | 3 | Executa a rodada do modo selecionado. Após sucesso, conta a rodada, reduz a borda se ativa e reinicia o intervalo. |
| `/function minecraft_but:stop` | Ambos | 1 a 4 | Encerra a sessão, remove a interface e restaura os espectadores do desafio. Os itens e as consequências da partida permanecem. |
| `/function minecraft_but:admin/add` | Ambos | 1 | Inscreve o jogador que executa a função, sujeito aos requisitos e à capacidade. |
| `/function minecraft_but:admin/remove` | Ambos | 1 | Remove a inscrição do jogador que executa a função. Ele pode entrar novamente. |
| `/function minecraft_but:exclude` | Ambos | 1 a 4 | Retira o jogador da sessão e bloqueia sua adesão até a liberação ou o fim da partida. |
| `/function minecraft_but:include` | Ambos | 1 a 4 | Remove o bloqueio. O jogador precisa solicitar a adesão. |
| `/function minecraft_but:admin/resolve` | Ambos | 6 | Descarta o registro de recuperação e encerra a sessão. Use apenas após conferir os dados. |
| `/function minecraft_but:uninstall` | Ambos | 0 | Remove os recursos do desafio. Retire o ZIP antes do próximo recarregamento. |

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

A configuração vale **para os dois modos**. Altere os valores antes de iniciar, nas fases 0 ou 1. Os menus de consulta ficam disponíveis em qualquer fase.

| Comando | O que faz |
| --- | --- |
| `/function minecraft_but:config/menu` | Mostra os valores e botões para presets, centro e opções. |
| `/function minecraft_but:config/show` | Mostra os valores atuais e as coordenadas X/Z do centro. |
| `/function minecraft_but:config/preset/default` | Restaura a configuração padrão. |
| `/function minecraft_but:config/preset/friends` | Usa os tempos padrão com uma área menor. |
| `/function minecraft_but:config/preset/quick_test` | Encurta os tempos e reduz a área para testar rapidamente. |
| `/function minecraft_but:config/pvp` | Alterna a permissão de PvP direto entre participantes após a preparação. |
| `/function minecraft_but:config/border` | Alterna o dano e a redução da borda virtual. |
| `/function minecraft_but:config/spread` | Alterna a distribuição inicial dos participantes pelo terreno. |
| `/function minecraft_but:config/sound` | Alterna o som do aviso de troca. |
| `/function minecraft_but:config/surprise` | Apenas Inventory Swap. Alterna entre sorteio oculto com aviso de 5 s e intervalo fixo com aviso configurável. |
| `/function minecraft_but:config/set_center` | Usa o X/Z do jogador que executa a função no Overworld. |
| `/function minecraft_but:config/coordinates {x:120,z:-40}` | Define o centro por coordenadas inteiras. Cada eixo aceita de −29.980.000 a 29.980.000. |
| `/function minecraft_but:config/set {key:"interval",value:45}` | Altera uma opção numérica. Neste exemplo, o intervalo passa a 45 segundos. |

### Valores dos presets com relógio fixo

| Preset | Preparação | Intervalo | Primeira troca | Aviso | Diâmetro inicial | Redução por rodada | Diâmetro mínimo |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `default` | 300 s | 60 s | 360 s | 10 s | 1.200 | 50 | 50 |
| `friends` | 300 s | 60 s | 360 s | 10 s | 256 | 20 | 32 |
| `quick_test` | 15 s | 15 s | 30 s | 10 s | 128 | 8 | 32 |

Os três presets definem capacidade 20, `pvp=1`, `border=1`, `sound=1`, `spread=0` e `surprise=1`. Aplicar um preset substitui os ajustes individuais e preserva o centro e o modo. Em opções de ligar e desligar, **1** significa ligado e **0** desligado. Cada chamada alterna o valor.

No Inventory Swap com surpresa ligada, `default` e `friends` sorteiam 60 a 300 segundos por rodada. `quick_test` sorteia 10 a 20 segundos. O aviso é sempre de 5 segundos. Os ajustes `interval` e `warning` valem para Position Swap e para Inventory Swap com surpresa desligada.

### Todos os ajustes numéricos

Use números inteiros. O datapack valida cada mudança contra a configuração atual. Para reduzir o intervalo para 8 segundos, por exemplo, primeiro reduza o aviso para 5 segundos.

| Comando de exemplo | Efeito e valores aceitos |
| --- | --- |
| `/function minecraft_but:config/set {key:"prep",value:120}` | Preparação em segundos, de 1 a 86.400. |
| `/function minecraft_but:config/set {key:"interval",value:45}` | Segundos entre trocas, de 5 a 86.400. Precisa superar o aviso. |
| `/function minecraft_but:config/set {key:"warning",value:5}` | Antecedência do aviso em segundos, de 4 até o intervalo menos 1. |
| `/function minecraft_but:config/set {key:"initial",value:600}` | Diâmetro inicial em blocos, de 32 a 30.000. Precisa ser pelo menos igual ao mínimo e à redução. |
| `/function minecraft_but:config/set {key:"step",value:25}` | Redução por rodada em blocos, de 1 até o diâmetro inicial. |
| `/function minecraft_but:config/set {key:"minimum",value:64}` | Diâmetro mínimo em blocos, de 32 até o diâmetro inicial. |
| `/function minecraft_but:config/set {key:"capacity",value:6}` | Limite de participantes, de 2 a 20. Se houver inscritos demais, remova o excesso antes de iniciar. |

### Centro, distribuição e borda

Na primeira partida, se ninguém definiu um centro, `start` usa o local do anfitrião no Overworld. Ao iniciar pelo console, defina as coordenadas antes. O centro fica salvo para as próximas partidas.

Com `spread=0`, todos começam onde estão. Com `spread=1`, o Minecraft usa `spreadplayers` no início, com separação de 8 blocos e alcance igual à metade do diâmetro inicial. Essa opção também move os jogadores no início do Inventory Swap. Se a distribuição falhar, confira o terreno e aumente a área.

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

O relógio usa 20 ticks por segundo lógico. Com TPS baixo, a espera real aumenta. A primeira troca ocorre após **preparação + intervalo**. No relógio fixo, a barra superior mostra a contagem regressiva. No modo surpresa, ela só revela o tempo nos últimos 5 segundos. A barra de ação mostra sobreviventes, rodada e modo. O aviso é seguido da contagem 3, 2, 1.

Morte, desconexão, saída voluntária, mudança de dimensão ou perda da condição de participante ativo retiram o jogador da disputa. Mortes durante a preparação também contam. O bloqueio de PvP direto deixa possíveis danos indiretos, armadilhas e ataques de mobs. Após o respawn, o eliminado passa a espectador. Um sobrevivente vence. Se restarem zero, há empate.

O fim da partida devolve os espectadores do desafio ao Survival. Quem estiver offline recebe a restauração ao retornar com o datapack instalado. Os demais jogadores do mundo ficam fora das rodadas.

## Recuperação e desinstalação

### Se o estado 6 persistir

Uma troca pode ter sido aplicada parcialmente. Suspenda as ações dos jogadores, faça uma cópia do mundo e consulte o registro. Substitua Alex pelo nome de cada participante.

```mcfunction
/data get storage minecraft_but:round record
/scoreboard players get Alex mb_id
/data get entity Alex Pos
/data get entity Alex Rotation
/data get entity Alex Inventory
/data get entity Alex equipment
```

O registro identifica a sessão, a rodada e os jogadores por `pN`, onde N é o valor de `mb_id`. O campo `donor` indica a origem prevista. Compare a posição e a orientação no Position Swap ou os itens e equipamentos no Inventory Swap. Evite distribuir cópias dos itens salvos. Se o resultado for incerto, restaure um backup completo.

**Somente depois de confirmar a integridade**, use `/function minecraft_but:admin/resolve`. A função descarta o registro e encerra a sessão. Ela não desfaz a troca.

### Remover o datapack

1. Encerre a partida com `/function minecraft_but:stop` se estiver nas fases 1 a 4. Em recuperação, siga o procedimento acima.
2. Aguarde todos os antigos participantes retornarem e recuperarem o modo de jogo.
3. Em estado 0, execute `/function minecraft_but:uninstall`.
4. Retire o ZIP de `datapacks/` e execute `/reload`. Confirme com `/datapack list`.

## Funções internas

<details>
<summary>Referência técnica das funções automáticas da v0.3.0</summary>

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
| `core/round/head` | Escolhe o primeiro integrante do ciclo. |
| `core/round/next` | Retira o integrante do sorteio e prepara o fechamento do ciclo. |
| `core/round/link` | Sorteia a próxima origem da troca. |
| `core/round/advance` | Avança para o próximo integrante sorteado. |
| `core/round/snapshot` | Prepara os IDs do destinatário e da origem. |
| `core/round/save` | Registra a identidade e chama a captura do modo. |
| `core/round/commit` | Encaminha a transferência para o modo escolhido. |
| `core/round/fail` | Interrompe a rodada e mantém o registro de recuperação. |
| `modes/position_swap/save` | Captura coordenadas e orientação. |
| `modes/position_swap/commit` | Busca o destino e registra o sucesso do teleporte. |
| `modes/position_swap/teleport` | Teleporta o jogador para o destino capturado. |
| `modes/inventory_swap/save` | Captura inventário e equipamentos. |
| `modes/inventory_swap/surprise` | Sorteia o intervalo e oculta o tempo até o aviso. |
| `modes/inventory_swap/prepare` | Cria e verifica o intermediário temporário de itens. |
| `modes/inventory_swap/commit` | Transfere os 41 slots e confere os dados resultantes. |
| `config/center` | Confirma o centro escolhido. |
| `config/value/prep` | Valida a duração da preparação. |
| `config/value/interval` | Valida o intervalo de troca. |
| `config/value/warning` | Valida a antecedência do aviso. |
| `config/value/initial` | Valida o diâmetro inicial. |
| `config/value/step` | Valida a redução por rodada. |
| `config/value/minimum` | Valida o diâmetro mínimo. |
| `config/value/capacity` | Valida o limite de participantes. |

</details>
