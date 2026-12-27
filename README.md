# Minecraft, But... — by Caesar Kairos

[Baixar a versão v0.2.1](https://github.com/CaesarKairos/Minecraft-But/releases/tag/v0.2.1)

Se instalou uma versão anterior, encerre a partida e substitua o ZIP antes de usar Inventory Swap. A versão 0.2.1 corrige a transferência da armadura e da mão secundária.

Ao publicar um vídeo com o datapack, credite **Caesar Kairos** no vídeo ou na descrição. Veja a [licença](LICENSE).

Datapack de desafios survival de Caesar Kairos para Minecraft Java 1.21.11 (94.1). Versão mínima e máxima iguais. Use um mundo novo ou faça backup antes de instalar em um mundo existente. A partida é única por save.

## Instalação

Na criação do mundo, importe o ZIP pela tela de datapacks e habilite-o. Em mundo existente, copie `dist/Minecraft-But-by-Caesar-Kairos.zip` diretamente para `saves/<mundo>/datapacks/`. Em servidor vanilla use `<pasta-do-mundo>/datapacks/`. Em LAN, abra o mundo para a rede local. O anfitrião precisa de comandos habilitados ou permissão de operador para funções. Amigos podem usar triggers.

Execute `/reload`, confira `/datapack list` e abra `/function minecraft_but:menu`. A instalação deixa o desafio inativo.

## Duas pessoas

Com ambos em Survival no Overworld, sem equipe, o anfitrião roda estas funções na ordem indicada.

```
/function minecraft_but:config/preset/quick_test
/function minecraft_but:setgame/position_swap
/function minecraft_but:config/set_center
/function minecraft_but:open
```

Cada pessoa, inclusive o anfitrião se for jogar, usa `/trigger mb_join set 1`. Confirme a contagem com `/function minecraft_but:status` e execute `/function minecraft_but:start`. Aos 30 segundos os dois trocam de lugar. Para testar inventários, encerre com `/function minecraft_but:stop`, repita a sequência com `/function minecraft_but:setgame/inventory_swap` e itens diferentes. Feche todas as interfaces antes da troca.

## Comandos

Consulte a versão instalada com `/function minecraft_but:version`.

### Excluir jogadores

O operador pode excluir jogadores online durante as inscrições, preparação, jogo ou pausa. Para excluir Alex, a si mesmo ou um grupo, use um destes comandos.

```mcfunction
/execute as Alex run function minecraft_but:exclude
/execute as @s run function minecraft_but:exclude
/execute as @a[tag=convidados] run function minecraft_but:exclude
```

Também é possível usar `/function minecraft_but:exclude` para si mesmo. A exclusão remove o jogador da partida imediatamente. Ele fica fora das trocas, da borda, da equipe e da contagem de sobreviventes. Se restar apenas um participante, ele vence no próximo tick. A exclusão se aplica à sessão atual, mesmo após reconectar.

Para liberar Alex, execute `/execute as Alex run function minecraft_but:include`. Ele poderá se inscrever com `/trigger mb_join` se as inscrições estiverem abertas ou assistir com `/trigger mb_watch` durante o jogo. O datapack usa a sintaxe vanilla de funções.

Todas as funções abaixo usam o prefixo `/function minecraft_but:`.

- `menu`, `help`, `status` e `config/menu` mostram opções e informações.
- `pause`, `resume`, `swap_now` (fase ativa) e `stop` controlam a partida.
- `admin/add` e `admin/remove` operam em nome do jogador. Exemplo `/execute as Alex run function minecraft_but:admin/add`.
- `/trigger mb_leave` sai. `/trigger mb_watch` permite assistir durante o jogo.
- `uninstall` em estado livre remove os recursos do pack. Com todos os antigos jogadores online e restaurados, execute a função, retire o ZIP e use `/reload`.

## Configuração antes do início

Use `config/preset/default` (300 s de preparação, 60 s de intervalo e borda 1200/50/50), `config/preset/friends` (mesmos tempos e 256/20/32) ou `config/preset/quick_test` (15/15 s e 128/8/32). Os três usam aviso de 10 s. A borda usa diâmetro inicial, redução e mínimo em blocos.

O menu alterna PvP, borda, distribuição inicial e sons. Por padrão, os jogadores ficam onde estão, com seus itens. Escolha o centro no Overworld com `config/set_center` ou `config/coordinates {x:120,z:-40}`. O centro escolhido persiste. Na primeira partida, o padrão é o local do anfitrião.

Exemplo de ajuste individual `/function minecraft_but:config/set {key:"interval",value:45}`. Use inteiros para prep (1–86400), interval (5–86400), warning (4 até intervalo menos um), initial, minimum (32–30000), step (1 até o inicial) e capacity (2–20). O mínimo deve caber no inicial.
