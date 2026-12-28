# Minecraft, But... — by Caesar Kairos

## Testes e resultados

[Página inicial](README.md) · [Guia de comandos](COMANDOS.md) · [Testes e resultados](TESTES.md)

Os testes de carga usaram jogadores simulados no servidor vanilla de Minecraft Java 1.21.11. Os tempos abaixo medem a execução das funções indicadas. O limite de 500 participantes é configurável. Ainda falta medir o desempenho com 500 clientes conectados.

| Modo | Versão | O que aconteceu com 500 jogadores simulados | Unidades da cadeia | Tempo observado |
| --- | --- | --- | ---: | ---: |
| Position Swap | 0.4.0 | Troca de posições | 20.601 | 224 ms |
| Inventory Swap | 0.4.0 | Troca simultânea de 41 slots ocupados | 54.302 | 5.346 ms |
| Random Laws | 0.4.0 | Mudança de lei | 674 | 32 ms |
| Random Inventory | 0.6.0 | Substituição simultânea por 36 pilhas | 15.619 | 7.608 ms |
| Hot Potato | 0.6.0 | 100 transferências no mesmo tick | 2.071 | 135 ms |
| Hot Potato | 0.6.0 | Expiração e eliminação dos portadores | 1.185 | 369 ms |
| Linked Fate | 0.7.0 | Início com 250 duplas | 28.937 | 1.219 ms |
| Shared Vault experimental | 0.7.0 | Retirada simultânea em 250 duplas | 10.584 | 870 ms |

Com 20 TPS, um tick dura 50 ms. Nos dois modos de inventário, os grupos distribuem o trabalho por vários ticks. Ainda podem ocorrer pausas. Os números por grupo estão nas seções de Random Inventory (v0.6.0) e Inventory Swap (v0.5.0).

## Como repetir os exemplos

