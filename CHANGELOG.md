# 0.7.0

- Linked Fate sorteia duplas, reúne os parceiros antes da preparação e conecta suas mortes. O treino permite jogar com duas pessoas.
- Shared Vault experimental guarda uma pilha por dupla. A retirada exige mão secundária vazia. O operador pode recuperar o estoque pendente para quem depositou.
- Os modos de dupla têm HUD próprio, rodada de borda e vitória por dupla. O menu ganhou opções de treino e seleção.
- O laboratório de inventário espelhado demonstrou duplicação ao largar itens antes da sincronização. Shared Inventory e Global Inventory ficaram fora do ZIP de jogo.

# 0.6.0

- Random Inventory também aceita grupos opcionais, com tamanho máximo configurável de 3 a 20 jogadores e 20 ticks entre grupos. O último participante recebe seus itens mesmo quando fica sozinho.

- Random Inventory substitui os itens com adesão explícita e sorteios independentes de 1 a 36 pilhas. Catálogo completo com 1.504 IDs, filtro opcional e quantidades configuráveis.
- Hot Potato sorteia portadores e permite transferir a maldição por proximidade. A expiração elimina os portadores sem destruir blocos.
- O menu apresenta os cinco modos. O README inclui capturas reais, exemplos de configuração e resultados dos testes.

# 0.5.0

- Random Laws agora tem 50 leis distribuídas em cinco páginas. O catálogo prioriza movimento, combate, distância entre jogadores, inventário e terreno.
- Inventory Swap ganhou a opção de grupos independentes, separados por 20 ticks. A troca simultânea continua como padrão.
- O tamanho máximo de cada grupo é configurável entre 3 e 20, com sugestão de 10. A pausa e a retomada preservam o tempo de espera entre grupos.

# 0.4.0

- Random Laws com 16 leis configuráveis, sorteio sem repetição imediata, tolerância e eliminação por infração.
- Capacidade configurável de 2 a 500 e preset large_event com valores sugeridos por modo.
- Pareamento por ordem aleatória em uma passagem. Transferência de inventários em ordem inversa, com snapshots e verificação dos 41 slots.
- Validação de destinos e correção do deslocamento de meio bloco em coordenadas inteiras.
- Verificação do limite de comandos antes de iniciar uma transferência. Os resultados de carga e limitações constam no README.

# 0.3.0

- Inventory Swap usa intervalos surpresa de 1 a 5 minutos e aviso de 5 segundos. O preset rápido sorteia 10 a 20 segundos.
- O comando `config/surprise` alterna para o relógio fixo. Position Swap mantém o relógio fixo.

# 0.2.1

- Corrige a leitura e a verificação de armaduras e mão secundária em `equipment` no Java 1.21.11.
- Valida os dois modos com jogadores simulados no servidor de testes vanilla.

# 0.2.0

- Exclusão por nome ou seletor durante a sessão, com liberação pelo operador.
- Comando de versão e exigência de crédito a Caesar Kairos nos vídeos.

# 0.1.0

Primeira versão para Java 1.21.11 com Position Swap, Inventory Swap, inscrições, relógio, borda virtual e três perfis.