Use uma cópia do mundo com dois jogadores em Survival no Overworld. Prepare uma partida com o [preset rápido](COMANDOS.md#primeira-partida) para cada linha. O anfitrião pode antecipar a rodada com `/function minecraft_but:swap_now` depois da preparação. No Hot Potato, esse comando elimina quem estiver com a maldição.

| Modo | Preparação | O que conferir |
| --- | --- | --- |
| Position Swap | Fiquem em plataformas de cores diferentes, olhando em direções opostas. | Depois da troca, cada um vê a plataforma do outro e mantém seus itens. |
| Inventory Swap | Um jogador leva um escudo na mão secundária e o outro veste uma armadura. Fechem as telas. | O escudo e a armadura mudam de dono. As posições ficam iguais. |
| Random Laws | Antes de abrir as inscrições, deixe só a lei **Não pule** ligada em `/function minecraft_but:config/laws`. | Pule durante a tolerância. Depois que a barra mostrar **Lei ativa**, pule de novo. Só o segundo salto elimina. |
| Random Inventory | Usem itens descartáveis e confirmem com `/trigger mb_confirm set 1`. | Com os valores padrão, cada jogador recebe nove pilhas. Armadura e mão secundária ficam vazias. |
| Hot Potato | Fiquem separados até aparecerem as chamas. Aproximem-se a menos de dois blocos e depois se afastem. | A maldição passa para o outro jogador. Quem estiver com ela ao zerar o relógio perde. |
| Linked Fate | Ative o treino depois do preset e fique longe do parceiro antes de iniciar. | Um dos dois vai até o outro. A morte de um elimina ambos. |
| Shared Vault experimental | Ative o treino, confirme a adesão e comece com os 41 slots vazios. Deposite uma pilha. | O parceiro retira a pilha na mão secundária. Só uma pessoa recebe os itens. |

Para conferir os grupos, use 21 participantes, ative `/function minecraft_but:config/groups` após aplicar o preset e mantenha o tamanho 10. No Random Inventory, espere 10, 10 e 1. No Inventory Swap, espere 10, 9 e 2. Confira a borda com `/function minecraft_but:status` antes e depois da sequência.

## v0.7.0

**Artefato.** O ZIP contém 581 arquivos com `pack.mcmeta` e `data/` na raiz. SHA-256 `9f1df475caa006135a2be9862403fccbb0bd0ab28cf52c4df751c916f21a58f8`. O carregador oficial aceitou 481 funções e expandiu 36 macros. A comparação com a pasta `datapack` verificou cada arquivo.

O ambiente usou Windows 11, Java 21 do SKlauncher e GameTestServer 1.21.11. Os auxiliares Java temporários criaram jogadores ServerPlayer e acionaram funções nativas. A medição usa System.nanoTime e a quota de comandos da função. Os tempos variam com a carga e o aquecimento da JVM. Não foram medidos MSPT completo, pacotes de rede ou memória por operação.

```powershell
python tools/build.py
python tests/model.py
```

### Reunião das duplas

O auxiliar Duos preparou uma plataforma de pedra, colocou os participantes em posições distintas quando havia espaço e executou `start` nos dois modos. Verificou a reciprocidade dos parceiros, IDs únicos, dois integrantes por grupo, coordenadas finais e número de teleportes. Para 500, os 250 teleportes foram confirmados em cada modo. Algumas duplas já compartilhavam uma posição inicial, por isso a mudança de coordenadas foi observada em 243 jogadores. O primeiro teste de treino usou dois jogadores e uma reunião. A medição abaixo inclui validação, sorteio, reunião e ativação.

| Jogadores | Duplas | Linked Fate (ms) | Unidades | Shared Vault (ms) | Unidades |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 4 | 2 | 156,073 | 371 | 56,798 | 372 |
| 6 | 3 | 36,575 | 486 | 185,667 | 487 |
| 20 | 10 | 384,085 | 1291 | 210,133 | 1292 |
| 100 | 50 | 283,618 | 5894 | 306,763 | 5895 |
| 300 | 150 | 613,470 | 17422 | 448,886 | 17419 |
| 500 | 250 | 1218,752 | 28937 | 936,434 | 28939 |

Em 500, um tick de jogo sem eventos levou 23,635 ms no Linked Fate e 15,097 ms no Shared Vault. O avanço manual de rodada levou 458,514 e 345,494 ms. O jogo manteve os parceiros após a pausa, retomada e execução da função de carga. A borda diminuiu uma vez. O teste com piso de lava recusou a partida sem teleportes.

### Linked Fate

| Condição | Esperado | Observado | Resultado |
| --- | --- | --- | --- |
| Dois inscritos em competição ou três inscritos | Aguardar nas inscrições | Ambos recusados. Treino com dois aceito | PASSOU |
| Morte durante a preparação, parceiro distante | Morrer uma vez cada | A morte comandada atingiu o parceiro em X=80, longe da origem. Restaram duas duplas | PASSOU |
| Segunda morte em pausa | Vitória da última dupla | O parceiro morreu e a sessão terminou com dois sobreviventes | PASSOU |
| Desconexão | Eliminar a dupla sem matar o outro integrante | A remoção da lista de jogadores deixou quatro vivos em duas duplas. O parceiro continuou vivo fora da disputa | PASSOU |
| Exclusão, saída, saída em pausa e perda de elegibilidade | Eliminar a dupla sem matar o outro integrante | Quatro sobreviventes em duas duplas em cada cenário | PASSOU |
| Seis mortes antes do mesmo tick | Empate | Todos morreram e a sessão terminou | PASSOU |
| Piso de lava | Nenhuma reunião | Zero teleportes, inscrições abertas | PASSOU |
| Distribuição inicial ligada | Distribuir primeiro e reunir cada dupla | Após preparar a área inteira com piso seguro, quatro participantes terminaram em dois pontos, com dois teleportes de reunião | PASSOU |
| Queda, ataque de criatura ou PvP real | Morte vinculada | Só foi usada a morte por comando | NÃO EXECUTADO |
| Respawn e retorno de cliente real | Continuar fora da disputa | Sem conexão real | NÃO EXECUTADO |

O servidor inicialmente recusou o dano porque as conexões simuladas ainda aguardavam a confirmação de carregamento. O auxiliar passou a sinalizar a conclusão do carregamento. Só os ensaios com o dano efetivamente aplicado entram na tabela.

## Inventários compartilhados

**Shared Inventory e Global Inventory ficaram fora da distribuição.** Um item espelhado dá a cada jogador uma unidade física utilizável. No laboratório, cada ServerPlayer largou a pilha de diamante antes de outro tick do datapack. Dois jogadores produziram dois diamantes e 500 produziram 500. Uma leitura posterior não consegue impedir a coleta ou desfazer os efeitos já aplicados.

O laboratório isolado foi criado com `python tests/inventory_lab.py <caminho-novo-fora-de-dist.zip>`. A leitura dos 41 slots de cada participante usa `execute if items` e conta ocupação. O snapshot grava os dois compostos `Inventory` e `equipment`. A projeção escreve somente a mão principal. A série usou 2, 3, 4, 20, 50, 100, 200, 300 e 500 jogadores simulados.

| Operação em 500 jogadores | Unidades | Tempo |
| --- | ---: | ---: |
| Leitura de 20.500 slots ocupados | 41.503 | 38,321 ms |
| Snapshot dos 500 inventários | 2.003 | 146,362 ms |
| Projeção na mão principal | 502 | 241,443 ms |

O cofre experimental usa posse exclusiva. Cada dupla dispõe de uma pilha. O depósito remove a pilha da mão principal. A retirada escreve na mão secundária vazia, confere o NBT e remove o registro. O inventário de cada jogador continua pessoal.

| Condição | Esperado | Observado | Resultado |
| --- | --- | --- | --- |
| Espelhamento, um diamante por grupo | Uma unidade no chão | 2 a 500 unidades, uma por jogador | FALHOU |
| Dois depósitos simultâneos | Só um depósito por dupla | Uma pilha guardada e outra na mão original | PASSOU |
| Retirada simultânea | Um único destinatário | Uma entrega por dupla | PASSOU |
| Pilha de 64, pausa e função de carga | Preservar quantidade | 64 na mão secundária do parceiro | PASSOU |
| Espada com dano, encantamento e dados personalizados | Preservar componentes | Igualdade completa da pilha | PASSOU |
| Outra dupla solicita a pilha | Negar acesso | Cofre original permaneceu ocupado | PASSOU |
| Mão secundária ocupada | Preservar ambas as pilhas | Retirada recusada | PASSOU |
| Inventários cheios na entrada | Bloquear o início | Inscrições permaneceram abertas | PASSOU |
| Encerrar com estoque e recuperar | Apenas o depositante recebe | Outro UUID recusado, depositante recebeu a pilha | PASSOU |
| Um integrante morre | Parceiro continua | Três vivos em duas duplas | PASSOU |
| Coleta, consumo, colocação, fabricação ou baú em paralelo | Uma ação por unidade | Sem teste de cliques simultâneos | NÃO EXECUTADO |
| Trocas de slots, cursor, armadura, shulker, bundle e interações de GUI | Preservar componentes e evitar perdas | Sem ensaio concorrente dessas operações | NÃO EXECUTADO |
| Mortes simultâneas com estoque, keepInventory, reinício e queda de servidor | Preservar a propriedade | Sem teste de persistência nessas condições | NÃO EXECUTADO |
| Grupo global com posse exclusiva | Um destinatário por pilha | Só o cofre por dupla foi implementado | NÃO EXECUTADO |

### Carga do cofre

O auxiliar Vault fez todos os jogadores pedirem o depósito no mesmo tick e depois a retirada no mesmo tick. Cada grupo produziu uma única entrega. Os tempos incluem a execução do motor e o tratamento dos pedidos. O cofre continua experimental. Uma falha entre a gravação dos dados de jogador e a do storage pode exigir restauração do backup.

| Jogadores | Pilhas | Depósito (ms) | Unidades | Retirada (ms) | Unidades |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 2 | 1 | 19,773 | 115 | 19,505 | 125 |
| 4 | 2 | 31,858 | 148 | 35,351 | 168 |
| 20 | 10 | 80,977 | 404 | 99,918 | 504 |
| 50 | 25 | 388,733 | 884 | 695,853 | 1134 |
| 100 | 50 | 206,818 | 1684 | 356,238 | 2184 |
| 200 | 100 | 271,609 | 3284 | 567,841 | 4284 |
| 300 | 150 | 290,120 | 4884 | 626,191 | 6384 |
| 500 | 250 | 486,037 | 8084 | 869,568 | 10584 |

### Regressão

Na cópia de um mundo da v0.6.0, o cliente carregou o ZIP, executou `/datapack list`, `version` e `/reload`. O modo 3, intervalo de 8 s, capacidade 500, nove pilhas, percentual 20, alcance 2 e espera 3 permaneceram iguais. A rodada em grupos do Random Inventory passou com 21 e 500 jogadores. O primeiro auxiliar tentou rodar a etapa seguinte com 500 jogadores mesmo tendo criado apenas 21. A repetição com as duas populações completou as verificações, incluindo a rodada simultânea de nove pilhas.

O cliente local registrou [menu](assets/screenshots/menu-v070.png), [posições iniciais](assets/screenshots/duos-before.png), [reunião](assets/screenshots/duos-join.png), [HUD](assets/screenshots/duos-hud.png) e [vitória](assets/screenshots/duos-result.png) com três participantes simulados. Depois da reunião, o auxiliar afastou os participantes para mostrar os nomes. A morte de Jade por comando provocou a morte de Nilo. Em treino, Visitante depositou cinco diamantes e Captura retirou a pilha. [Depósito](assets/screenshots/vault-deposit.png) · [Retirada](assets/screenshots/vault-take.png).

Os modelos conferiram 250 populações pares, 900 ciclos de troca, dois perfis de relógio, 8.982 divisões de grupos, 10.000 conjuntos de leis e 49.401 combinações de portadores. Os auxiliares executaram as 50 leis, 60 mudanças, vitória, empate, relógio surpresa, recuperação, cursor, componentes, grupos de 5, 10 e 20 no Inventory Swap e os dois modos de troca com 2, 3 e 20 jogadores. Random Inventory e Hot Potato foram exercitados com 2, 3 e 20 jogadores. A verificação de borda, filtro, quantidades, consentimento, pausa, desinstalação e recuperação passou.

### Roteiro com dois clientes

1. Use um mundo descartável em LAN. Instale o ZIP, confirme a versão, selecione Linked Fate, aplique `quick_test` e ative `config/training`. Grave o menu, as posições iniciais e a reunião. Teste queda, morte por criatura, PvP, respawn e saída.
2. Em outra sessão, selecione Shared Vault. Com os 41 slots vazios, confirme os dois jogadores. Deposite uma pilha e peça aos dois para tentar retirá-la. Registre a mão secundária, o chão e os contêineres. Repita com uma shulker, uma trouxa e uma ferramenta nomeada.
3. Repita com um baú aberto, cursor ocupado, morte, reconexão e `/reload`. Registre o estoque antes e depois. Conserve uma cópia do mundo e repita após reinicialização.
4. Para o espelhamento, use somente a cópia de laboratório. Compare a quantidade total antes e depois de largar uma pilha, consumir um alimento, colocar um bloco e fabricar. Confira os resultados externos antes da próxima leitura.

## v0.6.0

### Ambiente e artefato

Windows 11, Core i3-1215U, 16 GB, Java 21.0.9 do SKlauncher, Minecraft Java 1.21.11, formato 94.1. O ZIP tem 540 arquivos, todos idênticos à pasta datapack. SHA-256 `ce17bc4e10d01fd393674427cb80b7b78eda29c84dec33ef673261199dd57a6e`.

### Random Inventory por grupos

O auxiliar RandomGroups executou 36 pilhas por jogador com grupos de 10. Em 21 jogadores simulados, os grupos de 10, 10 e 1 terminaram em 40 ticks. A pausa, a retomada, a tentativa de repetir swap_now e a recarga preservaram a sequência. Um item colocado na mão secundária depois do primeiro grupo permaneceu ali. Em 500 jogadores simulados, os 50 grupos terminaram em 980 ticks. A borda diminuiu uma vez por rodada. Foram conferidos os 36 slots preenchidos, a mão secundária e as quatro peças de armadura vazias.

O primeiro grupo da partida com 500 jogadores consumiu 417 unidades de comando. O maior tempo observado para uma chamada que processou um grupo de 10 entre 500 jogadores foi de 1.399,57 ms. A soma dessas chamadas foi de 18.261,22 ms, fora dos ticks de espera. O auxiliar mediu o tempo de execução das funções com System.nanoTime, sem clientes reais. Com grupos desligados, a rodada de 9 pilhas em 500 jogadores passou em 5.334,35 ms. Os ensaios abaixo são anteriores à inclusão da opção no Random Inventory.

O auxiliar temporário do GameTestServer abriu um mundo descartável e criou instâncias ServerPlayer com conexões simuladas. Não houve alteração de gamerules. O carregador oficial aceitou 441 funções e expandiu 24 macros. O cliente oficial também carregou o ZIP no servidor integrado. A autenticação de Realms falhou no perfil local de teste, que usou apenas o mundo offline.

### Catálogo e modelos

A extração usou a iteração de BuiltInRegistries.ITEM do servidor oficial 1.21.11, o ItemStack padrão de cada entrada e getMaxStackSize. A única pilha vazia foi air. As 1.504 entradas restantes incluem 244 com limite 1, 49 com limite 16 e 1.211 com limite 64. O filtro mantém 1.400 IDs. Cada sorteio escolhe uma de 47 tabelas de 32 itens ou, no filtro, uma de 40 tabelas de 35. Todos os pesos são iguais. A probabilidade por ID no catálogo completo é 1/1504.

```powershell
python tools/catalog.py <caminho-do-log-de-registro>
python tools/build.py
python tests/model.py
```

O script de exportação lê linhas ITEM minecraft:id limite vazio do log do registrador. O arquivo tools/items-1.21.11.json já permite reconstruir sem baixar dados. O modelo passou em 900 ciclos, 2 perfis de relógio, 8.982 divisões de grupos, 10.000 conjuntos de leis e 49.401 combinações de população e percentual. Conferiu os IDs, pesos, pilhas e arquivos JSON.

### Execução no servidor

O auxiliar Six executou 2, 3, 5, 10, 20, 50, 100, 200, 300 e 500 jogadores simulados. Os inventários começaram com 41 slots ocupados. A verificação comparou posição X, quantidade, limites das pilhas, ocupação dos slots principais e ausência de armadura e mão secundária após a troca. A rotina usou 1, 9 e 36 pilhas, com quantidades variáveis de até 16. O teste com 500 e 36 pilhas encontrou todos os 1.504 IDs em 18.000 resultados. Com 9 pilhas, foram 1.444 IDs em 4.500 resultados. Esse alcance não é um teste estatístico de uniformidade.

O ensaio Edge validou filtro, pilhas unitárias, cursor, grade de fabricação, slot selecionado, pausa, relógio automático, rejeição de parâmetros, bloqueio de seleção durante inscrições, falha antes do commit e recuperação. O valor inválido de 37 pilhas levou ao estado 6, sem reduzir a borda ou remover o item verificado. O teste confirmou que admin/add não inscreve no modo destrutivo. O teste do Hot Potato verificou limite de 99%, desarme, saída do último portador, espera de 60 ticks, pausa e desinstalação.

No Hot Potato, o teste posicionou os jogadores em um mesmo ponto para provocar concorrência. Com 500 jogadores, 100 portadores foram sorteados e 200 pessoas ficaram em cooldown depois de 100 transferências. A expiração eliminou os portadores e reiniciou a rodada com 400 vivos. O teste de dois jogadores terminou com um sobrevivente.

### Carga

Medição com System.nanoTime e leitura da quota da fila de comandos do Minecraft. O tempo é de execução de uma função ou etapa, sem a simulação integral de clientes e rede. Cada coluna de Random Inventory registra o tempo de uma rodada. O tick de Hot Potato é o segundo tick, com todos os jogadores aglomerados. A última coluna mostra o encerramento manual da rodada. Não equivale a MSPT do servidor completo.

| Jogadores | 9 pilhas (ms) | 36 pilhas (ms) | Comandos por rodada | Hot Potato, transferências (ms) | Expiração (ms) |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 20 | 786 | 599 | 739 | 8,25 | 131 |
| 50 | 894 | 1.351 | 1.669 | 56,04 | 58 |
| 100 | 2.873 | 1.943 | 3.219 | 14,31 | 94 |
| 200 | 2.381 | 3.855 | 6.319 | 25,16 | 123 |
| 300 | 2.931 | 4.935 | 9.419 | 26,92 | 162 |
| 500 | 4.315 | 7.608 | 15.619 | 134,67 | 369 |

O limite observado foi de 65.536 unidades. Em 500, a transferência do Hot Potato consumiu 2.071 unidades e a expiração 1.185. A primeira implementação com uma tabela plana demorou 8,72 s para 36 pilhas em 500 jogadores. A versão com tabelas menores demorou 7,61 s nessa execução. A atualização da interface uma vez por etapa reduziu o pico observado de transferências de 270 para 135 ms. As medições são amostras, sujeitas a aquecimento da JVM e carga concorrente. A escrita de inventários em um tick ainda causa pausas grandes. Nesse ensaio, a opção de grupos estava disponível apenas no Inventory Swap.

### Regressão e cliente

O servidor executou os 50 testes individuais de leis, 60 mudanças sem repetição, vitória e empate. O teste de recarga inicialmente falhou porque o auxiliar só desligava sete leis. Após desabilitar as outras 49, a lei de pulo passou na verificação de baseline pós-recarga. Position Swap e Inventory Swap passaram em duas rodadas com 2, 3 e 20 jogadores. Em 20, os custos foram 940 e 2.959 unidades. O teste de grupos com 21 jogadores verificou tamanhos 5, 10 e 20, exclusão, pausa e retomada. O teste de inventário confirmou os componentes, slots vazios, cursor, relógio surpresa e recuperação.

A captura visual usou o cliente Java 1.21.11 e um participante simulado. O servidor integrado executou o menu, a confirmação, o aviso, a substituição de nove pilhas, o sorteio de portador, a transferência por aproximação e a eliminação automática. As nove capturas novas estão em assets/screenshots. Uma cópia do mundo descartável da v0.5.0 foi aberta com o novo ZIP. Antes e depois de /reload, o modo 3, intervalo de 8 s e capacidade 500 permaneceram. Os parâmetros novos ficaram em 9 pilhas, 20%, 2 blocos e 3 s.

### Limites e roteiro pendente

Ainda faltam conexões reais em LAN e servidor dedicado, cliques simultâneos, desconexão durante escrita, falhas parciais de commit, múltiplos chunks distantes e testes de distribuição de jogadores com latência. Para repetir, instale o ZIP em cópia de um mundo, use quick_test e registre /datapack list, status, inventários e contadores antes e depois. Confira o comportamento do cursor e de baús abertos, tente transferir através de uma parede, interponha um espectador e teste o alcance de 2 blocos. Meça o tempo real de tick em servidor dedicado antes de aumentar a capacidade. A cópia de segurança é a única forma de reverter uma sessão destrutiva inteira.

## v0.5.0

O carregador oficial do Minecraft Java 1.21.11 reconheceu 411 funções e expandiu 20 macros. O modelo Python passou em 900 ciclos, dois perfis de relógio, 8.982 divisões de grupos e 10.000 conjuntos de leis. O ensaio local com três jogadores simulados verificou individualmente as 50 leis, tolerância, pausa, retomada, infração, vitória e empate. Os eventos foram simulados com incrementos de estatísticas e concessão dos avanços de consumo e colocação. Não houve clientes reais.

O GameTestServer executou o ZIP final com 21 e 500 jogadores simulados. A cada grupo, o teste comparou os 41 slots, inclusive dos jogadores ainda pendentes. Verificou a origem única, o intervalo de 20 ticks e a redução da borda após o último grupo. Em 21 também verificou pausa, retomada, bloqueio de troca duplicada, exclusão e parada.

| Jogadores | Tamanho | Grupos | Ticks até o último | Pico em ms | Tempo de processamento acumulado em ms |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 500 | 5 | 100 | 1980 | 1063,909 | 25288,313 |
| 500 | 10 | 50 | 980 | 308,355 | 11072,792 |
| 500 | 20 | 25 | 480 | 399,798 | 7197,501 |

Os tempos incluem a execução da função de troca e dos ticks de espera, com avanço direto do gerenciador de funções. O pico inclui o primeiro comando manual. Ainda faltam medições com clientes conectados e cliques simultâneos.

## v0.4.0 • Relatório local

### Ambiente e método

Windows 11 Home, Intel Core i3-1215U (6 núcleos, 8 threads), 16 GB de RAM. Java 21.0.9 do SKlauncher. Servidor oficial Java 1.21.11, GameTestServer, mundo temporário. O auxiliar de teste local usou conexões em memória e objetos ServerPlayer, sem clientes, rede pública ou aceitação de EULA. O ZIP foi carregado sem modificar as funções. O teste leu o contador de comandos do contexto de execução do Minecraft antes e depois da fila. Os limites nativos max_command_sequence_length e max_command_forks eram 65.536. Não houve alteração de gamerules.

Comandos de produção e validação estática no repositório

```powershell
python tools/build.py
python tests/model.py
```

O modelo passou em 900 ciclos, dois perfis de relógio fixo e 65.535 conjuntos não vazios de leis. O ZIP contém 193 funções, dois predicates e os 41 slots de inventário. O modelo verifica a permutação e a rotação inversa, sem executar o Minecraft.

O auxiliar Java temporário fora do projeto iniciou o servidor isolado e criou jogadores simulados. A série final usou `python bench.py <zip> final16 2 3 4 20 50 100 200 300 500`. O teste abriu inscrições, executou `admin/add`, iniciou cada modo, avançou 300 ticks das funções e acionou `swap_now` duas vezes nos modos de troca e uma vez em Random Laws. O tempo foi medido com System.nanoTime. Os inventários tinham 36 pilhas e 5 equipamentos por jogador. A comparação usou a identidade de origem, as coordenadas X e as pilhas completas, incluindo componentes. As posições estavam em dois chunks carregados, sem simulação de grandes distâncias. O auxiliar concluiu a carga de entidades dos chunks antes da medição. Os resultados dependem da máquina, aquecimento da JVM e carga concorrente.

### Série final

Cada célula contém **unidades de comando / maior tempo de rodada em ms / maior tempo de um tick de preparação em ms**. O tempo de preparação inclui apenas as funções, sem a simulação completa de um servidor dedicado. A rodada manual mede o tempo de processamento da função inteira. Estes dados não representam MSPT de clientes reais.

| Jogadores simulados | Position Swap | Inventory Swap | Random Laws |
| ---: | ---: | ---: | ---: |
| 2 | 183 / 195.79 / 39.63 | 1016 / 1308.32 / 41.75 | 176 / 5.69 / 5.69 |
| 3 | 224 / 24.70 / 7.34 | 1123 / 163.73 / 18.57 | 177 / 4.49 / 4.95 |
| 4 | 265 / 21.47 / 5.88 | 1230 / 249.21 / 5.61 | 178 / 3.94 / 4.84 |
| 20 | 921 / 84.70 / 23.07 | 2942 / 639.30 / 13.69 | 194 / 5.95 / 14.14 |
| 50 | 2151 / 239.44 / 31.72 | 6152 / 1347.02 / 23.29 | 224 / 11.38 / 20.22 |
| 100 | 4201 / 255.06 / 40.99 | 11502 / 1085.37 / 20.46 | 274 / 8.71 / 27.48 |
| 200 | 8301 / 223.47 / 34.88 | 22202 / 1959.44 / 38.29 | 374 / 9.02 / 40.90 |
| 300 | 12401 / 252.32 / 68.40 | 32902 / 2443.10 / 57.80 | 474 / 12.12 / 71.75 |
| 500 | 20601 / 223.97 / 60.54 | 54302 / 5346.11 / 211.78 | 674 / 32.26 / 108.17 |

A lei de movimento em 500 jogadores, selecionada isoladamente para o perfil, consumiu 5.068 unidades em cada um dos cinco ticks medidos. Os tempos foram 44,87, 53,35, 44,76, 47,88 e 61,87 ms. A janela de um tick a 20 TPS é 50 ms. Em 500, o primeiro teleporte consumiu 20.601 unidades, aproximadamente 41 por participante. O inventário consumiu 54.302, cerca de 109 por participante e 82,86% do limite. A troca de inventários foi a operação mais onerosa.

### Comparação e limites

Na v0.3.0, 20 participantes consumiram 854 unidades de posição e 7.693 de inventário cheio. Na série final, foram 921 e 2.942 respectivamente. A posição agora valida todos os destinos e inclui a margem de segurança. O inventário reduziu o custo da cadeia em cerca de 62%. Uma série anterior com 500 atingiu 14,96 s em inventário, com outras execuções entre 2,38 s e 9,83 s. A variação de tempo impede prometer fluidez. O limite configurado permanece 2–500. O preset large_event sugere 300 para teleporte, 50 para inventário e 500 para leis. Esses números são pontos de partida para testes, sem garantia de 20 TPS.

O sorteio usa uma ordenação aleatória dos vivos. O inventário percorre a ordem inversa, com a origem ainda intacta, e usa um item_display somente para fechar o ciclo. A cópia direta ainda resolve um seletor limitado de jogadores por slot. O custo dessas buscas depende do tamanho da lista. A verificação posterior cobre Inventory e equipment. O teste não simulou travamento do processo entre escritas. A transferência ocorre no mesmo tick, sem garantia de atomicidade em caso de crash.

### Regressões e cenários

- A v0.3.0 deslocou destinatários em meio bloco ao receber coordenadas inteiras. A captura agora preserva a parte decimal e verifica a sintaxe e os chunks antes de escrever. A rotação permanece numérica. Um teste com chunk ausente interrompeu a rodada antes da escrita. As verificações seguintes passaram com os dois chunks disponíveis.
- O limite de 500 aceitou IDs 1–500 e rejeitou a 501ª inscrição. A configuração aceitou 2, 20 e 500. Os valores 1 e 501 preservaram a capacidade anterior.
- O ensaio de regressão com três jogadores simulados verificou troca automática, pausa, retomada, relógio surpresa e três trocas manuais. Incluiu escudo, peitoral, shulker com diamantes, trouxa, espada com dano, encantamento, nome e custom data, slots vazios e pilhas iguais. A verificação via comparação de ItemStack passou. Um baú aberto reteve 32 pedras. O cursor e a grade de fabricação simulados mantiveram seus itens. Não houve cliques concorrentes.
- Um buffer com tag em conflito provocou estado 6 antes do commit, com snapshot preservado e sem incremento de rodada. A função de carga manteve o estado e admin/resolve encerrou a sessão. O teste usou a função load diretamente, sem recarregar os recursos do servidor. A simulação de morte e desconexão usou os contadores mb_death e mb_quit, sem queda real da conexão.
- O ensaio das 16 leis usou três jogadores, uma lei habilitada por vez. Verificou preparação, 100 ticks de tolerância, condição permitida, pausa, retomada e eliminação. Pulo e sprint usaram métodos do jogador. Para alguns eventos, o teste incrementou diretamente a estatística vanilla do jogador. Água e fogo usaram estados do servidor, equipamento e mãos usaram os slots reais, movimento usou posições diferentes e imobilidade. O teste verificou 60 avanços sem repetição imediata, dois infratores simultâneos com um sobrevivente e três infratores com empate.
- Erros encontrados durante o desenvolvimento incluíram o critério inválido crouch_time, o sorteio aleatório de um único valor e notação científica de ângulos. As correções usaram sneak_time, escolha direta quando resta uma opção e rotação numérica.

### Pendências

O maior cenário com clientes conectados ainda não foi medido. Falta testar o servidor dedicado com conexões reais, carregamento de chunks distantes, latência, cliques simultâneos, logout e retorno, física de montarias e quedas, recarga completa e desempenho com outros datapacks.
