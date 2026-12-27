from pathlib import Path
import json, zipfile

root = Path('datapack')
ns = 'minecraft_but'
title = 'Minecraft, But... — by Caesar Kairos'
def write(path, content):
    file = root / path
    file.parent.mkdir(parents=True, exist_ok=True)
    file.write_text(content + '\n', encoding='utf8')

def fn(name, *lines):
    write(f'data/{ns}/function/{name}.mcfunction', '\n'.join(lines).replace('~:',ns+':'))

def say(message, target='@s'):
    return f'tellraw {target} '+json.dumps(message,ensure_ascii=False)

def button(label, name):
    return dict(text=f' [{label}]',color='aqua',click_event=dict(action='run_command',command='/function '+ns+':'+name))

def score(key):
    return dict(score=dict(name='#mb_'+key,objective='mb'))

def setv(key,value):
    return f'scoreboard players set #mb_{key} mb {value}'

def op(key,other,operator='='):
    return f'scoreboard players operation #mb_{key} mb {operator.rstrip("=")}= #mb_{other} mb'

def when(key,range_,cmd):
    return f'execute if score #mb_{key} mb matches {range_} run {cmd}'

def call(name):
    return 'function ~:'+name

def guard(states):
    return f'execute unless score #mb_state mb matches {states} run return run '+say('Ação indisponível nesta fase.')

write('pack.mcmeta',json.dumps(dict(pack=dict(description=title,min_format=[94,1],max_format=[94,1])),ensure_ascii=False))
for hook in ['load','tick']:
    write(f'data/minecraft/tags/function/{hook}.json',json.dumps(dict(values=[ns+':'+hook])))
objectives=dict(mb='dummy',mb_join='trigger',mb_leave='trigger',mb_watch='trigger',mb_death='deathCount',mb_quit='minecraft.custom:minecraft.leave_game',mb_id='dummy',mb_session='dummy',mb_last='dummy',mb_x='dummy',mb_z='dummy',mb_excluded='dummy')
def add(key):
    return f'scoreboard players add #mb_{key} mb 1'

live='@a[tag=mb_live]'
members='@a[tag=mb_member]'
audience='@a[tag=mb_member]'
eligible='@s[gamemode=survival,team=,nbt=!{Health:0.0f}]'
# One global rule, switched only at round boundaries.
laws = [
    ('jump','Não pule','Pulo registrado','jump'),
    ('sprint','Não corra','Distância percorrida em sprint','sprint_one_cm'),
    ('crouch','Não agache','Tempo agachado','sneak_time'),
    ('empty_hand','Mão vazia','Item na mão principal',None),
    ('no_armor','Sem armadura','Peça de armadura equipada',None),
    ('no_damage','Não cause dano','Dano causado registrado','damage_dealt'),
    ('dry','Não entre na água','Contato com água',None),
    ('move','Não fique parado','Cinco segundos sem deslocamento',None),
    ('drop','Não solte itens','Item descartado','drop'),
    ('ground','Não saia do chão','Jogador no ar',None),
    ('chest','Não abra baús','Abertura de baú registrada','open_chest'),
    ('hold','Segure um item','Mão principal vazia',None),
    ('hurt','Não sofra dano','Dano recebido registrado','damage_taken'),
    ('offhand','Mão secundária vazia','Item na mão secundária',None),
    ('fire','Não pegue fogo','Jogador em chamas',None),
    ('fall','Não caia','Distância de queda registrada','fall_one_cm'),
    ('crafting','Não use bancadas','Uso de bancada de trabalho','interact_with_crafting_table'),
    ('furnace','Não use fornalhas','Uso de fornalha','interact_with_furnace'),
    ('swim','Não nade','Distância nadada','swim_one_cm'),
    ('boat','Não navegue em barcos','Distância em barco','boat_one_cm'),
    ('consume','Não coma nem beba','Item consumido',None),
    ('place','Não coloque blocos','Bloco colocado',None),
    ('near','Mantenha distância','Outro sobrevivente a até 3 blocos',None),
    ('alone','Não fique sozinho','Nenhum sobrevivente em 12 blocos',None),
    ('look_down','Não olhe para baixo','Inclinação de 45 graus para baixo',None),
    ('look_up','Não olhe para cima','Inclinação de 45 graus para cima',None),
    ('turn','Não vire a câmera','Orientação alterada',None),
    ('slot_lock','Não troque de slot','Slot da barra alterado',None),
    ('slot_move','Alterne o slot a cada 5 s','Cinco segundos no mesmo slot',None),
    ('first_slot','Não selecione o primeiro slot','Primeiro slot selecionado',None),
    ('center_slot','Só os três slots centrais','Slot fora das posições 4 a 6',None),
    ('shield','Sem escudo nas mãos','Escudo equipado',None),
    ('sword','Não segure espadas','Espada na mão principal',None),
    ('axe','Não segure machados','Machado na mão principal',None),
    ('pickaxe','Não segure picaretas','Picareta na mão principal',None),
    ('bow','Não segure arcos','Arco na mão principal',None),
    ('food','Não segure comida','Alimento na mão principal',None),
    ('blocks','Não segure blocos de construção','Bloco de construção na mão',None),
    ('stack','Segure só um por vez','Pilha de dois ou mais itens na mão',None),
    ('free_slot','Deixe espaço na barra','Nove slots ocupados',None),
    ('health','Mantenha mais de 3 corações','Vida em 6 pontos ou menos',None),
    ('hunger','Mantenha a fome acima de 6','Barra de alimentação em 6 ou menos',None),
    ('height','Fique abaixo de Y 128','Altitude de 128 ou mais',None),
    ('depth','Não desça de Y 0','Altitude negativa',None),
    ('edge','Evite a borda','A menos de 8 blocos da borda',None),
    ('grass','Não pise na grama','Bloco de grama sob os pés',None),
    ('stone','Não pise em pedra','Pedra sob os pés',None),
    ('wood','Não pise em madeira','Tábuas ou troncos sob os pés',None),
    ('sky','Sem teto baixo','Bloco a dois metros acima dos pés',None),
    ('roof','Fique sob um bloco','Espaço livre a dois metros acima dos pés',None),
]
# Remove obsolete generated rules from the previous catalog before packaging.
for retired in ('climb','sleep','barrel','anvil','bell','blast','breed','brewing','cake',
                'elytra','enchant','enderchest','fishing','grindstone','horse','lectern',
                'minecart','record','shulker','smithing','smoker','stonecutter','talk','trade'):
    for folder in ('config/laws','modes/random_laws/announce','modes/random_laws/baseline',
                   'modes/random_laws/candidate','modes/random_laws/check','modes/random_laws/violation'):
        (root / f'data/{ns}/function/{folder}/{retired}.mcfunction').unlink(missing_ok=True)
stats = {'mb_'+key:'minecraft.custom:minecraft.'+stat for key,_,_,stat in laws if stat}
stats.update(mb_consume='dummy',mb_place='dummy',mb_slot='dummy',mb_change='dummy',mb_measure='dummy')
objectives.update(stats,mb_order='dummy',mb_still='dummy',mb_moved='dummy')
for flag in ('is_in_water','is_on_fire','is_on_ground'):
    write('data/minecraft_but/predicate/'+flag+'.json',json.dumps({
        'condition':'minecraft:entity_properties','entity':'this','predicate':{'flags':{flag:True}}
    }))
write('data/minecraft_but/tags/block/air.json',json.dumps({
    'values':['minecraft:air','minecraft:cave_air','minecraft:void_air']
}))
write('data/minecraft_but/tags/item/building.json',json.dumps({
    'values':['#minecraft:planks','#minecraft:logs','minecraft:stone','minecraft:cobblestone','minecraft:dirt','minecraft:sand','minecraft:gravel','minecraft:deepslate','minecraft:cobbled_deepslate']
}))
for key,trigger,number in [('consume','consume_item',21),('place','placed_block',22)]:
    write(f'data/{ns}/advancement/{key}.json',json.dumps({
        'criteria':{'event':{'trigger':'minecraft:'+trigger}},
        'rewards':{'function':ns+':modes/random_laws/event/'+key}
    }))
    fn('modes/random_laws/event/'+key,f'advancement revoke @s only ~:{key}',
       f'execute if entity @s[tag=mb_live] if score #mb_state mb matches 3 if score #mb_mode mb matches 3 if score #mb_rule mb matches {number} if score #mb_grace_ticks mb matches 0 run scoreboard players set @s mb_{key} 1')
law_path = 'modes/random_laws/'
fn(law_path+'init',*[f'scoreboard objectives add {k} {v}' for k,v in stats.items()],
   *[setv('allow_'+key,1) for key,_,_,_ in laws],setv('enabled',len(laws)),
   'execute unless score #mb_spacing mb matches 1.. run scoreboard players set #mb_spacing mb 8',
   'execute unless score #mb_grace mb matches 1.. run scoreboard players set #mb_grace mb 5',
   'execute if score #mb_grace mb >= #mb_interval mb run scoreboard players set #mb_grace mb 1',
   'execute if score #mb_capacity mb matches 20 run scoreboard players set #mb_capacity mb 500',
   setv('rule',0),setv('grace_ticks',0),'data modify storage ~:meta laws set value 1b','data modify storage ~:meta catalog50 set value 1b')
fn(law_path+'upgrade',*[f'scoreboard objectives add {key} {value}' for key,value in stats.items() if key not in {'mb_jump','mb_sprint','mb_crouch','mb_no_damage','mb_drop','mb_hurt','mb_fall','mb_chest'}],
   *[setv('allow_'+key,1) for key,_,_,_ in laws if key not in {'jump','sprint','crouch','empty_hand','no_armor','no_damage','dry','move','drop','chest','hurt','offhand','fire','fall'}],
   setv('enabled',0),*[when('allow_'+key,'1',add('enabled')) for key,_,_,_ in laws],
   'scoreboard objectives remove mb_climb','scoreboard objectives remove mb_sleep',
   'data modify storage ~:meta catalog50 set value 1b')
fn(law_path+'clear',setv('rule',0),setv('grace_ticks',0),'data remove storage ~:meta rule','data remove storage ~:laws positions','data remove storage ~:laws rotations',
   'data remove storage ~:args draw','data remove storage ~:args id')
fn('config/laws',call('config/laws/page/1'))
for page in range(1,6):
    options = laws[(page-1)*10:page*10]
    fn(f'config/laws/page/{page}',say([f'Random Laws • {page}/5 • 1 = ativa, 0 = desligada • ',score('enabled'),' habilitadas']),
       *[say([part for key,label,_,_ in options[start:start+2]
          for part in [button(label,'config/laws/'+key),' ',score('allow_'+key)]])
         for start in range(0,len(options),2)],
       say([button(str(n),f'config/laws/page/{n}') for n in range(1,6)]+[button('Ativar todas','config/laws/all')]))
fn('config/laws/all',guard('0..1'),*[setv('allow_'+key,1) for key,_,_,_ in laws],setv('enabled',len(laws)),call('config/laws'))
for index,(key,label,reason,stat) in enumerate(laws,1):
    enabled='allow_'+key
    fn('config/laws/'+key,guard('0..1'),
       f'execute if score #mb_{enabled} mb matches 1 if score #mb_enabled mb matches 1 run return run '+say('Mantenha pelo menos uma lei ativa.'),
       when(enabled,'1','scoreboard players remove #mb_enabled mb 1'),when(enabled,'0',add('enabled')),
       add(enabled),when(enabled,'2',setv(enabled,0)),say([label+' • ',score(enabled)]))
    fn(law_path+'announce/'+key,f'data modify storage ~:meta rule set value "{label}"',
       'title @a[tag=mb_member] title '+json.dumps(label,ensure_ascii=False),
       say(['Nova lei • '+label+' | Tolerância: ',score('grace'),' s'],members))
    fn(law_path+'violation/'+key,say(['Infração de ',dict(selector='@s'),' • '+label+' — '+reason],members),call('core/lose'))
    subject = '@a[tag=mb_live]'
    fail = f'function ~:{law_path}violation/{key}'
    baseline = None
    if stat or key in ('place','consume'):
        test=f'execute as @a[tag=mb_live,scores={{mb_{key}=1..}}] run {fail}'
        baseline=f'scoreboard players set {subject} mb_{key} 0'
    elif key in ('empty_hand','offhand','no_armor','hold','bow','sword','axe','pickaxe','food','blocks','stack'):
        slot={'offhand':'weapon.offhand','no_armor':'armor.*'}.get(key,'weapon.mainhand')
        item={'bow':'minecraft:bow','sword':'#minecraft:swords','axe':'#minecraft:axes','pickaxe':'#minecraft:pickaxes','food':'*[minecraft:food]','blocks':'#minecraft_but:building','stack':'*[count~{min:2}]'}.get(key,'*')
        condition='unless' if key=='hold' else 'if'
        test=f'execute as {subject} {condition} items entity @s {slot} {item} run {fail}'
    elif key=='shield':
        test=f'execute as {subject} if items entity @s weapon.* minecraft:shield run {fail}'
    elif key in ('sky','roof'):
        condition='unless' if key=='sky' else 'if'
        test=f'execute as {subject} at @s {condition} block ~ ~2 ~ #minecraft_but:air run {fail}'
    elif key in ('dry','fire','ground'):
        flag={'dry':'is_in_water','fire':'is_on_fire','ground':'is_on_ground'}[key]
        condition='unless' if key in ('ground',) else 'if'
        test=f'execute as {subject} at @s {condition} predicate ~:{flag} run {fail}'
    elif key in ('grass','stone','wood'):
        blocks={'grass':['minecraft:grass_block'],'stone':['minecraft:stone'],'wood':['#minecraft:logs','#minecraft:planks']}[key]
        test=[f'execute as {subject} at @s if block ~ ~-0.01 ~ {block} run {fail}' for block in blocks]
    elif key in ('height','depth','hunger','health','look_down','look_up','first_slot','center_slot','free_slot','near','alone'):
        read = {
            'height':('data get entity @s Pos[1]','128..'),
            'depth':('data get entity @s Pos[1]','..-1'),
            'hunger':('data get entity @s foodLevel','..6'),
            'health':('data get entity @s Health 100','..600'),
            'look_down':('data get entity @s Rotation[1] 1000','45000..'),
            'look_up':('data get entity @s Rotation[1] 1000','..-45000'),
            'first_slot':('data get entity @s SelectedItemSlot','0'),
            'center_slot':('data get entity @s SelectedItemSlot','3..5'),
            'free_slot':('execute if items entity @s hotbar.* *','9'),
            'near':('execute if entity @a[tag=mb_live,distance=..3,limit=2]','2'),
            'alone':('execute if entity @a[tag=mb_live,distance=..12,limit=2]','1'),
        }
        source,limits = read[key]
        condition='unless' if key=='center_slot' else 'if'
        fn(law_path+'read/'+key,f'execute store result score @s mb_measure run {source}',
           f'execute {condition} score @s mb_measure matches {limits} run {fail}')
        test=f'execute as {subject} at @s run function ~:{law_path}read/{key}'
    elif key in ('slot_lock','slot_move'):
        fn(law_path+'baseline/'+key,f'execute as {subject} store result score @s mb_slot run data get entity @s SelectedItemSlot',
           f'scoreboard players set {subject} mb_change 0')
        fn(law_path+'read/'+key,'execute store result score @s mb_measure run data get entity @s SelectedItemSlot',
           *(['execute unless score @s mb_measure = @s mb_slot run '+fail] if key=='slot_lock' else [
           'execute unless score @s mb_measure = @s mb_slot run scoreboard players set @s mb_change 0',
           'execute if score @s mb_measure = @s mb_slot run scoreboard players add @s mb_change 1',
           'scoreboard players operation @s mb_slot = @s mb_measure',
           'execute if score @s mb_change matches 100.. run '+fail]))
        test=f'execute as {subject} run function ~:{law_path}read/{key}'
    elif key=='edge':
        fn(law_path+'read/edge',call('core/distance'),op('edge','half'),'scoreboard players remove #mb_edge mb 8',
           'execute if score @s mb_x > #mb_edge mb run '+fail)
        test=f'execute as {subject} run function ~:{law_path}read/edge'
    elif key in ('move','turn'):
        test=f'execute as {subject} run function ~:{law_path}position'
    else:
        raise ValueError(key)
    fn(law_path+'check/'+key,*(test if isinstance(test,list) else [test]))
    if baseline:
        fn(law_path+'baseline/'+key,baseline)
fn(law_path+'baseline',
   *[when('rule',index,call(law_path+'baseline/'+key)) for index,(key,_,_,stat) in enumerate(laws,1) if stat or key in ('place','consume','slot_lock','slot_move')],
   when('rule',8,'scoreboard players set @a[tag=mb_live] mb_still 0'),
   when('rule',8,'data remove storage ~:laws positions'),
   when('rule',27,'data remove storage ~:laws rotations'),
   when('rule',27,'scoreboard players set @a[tag=mb_live] mb_moved 0'),
   when('rule',8,'execute as @a[tag=mb_live] run function ~:modes/random_laws/position'),
   when('rule',27,'execute as @a[tag=mb_live] run function ~:modes/random_laws/position'))
fn(law_path+'position','execute store result storage ~:args id int 1 run scoreboard players get @s mb_id',
   when('rule',27,'return run function ~:modes/random_laws/rotation with storage ~:args'),
   'function ~:modes/random_laws/motion with storage ~:args')
fn(law_path+'rotation','$execute if data storage ~:laws rotations.p$(id) store success score @s mb_moved run data modify storage ~:laws rotations.p$(id) set from entity @s Rotation',
   '$execute unless data storage ~:laws rotations.p$(id) run data modify storage ~:laws rotations.p$(id) set from entity @s Rotation',
   'execute if score @s mb_moved matches 1 run function ~:modes/random_laws/violation/turn')
fn(law_path+'motion','$execute store success score @s mb_moved run data modify storage ~:laws positions.p$(id) set from entity @s Pos',
   'execute if score @s mb_moved matches 1 run scoreboard players set @s mb_still 0',
   'execute if score @s mb_moved matches 0 run scoreboard players add @s mb_still 1',
   'execute if score @s mb_still matches 100.. run function ~:modes/random_laws/violation/move')
fn(law_path+'check',*[when('rule',f'{start+1}..{start+10}',call(law_path+f'check/page{start//10+1}')) for start in range(0,len(laws),10)])
for start in range(0,len(laws),10):
    fn(law_path+f'check/page{start//10+1}',*[when('rule',index,call(law_path+'check/'+key))
       for index,(key,_,_,_) in enumerate(laws[start:start+10],start+1)])
fn(law_path+'draw',op('choices','enabled'),
   'execute if score #mb_enabled mb matches 2.. if score #mb_rule mb matches 1.. run scoreboard players remove #mb_choices mb 1',
   'execute store result storage ~:args draw int 1 run scoreboard players get #mb_choices mb',
   setv('draw',1),when('choices','2..','function ~:modes/random_laws/random with storage ~:args'),
   setv('selected',0),
   *[f'execute if score #mb_allow_{key} mb matches 1 unless score #mb_rule mb matches {index} run function ~:modes/random_laws/candidate/{key}' for index,(key,_,_,_) in enumerate(laws,1)],
   'execute if score #mb_enabled mb matches 1 if score #mb_rule mb matches 1.. run scoreboard players operation #mb_selected mb = #mb_rule mb',
   op('rule','selected'),op('grace_ticks','grace'),op('grace_ticks','tps','*'),
   *[when('rule',index,call(law_path+'announce/'+key)) for index,(key,_,_,_) in enumerate(laws,1)],
   when('sound','1','execute as @a[tag=mb_member] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5'))
fn(law_path+'random','$execute store result score #mb_draw mb run random value 1..$(draw)')
for index,(key,_,_,_) in enumerate(laws,1):
    fn(law_path+'candidate/'+key,'scoreboard players remove #mb_draw mb 1',when('draw','0',setv('selected',index)))
fn(law_path+'tick','scoreboard players remove #mb_grace_ticks mb 1',when('grace_ticks','0',call(law_path+'baseline')))
fn(law_path+'ui',op('remaining','grace_ticks'),op('remaining','tps','/'),
   when('grace_ticks','1..','bossbar set ~:clock name '+json.dumps([dict(nbt='rule',storage=ns+':meta'),' | Tolerância: ',score('remaining'),' s | Nova lei em ',score('left'),' s'])),
   when('grace_ticks','0','bossbar set ~:clock name '+json.dumps([dict(nbt='rule',storage=ns+':meta'),' | Lei ativa | Nova lei em ',score('left'),' s'])))

def count(tag):
    return f'execute store result score #mb_count mb if entity @a[tag=mb_{tag}]'

fn('version',say(title+' • v0.5.0 • Java 1.21.11'))
fn('exclude',guard('1..4'),
   'execute unless entity @s[type=player] run return run '+say('Use /execute as <jogador> run function minecraft_but:exclude'),
   'execute if entity @s[tag=mb_member] run title @s reset',
   'execute if entity @s[tag=mb_member] run function ~:core/restore',
   'scoreboard players operation @s mb_excluded = #mb_session mb',
   'scoreboard players reset @s mb_join','scoreboard players reset @s mb_watch',
   when('state','1',count('member')),when('state','2..4',count('live')),
   when('state','2..4','bossbar set ~:clock players @a[tag=mb_member]'),
   say('Você foi excluído desta partida.'))
fn('include',guard('1..4'),
   'execute unless entity @s[type=player] run return run '+say('Use /execute as <jogador> run function minecraft_but:include'),
   'scoreboard players reset @s mb_excluded',
   say('Exclusão removida. Use /trigger mb_join nas inscrições ou /trigger mb_watch durante o jogo.'))
fn('load','execute unless data storage ~:meta ready run function ~:init',
   'execute unless data storage ~:meta exclusions run function ~:core/exclusions',
   'execute unless data storage ~:meta surprise run function ~:core/surprise_init',
   'execute unless data storage ~:meta laws run function ~:modes/random_laws/init',
   'execute unless data storage ~:meta catalog50 run function ~:modes/random_laws/upgrade',
   'execute unless data storage ~:meta groups run function ~:modes/inventory_swap/groups/init',
   'execute if score #mb_state mb matches 3 if score #mb_mode mb matches 3 run function ~:modes/random_laws/baseline',
   'execute if score #mb_state mb matches 3..4 unless score #mb_alert mb matches 1.. run scoreboard players operation #mb_alert mb = #mb_warning mb',
   when('state','6',say('Recuperação pendente. Consulte o registro minecraft_but:round record.', '@a[tag=mb_live]')))
fn('core/exclusions','scoreboard objectives add mb_excluded dummy','data modify storage ~:meta exclusions set value 1b')
fn('init',*[f'scoreboard objectives add {k} {v}' for k,v in objectives.items() if k!='mb_excluded' and k not in stats],'team add mb_game','bossbar add ~:clock "Minecraft, But..."',*[setv(k,v) for k,v in dict(state=0,mode=0,count=0,session=0,x=0,z=0,round=0,elapsed=0,tps=20,two=2,minute=60,neg=-1,center=0).items()],call('config/preset/default'),'data modify storage ~:meta ready set value 1b')
fn('uninstall',guard('0'),'execute if entity @a[tag=mb_restore] run return run '+say('Aguarde a restauração dos jogadores.'),'bossbar remove ~:clock','team remove mb_game',*[f'scoreboard objectives remove {k}' for k in objectives],'data remove storage ~:meta ready','data remove storage ~:meta mode','data remove storage ~:meta exclusions','data remove storage ~:meta surprise','data remove storage ~:meta laws','data remove storage ~:meta catalog50','data remove storage ~:meta groups','data remove storage ~:meta rule','data remove storage ~:args minutes','data remove storage ~:args seconds',say('Remova o ZIP antes do próximo /reload.'))
fn('menu',say([dict(text=title,color='gold'),button('Position Swap','setgame/position_swap'),button('Inventory Swap','setgame/inventory_swap'),button('Random Laws','setgame/random_laws')]),call('status'),say([button(a,b) for a,b in [('Inscrições','open'),('Iniciar','start'),('Pausar','pause'),('Retomar','resume'),('Trocar / próxima lei','swap_now'),('Parar','stop'),('Configurar','config/menu'),('Ajuda','help')]]))
fn('status',say(['Modo: ',dict(nbt='mode',storage='minecraft_but:meta'),' | Fase: ',score('state'),' | Jogadores: ',score('count'),' | Rodadas: ',score('round'),' | Diâmetro: ',score('size')]),call('config/show'),'execute if data storage ~:meta rule run '+say(['Lei: ',dict(nbt='rule',storage=ns+':meta')]))
fn('help',say('Position Swap: posições • Inventory Swap: itens • Random Laws: obedeça à lei. 0 Livre • 1 Inscrições • 2 Preparação • 3 Jogo • 4 Pausa • 5 Encerramento • 6 Recuperação. Use /trigger mb_join, /trigger mb_leave ou /trigger mb_watch. Operador: /execute as <jogador> run function minecraft_but:exclude ou minecraft_but:include.'))
for index,mode in enumerate(['Position Swap','Inventory Swap','Random Laws'],1):
    fn('setgame/'+mode.lower().replace(' ','_'),guard('0..1'),call('modes/random_laws/clear'),setv('mode',index),f'data modify storage ~:meta mode set value "{mode}"',say(mode+' selecionado.'))
config=dict(prep=300,interval=60,warning=10,border=1,initial=1200,step=50,minimum=50,pvp=1,spread=0,sound=1,capacity=500,grace=5,spacing=8,groups=0,group_size=10)
# Every group is a self-contained permutation. No inventory snapshot lives
# across ticks. Pending players are selected only when their turn arrives.
group_path = 'modes/inventory_swap/groups/'
fn('config/groups',guard('0..1'),add('groups'),when('groups','2',setv('groups',0)),call('config/show'))
fn(group_path+'init',setv('groups',0),setv('group_size',10),setv('batching',0),'data modify storage ~:meta groups set value 1b')
fn(group_path+'reset',setv('batching',0),setv('group_wait',0),'tag @a[tag=mb_pending] remove mb_pending',
   'tag @a[tag=mb_batch] remove mb_batch','data remove storage ~:args take')
fn(group_path+'begin',setv('batching',1),setv('group_number',0),
   'tag @a[tag=mb_live] add mb_pending',
   'bossbar set ~:clock name "INVENTORY SWAP • TROCAS EM GRUPOS"',
   'bossbar set ~:clock max 20','bossbar set ~:clock value 20',call(group_path+'next'))
fn(group_path+'next',
   'execute store result score #mb_pending mb if entity @a[tag=mb_live,tag=mb_pending]',
   when('pending','0','return run function ~:modes/inventory_swap/groups/finish'),
   when('pending','1','return run function ~:modes/inventory_swap/groups/alone'),
   op('take','group_size'),'scoreboard players operation #mb_take mb < #mb_pending mb',
   op('remaining','pending'),op('remaining','take','-'),
   when('remaining','1','scoreboard players remove #mb_take mb 1'),
   'execute store result storage ~:args take int 1 run scoreboard players get #mb_take mb',
   'function ~:modes/inventory_swap/groups/select with storage ~:args',
   'execute store result score #mb_batch_size mb if entity @a[tag=mb_batch,tag=mb_live]',
   'execute unless score #mb_batch_size mb = #mb_take mb run return run function ~:core/round/fail',
   add('group_number'),call('core/round/transfer'))
fn(group_path+'select','$tag @a[tag=mb_live,tag=mb_pending,sort=random,limit=$(take)] add mb_batch')
fn(group_path+'complete',setv('state',3),'tag @a[tag=mb_batch] remove mb_pending',
   'tag @a[tag=mb_batch] remove mb_batch',
   'execute unless entity @a[tag=mb_live,tag=mb_pending] run return run function ~:modes/inventory_swap/groups/finish',
   setv('group_wait',20),'bossbar set ~:clock value 20',
   'bossbar set ~:clock name '+json.dumps(['Inventory Swap • Grupo ',score('group_number'),' concluído • Próximo em 1 s']))
fn(group_path+'tick',add('elapsed'),'scoreboard players remove #mb_group_wait mb 1',
   'execute store result bossbar ~:clock value run scoreboard players get #mb_group_wait mb',
   when('group_wait','0','return run function ~:modes/inventory_swap/groups/next'))
fn(group_path+'alone',say('Último jogador sem parceiro. Seu inventário foi preservado.', '@a[tag=mb_live,tag=mb_pending]'),
   call(group_path+'finish'))
fn(group_path+'finish',call(group_path+'reset'),call('core/round/finish'))

fn('core/surprise_init',setv('surprise',1),setv('quick',0),'data modify storage ~:meta surprise set value 1b')
for name,values in [('default',{}),('large_event',dict(initial=6000,step=100,minimum=256,spacing=32,spread=1)),('friends',dict(initial=256,step=20,minimum=32)),('quick_test',dict(prep=15,interval=15,initial=128,step=8,minimum=32))]:
    # The operator can override these measured event defaults with config/set.
    event_capacity = [when('mode','1',setv('capacity',300)),when('mode','2',setv('capacity',50))] if name=='large_event' else []
    fn('config/preset/'+name,guard('0..1'),*[setv(k,v) for k,v in (config|values).items()],
       *event_capacity,setv('quick',int(name=='quick_test')),setv('surprise',1),op('size','initial'),call('config/show'))
fn('config/show',say([part for k in config for part in [' '+k+'=',score(k)]]),say(['Centro: ',score('x'),' / ',score('z')]),
   when('mode','1',say('Position Swap • referência para eventos: até 300.')),
   when('mode','2',say('Inventory Swap • referência para eventos: até 50.')),
   when('groups','1',say(['Inventory Swap • grupos de até ',score('group_size'),' • 1 s entre grupos.'])),
   when('groups','0',say('Inventory Swap • troca simultânea.')),
   when('mode','3',say('Random Laws • capacidade: até 500.')),
   when('surprise','0',say('Inventory Swap: intervalo fixo.')),
   when('surprise','1',say('Inventory Swap: surpresa. Aviso de 5 s. Intervalo e aviso configurados acima valem para o relógio fixo.')),
   when('surprise','1','execute if score #mb_quick mb matches 1 run '+say('Sorteio: 10 a 20 s.')),
   when('surprise','1','execute if score #mb_quick mb matches 0 run '+say('Sorteio: 1 a 5 minutos.')))
fn('config/menu',call('config/show'),say([button(n,'config/preset/'+n) for n in ['default','friends','quick_test','large_event']]+[button('Centro aqui','config/set_center')]),say([button(k,'config/'+k) for k in ['pvp','border','spread','sound']]+[button('Surpresa de inventário','config/surprise'),button('Troca em grupos','config/groups'),button('Leis','config/laws')]),say('Ajuste números com /function minecraft_but:config/set {key:"interval",value:60}'))
for k in ['pvp','border','spread','sound','surprise']:
    fn('config/'+k,guard('0..1'),f'scoreboard players add #mb_{k} mb 1',when(k,'2',setv(k,0)),call('config/show'))
fn('config/set_center',guard('0..1'),'execute unless dimension minecraft:overworld run return run '+say('Escolha o centro no Overworld.'), 'execute store result score #mb_x mb run data get entity @s Pos[0]','execute store result score #mb_z mb run data get entity @s Pos[2]',call('config/center'))
fn('config/center',setv('center',1),call('config/show'))
fn('config/coordinates',guard('0..1'),'scoreboard players reset #mb_cx mb','scoreboard players reset #mb_cz mb','$scoreboard players set #mb_cx mb $(x)','$scoreboard players set #mb_cz mb $(z)',*[f'execute unless score #mb_c{k} mb matches -29980000..29980000 run return run '+say('Centro inválido.') for k in 'xz'],op('x','cx'),op('z','cz'),call('config/center'))
ranges=dict(prep='1..86400',interval='5..86400',warning='4..86399',initial='32..30000',step='1..30000',minimum='32..30000',capacity='2..500',grace='1..86399',spacing='1..128',group_size='3..20')
fn('config/set',guard('0..1'),'scoreboard players reset #mb_candidate mb','$scoreboard players set #mb_candidate mb $(value)','data remove storage ~:meta key','$data modify storage ~:meta key set value "$(key)"',*[f'execute if data storage ~:meta {{key:"{key}"}} run return run function ~:config/value/{key}' for key in ranges],say('Chave inválida.'))
for key,limits in ranges.items():
    checks=[]
    for left,cmp,right in [('warning','<','interval'),('grace','<','interval'),('minimum','<=','initial'),('step','<=','initial')]:
        if key in (left,right):
            a,b=['candidate' if x==key else x for x in [left,right]]
            checks.append(f'execute unless score #mb_{a} mb {cmp} #mb_{b} mb run return run '+say('Valor incompatível.'))
    fn('config/value/'+key,'execute unless score #mb_candidate mb matches '+limits+' run return run '+say('Fora da faixa.'),*checks,op(key,'candidate'),op('size','initial'),call('config/show'))

fn('tick','execute as @a[tag=mb_member] unless score @s mb_session = #mb_session mb run function ~:core/restore',
   'execute if score #mb_state mb matches 0 as @a[tag=mb_member] run function ~:core/restore',
   when('state','1',call('core/lobby')),when('state','2..4',call('core/game')))
fn('open',guard('0'),'execute if score #mb_mode mb matches 0 run return run '+say('Escolha o modo.'),add('session'),setv('state',1),setv('count',0),say('Inscrições abertas. Use /trigger mb_join.','@a'))
fn('core/lobby','execute as @a[scores={mb_leave=1},tag=mb_member] run function ~:core/restore',count('member'),
   'execute as @a[scores={mb_join=1},tag=!mb_member] run function ~:core/join',
   'scoreboard players reset @a[scores={mb_join=..-1}] mb_join','scoreboard players reset @a[scores={mb_join=1..}] mb_join','scoreboard players reset @a[scores={mb_leave=..-1}] mb_leave','scoreboard players reset @a[scores={mb_leave=1..}] mb_leave',
   'execute as @a[tag=!mb_member] unless score @s mb_excluded = #mb_session mb unless score @s mb_join matches 0 run scoreboard players enable @s mb_join','scoreboard players enable @a[tag=mb_member] mb_leave')
fn('admin/add',guard('1'),call('core/join'))
fn('admin/remove',guard('1'),'execute if entity @s[tag=mb_member] run function ~:core/restore',count('member'))
fn('core/join','execute if score @s mb_excluded = #mb_session mb run return run '+say('Você está excluído desta partida.'),
   'execute unless entity '+eligible+' run return run '+say('Entre em Survival, vivo e sem equipe.'),
   'execute unless dimension minecraft:overworld run return run '+say('Entre no Overworld.'),
   'execute if entity @s[tag=mb_member] run return 0',
   'execute if score #mb_count mb >= #mb_capacity mb run return run '+say('Partida cheia.'),
   'tag @s add mb_member','scoreboard players operation @s mb_session = #mb_session mb',add('count'),say('Inscrição confirmada.'))
fn('core/restore','execute if entity @s[tag=mb_restore,gamemode=spectator] run gamemode survival @s','execute if entity @s[team=mb_game] run team leave @s',
   *[f'tag @s remove mb_{tag}' for tag in ['member','live','restore','pool','watch','lost','source','pending','batch']],
   *[f'scoreboard players reset @s {key}' for key in objectives if key!='mb'])
fn('start',guard('1'),count('member'),when('count','..1','return run '+say('São necessários dois inscritos online.')),
   'execute if score #mb_count mb > #mb_capacity mb run return run '+say('Capacidade excedida.'),
   setv('ok',1),'execute as @a[tag=mb_member] unless entity '+eligible+' run scoreboard players set #mb_ok mb 0',when('ok','0','return run '+say('Todos precisam estar vivos, em Survival e sem equipe.')),
   'execute as @a[tag=mb_member] unless dimension minecraft:overworld run scoreboard players set #mb_ok mb 0',when('ok','0','return run '+say('Todos precisam estar no Overworld.')),
   'execute as @a[tag=mb_member] unless score @s mb_session = #mb_session mb run scoreboard players set #mb_ok mb 0',when('ok','0','return run '+say('Aguarde a atualização das inscrições.')),
   'execute if score #mb_center mb matches 0 unless entity @s[type=player] run return run '+say('Defina o centro.'),
   when('center','0',call('config/set_center')),when('center','0','return 0'),
   op('size','initial'),op('half','size'),op('half','two','/'),
   when('spread','1',call('core/spread')),when('spread','1','execute unless score #mb_ok mb matches 1 run return run '+say('Falha ao espalhar. Confira a região.')),
   setv('state',2),'title @a[tag=mb_member] times 0 15 5',setv('round',0),setv('elapsed',0),setv('id',0),
   'team modify mb_game friendlyFire false','team join mb_game @a[tag=mb_member]',
   'execute as @a[tag=mb_member] run function ~:core/activate',op('previous_count','count'),
   'scoreboard players reset @a mb_join','scoreboard players reset @a mb_leave',
   'bossbar set ~:clock players @a[tag=mb_member]',setv('hidden',0),op('left','prep'),call('core/clock/init'),say('Preparação iniciada.',members))
fn('core/spread',*[f'execute store result storage ~:args {k} int 1 run scoreboard players get #mb_{k} mb' for k in ['x','z','half','spacing']],
   'execute store success score #mb_ok mb run function ~:core/spread_at with storage ~:args')
fn('core/spread_at','$return run execute in minecraft:overworld run spreadplayers $(x) $(z) $(spacing) $(half) false @a[tag=mb_member]')
fn('core/activate','advancement revoke @s only ~:consume','advancement revoke @s only ~:place',add('id'),'scoreboard players operation @s mb_id = #mb_id mb','tag @s add mb_live','tag @s add mb_restore','scoreboard players set @s mb_death 0','scoreboard players set @s mb_quit 0')
fn('core/game','execute as @a[tag=mb_live] if score @s mb_quit matches 1.. run function ~:core/lose',
   'execute as @a[tag=mb_live] if score @s mb_death matches 1.. run function ~:core/lose',
   'execute as @a[tag=mb_live] unless entity @s[gamemode=survival,team=mb_game] run function ~:core/lose',
   'execute as @a[tag=mb_live] unless dimension minecraft:overworld run function ~:core/lose',
   'execute if entity @a[tag=mb_member,scores={mb_leave=1}] run scoreboard players set #mb_previous_count mb -1',
   'execute as @a[tag=mb_member,scores={mb_leave=1}] run function ~:core/restore',
   'execute as @a[tag=!mb_member,scores={mb_watch=1},gamemode=survival,team=] unless score @s mb_excluded = #mb_session mb if dimension minecraft:overworld run function ~:core/watch',
   'scoreboard players reset @a[scores={mb_leave=1..}] mb_leave','scoreboard players reset @a[scores={mb_leave=..-1}] mb_leave','scoreboard players reset @a[scores={mb_watch=1..}] mb_watch','scoreboard players reset @a[scores={mb_watch=..-1}] mb_watch','scoreboard players enable @a[tag=mb_member] mb_leave','execute as @a[tag=!mb_member] unless score @s mb_excluded = #mb_session mb unless score @s mb_watch matches 0 run scoreboard players enable @s mb_watch',
   'execute if score #mb_state mb matches 3 if score #mb_mode mb matches 3 if score #mb_grace_ticks mb matches 0 run function ~:modes/random_laws/check',
   'gamemode spectator @a[tag=mb_lost,gamemode=survival,nbt=!{Health:0.0f}]',
   count('live'),when('count','..1','return run function ~:core/result'),
   'execute unless score #mb_count mb = #mb_previous_count mb run bossbar set ~:clock players @a[tag=mb_member]',op('previous_count','count'),when('state','4','return 0'),when('batching','1','return run function ~:modes/inventory_swap/groups/tick'),call('core/clock/tick'))
fn('core/watch','tag @s add mb_member','tag @s add mb_restore','tag @s add mb_watch','bossbar set ~:clock players @a[tag=mb_member]','scoreboard players operation @s mb_session = #mb_session mb','gamemode spectator @s')
fn('core/lose','tag @s remove mb_live','tag @s add mb_lost',say(['Eliminado: ',dict(selector='@s')],members))
fn('core/result',when('count','0',say('Empate.',members)),when('count','1',say(['Vitória de ',dict(selector=live)],members)),say(['Duração em ticks: ',score('elapsed'),' | Rodadas: ',score('round')],members),call('core/end'))
fn('stop',guard('1..4'),call('core/end'))
fn('core/end',setv('state',5),'bossbar set ~:clock players','title @a[tag=mb_member] reset','execute as @a[tag=mb_member] run function ~:core/restore',call('modes/random_laws/clear'),call(group_path+'reset'),'team empty mb_game','scoreboard players reset @a mb_join','scoreboard players reset @a mb_watch','scoreboard players reset @a mb_leave',add('session'),setv('count',0),setv('state',0))
fn('pause',guard('2..3'),op('previous','state'),setv('state',4),'bossbar set ~:clock name "PAUSA"')
fn('resume',guard('4'),op('state','previous'),'execute if score #mb_mode mb matches 3 if score #mb_state mb matches 3 run function ~:modes/random_laws/baseline',call('core/clock/ui'))
fn('swap_now',guard('3'),when('batching','1','return run '+say('Aguarde o fim dos grupos.')),'execute if score #mb_mode mb matches 3 if score #mb_grace_ticks mb matches 0 run function ~:modes/random_laws/check',call('core/round/start'))
fn('core/clock/interval',op('left','interval'),op('alert','warning'),setv('hidden',0),
   'execute if score #mb_mode mb matches 2 if score #mb_surprise mb matches 1 run function ~:modes/inventory_swap/surprise',
   call('core/clock/init'))
fn('modes/inventory_swap/surprise',setv('hidden',1),setv('alert',5),
   when('quick','0','execute store result score #mb_left mb run random value 60..300'),
   when('quick','1','execute store result score #mb_left mb run random value 10..20'))
fn('core/clock/init',op('ticks','left'),op('ticks','tps','*'),
   when('hidden','1','bossbar set ~:clock max 100'),
   when('hidden','1','bossbar set ~:clock value 100'),
   when('hidden','0','execute store result bossbar ~:clock max run scoreboard players get #mb_ticks mb'),
   when('hidden','0','execute store result bossbar ~:clock value run scoreboard players get #mb_ticks mb'),call('core/clock/ui'))
fn('core/clock/tick',add('elapsed'),'scoreboard players remove #mb_ticks mb 1',
   when('hidden','0','execute store result bossbar ~:clock value run scoreboard players get #mb_ticks mb'),
   when('grace_ticks','1..',call('modes/random_laws/tick')),
   op('remainder','ticks'),op('remainder','tps','%'),when('remainder','0',call('core/clock/second')))
fn('core/clock/second',op('left','ticks'),op('left','tps','/'),
   'execute if score #mb_state mb matches 2 if score #mb_left mb matches 0 run return run function ~:core/clock/active',
   when('left','0','return run function ~:core/round/start'),
   when('state','3','execute if score #mb_left mb = #mb_alert mb run function ~:core/clock/warn'),

   when('state','3','execute if score #mb_left mb matches 1..3 run title @a[tag=mb_member] title {"score":{"name":"#mb_left","objective":"mb"}}'),
   when('border','1','execute as @a[tag=mb_live] run function ~:core/border'),call('core/clock/ui'))
fn('core/clock/active',setv('state',3),when('pvp','1','team modify mb_game friendlyFire true'),when('mode','3',call('modes/random_laws/draw')),call('core/clock/interval'))
fn('core/clock/warn',setv('hidden',0),when('mode','3',say(['Nova lei em ',score('left'),' s!'],members)),when('mode','1..2',say(['Troca em ',score('left'),' s!'],members)),when('mode','2',say('Guarde o item do cursor e feche as telas. Só os 41 slots serão trocados.',members)),when('sound','1','execute as @a[tag=mb_member] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5'))
fn('core/clock/ui','title @a[tag=mb_member] actionbar '+json.dumps(['Vivos: ',score('count'),' | Rodada: ',score('round'),' | ',dict(nbt='mode',storage=ns+':meta')]),
   when('batching','1','return run bossbar set ~:clock name "INVENTORY SWAP • TROCAS EM GRUPOS"'),
   when('hidden','1','return run bossbar set ~:clock name "INVENTORY SWAP • TROCA SURPRESA"'),
   'execute if score #mb_state mb matches 3 if score #mb_mode mb matches 3 run return run function ~:modes/random_laws/ui',
   op('minutes','left'),op('minutes','minute','/'),op('seconds','left'),op('seconds','minute','%'),
   *[f'execute store result storage ~:args {k} int 1 run scoreboard players get #mb_{k} mb' for k in ['minutes','seconds']],
   *[when(k,'..9',f'function ~:core/clock/pad_{k} with storage ~:args') for k in ['minutes','seconds']],
   when('state','2','function ~:core/clock/prep with storage ~:args'),when('state','3','function ~:core/clock/run with storage ~:args'))
for k in ['minutes','seconds']:
    fn('core/clock/pad_'+k,f'$data modify storage ~:args {k} set value "0$({k})"')
for k,label in [('prep','PREPARAÇÃO'),('run','PRÓXIMA TROCA EM')]:
    fn('core/clock/'+k,f'$bossbar set ~:clock name "{label} $(minutes):$(seconds)"')
fn('core/distance',*[line for k,i in [('x',0),('z',2)] for line in [f'execute store result score @s mb_{k} run data get entity @s Pos[{i}]',f'scoreboard players operation @s mb_{k} -= #mb_{k} mb',f'execute if score @s mb_{k} matches ..-1 run scoreboard players operation @s mb_{k} *= #mb_neg mb']],
   'execute if score @s mb_z > @s mb_x run scoreboard players operation @s mb_x = @s mb_z')
fn('core/border',call('core/distance'),'execute if score @s mb_x > #mb_half mb run damage @s 1 minecraft:outside_border')

# A single cycle links a random ordering, including its last and first members.
fn('core/round/start',count('live'),when('count','..1','return run function ~:core/result'),
   'execute if entity @a[tag=mb_live,scores={mb_quit=1..}] run return 0',
   'execute if entity @a[tag=mb_live,scores={mb_death=1..}] run return 0',
   setv('ok',1),'execute as @a[tag=mb_live] unless dimension minecraft:overworld run scoreboard players set #mb_ok mb 0',
   'execute as @a[tag=mb_live] unless entity @s[gamemode=survival,team=mb_game,nbt=!{Health:0.0f}] run scoreboard players set #mb_ok mb 0',when('ok','0','return 0'),
   when('mode','3','return run function ~:core/round/finish'),
   'execute if score #mb_mode mb matches 2 if score #mb_groups mb matches 1 run return run function ~:modes/inventory_swap/groups/begin',
   'tag @a[tag=mb_live] add mb_batch',op('batch_size','count'),call('core/round/transfer'))
fn('core/round/transfer',setv('ok',1),
   'execute as @a[tag=mb_live,tag=mb_batch] at @s unless loaded ~ ~ ~ run scoreboard players set #mb_ok mb 0',
   'execute store result score #mb_limit mb run gamerule minecraft:max_command_sequence_length',
   setv('cost',44),when('mode','2',setv('cost',110)),op('cost','batch_size','*'),
   'scoreboard players add #mb_cost mb 1600',
   'execute if score #mb_cost mb > #mb_limit mb run scoreboard players set #mb_ok mb 0',
   when('ok','0','return run function ~:core/round/fail'),
   setv('state',6),'data modify storage ~:round record set value {}',
   'execute store result storage ~:round record.session int 1 run scoreboard players get #mb_session mb',
   'execute store result storage ~:round record.number int 1 run scoreboard players get #mb_round mb',
   setv('previous_id',0),setv('order',0),
   'execute as @a[tag=mb_live,tag=mb_batch,sort=random] run function ~:core/round/pair',
   'scoreboard players operation @a[tag=mb_live,tag=mb_batch,scores={mb_order=1}] mb_last = #mb_previous_id mb',
   setv('ok',1),'execute as @a[tag=mb_live,tag=mb_batch] run function ~:core/round/snapshot',
   when('ok','0','return run function ~:core/round/fail'),
   when('mode','2',call('modes/inventory_swap/prepare')),
   when('ok','0','return run function ~:core/round/fail'),
   'execute if score #mb_batching mb matches 1 store result storage ~:round record.group int 1 run scoreboard players get #mb_group_number mb',
   'data modify storage ~:round record.writing set value 1b',
   when('mode','1','execute as @a[tag=mb_live,tag=mb_batch] run function ~:core/round/commit'),
   when('mode','2',call('modes/inventory_swap/rotate')),
   when('mode','2','kill @e[type=item_display,tag=mb_buffer]'),
   when('ok','0','return run function ~:core/round/fail'),
   'data remove storage ~:round record','data remove storage ~:args id','data remove storage ~:args donor',
   when('batching','1','return run function ~:modes/inventory_swap/groups/complete'),
   'tag @a[tag=mb_batch] remove mb_batch',call('core/round/finish'))
fn('core/round/finish',setv('state',3),add('round'),when('border','1',op('size','step','-')),
   'execute if score #mb_size mb < #mb_minimum mb run '+op('size','minimum'),op('half','size'),op('half','two','/'),
   when('mode','1..2',say('Troca concluída.',members)),when('mode','3',call('modes/random_laws/draw')),call('core/clock/interval'))
for name in ('head','next','link','advance'):
    (root / f'data/{ns}/function/core/round/{name}.mcfunction').unlink(missing_ok=True)
fn('core/round/pair',add('order'),'scoreboard players operation @s mb_order = #mb_order mb',
   'scoreboard players operation @s mb_last = #mb_previous_id mb','scoreboard players operation #mb_previous_id mb = @s mb_id')
fn('core/round/snapshot','execute store result storage ~:args id int 1 run scoreboard players get @s mb_id',
   'execute store result storage ~:args donor int 1 run scoreboard players get @s mb_last',
   'execute unless score @s mb_id matches 1..500 run return run scoreboard players set #mb_ok mb 0',
   'execute if score @s mb_id = @s mb_last run return run scoreboard players set #mb_ok mb 0',
   'function ~:core/round/save with storage ~:args')
fn('core/round/save','$execute if data storage ~:round record.p$(id) run return run scoreboard players set #mb_ok mb 0',
   '$data modify storage ~:round record.p$(id) set value {donor:$(donor)}',
   '$execute unless data storage ~:round record.p$(id) run return run scoreboard players set #mb_ok mb 0',
   '$data modify storage ~:round record.p$(id).uuid set from entity @s UUID',
   'execute if score #mb_mode mb matches 1 run function ~:modes/position_swap/save with storage ~:args',
   'execute if score #mb_mode mb matches 2 run function ~:modes/inventory_swap/save with storage ~:args')
fn('core/round/commit',when('ok','0','return 0'),
   'execute store result storage ~:args donor int 1 run scoreboard players get @s mb_last',
   'function ~:modes/position_swap/commit with storage ~:args')
fn('core/round/fail',setv('state',6),'tag @a[tag=mb_source] remove mb_source','kill @e[type=item_display,tag=mb_buffer]','bossbar set ~:clock name "RECUPERAÇÃO"',say('Troca interrompida. Preserve o mundo e consulte minecraft_but:round record.',members))
fn('admin/resolve',guard('6'),'execute if entity @e[type=item_display,tag=mb_buffer] run kill @e[type=item_display,tag=mb_buffer]',
   'data remove storage ~:round record','data remove storage ~:round expected','data remove storage ~:round verify',call('core/end'))
fn('modes/position_swap/save',*[f'execute unless data entity @s {path} run return run scoreboard players set #mb_ok mb 0' for path in ['Pos[2]','Rotation[1]']],
   *[f'$data modify storage ~:round record.p$(id).{key} set string entity @s Pos[{i}] 0 -1' for i,key in enumerate('xyz')],
   *[f'$data modify storage ~:round record.p$(id).{key} set from entity @s Rotation[{i}]' for i,key in enumerate('ab')],
   '$execute store success score #mb_valid mb run function ~:modes/position_swap/validate with storage ~:round record.p$(id)',
   when('valid','0',setv('ok',0)))
fn('modes/position_swap/validate','$return run execute positioned $(x) $(y) $(z) rotated $(a) $(b) if loaded ~ ~ ~')
fn('modes/position_swap/commit','$execute store success score #mb_ok mb run function ~:modes/position_swap/teleport with storage ~:round record.p$(donor)')
fn('modes/position_swap/teleport','$return run teleport @s $(x) $(y) $(z) $(a) $(b)')
fn('modes/inventory_swap/save','$data modify storage ~:round record.p$(id).items set from entity @s Inventory',
   '$execute if data entity @s equipment run data modify storage ~:round record.p$(id).equipment set from entity @s equipment',
   '$execute unless data storage ~:round record.p$(id).items run scoreboard players set #mb_ok mb 0')
buffer='@e[type=item_display,tag=mb_buffer,limit=1]'
fn('modes/inventory_swap/prepare','execute if entity @e[type=item_display,tag=mb_buffer] run return run scoreboard players set #mb_ok mb 0',
   'execute at @a[tag=mb_live,tag=mb_batch,limit=1] run summon minecraft:item_display ~ ~ ~ {Tags:["mb_buffer"],view_range:0f}',
   'execute unless entity '+buffer+' run scoreboard players set #mb_ok mb 0')
slots=[(f'items[{{Slot:{i}b}}]',f'hotbar.{i}') for i in range(9)]
slots.extend((f'items[{{Slot:{i+9}b}}]',f'inventory.{i}') for i in range(27))
slots.extend((f'equipment.{key}',f'armor.{key}') for key in ('feet','legs','chest','head'))
slots.append(('equipment.offhand','weapon.offhand'))
# Copy in reverse order. The last donor has already been overwritten, so only
# the closing edge needs an item display. All snapshots precede every write.
fn('modes/inventory_swap/rotate',
   'execute as @a[tag=mb_live,tag=mb_batch] run function ~:modes/inventory_swap/step',
   'execute unless score #mb_order mb matches 0 run scoreboard players set #mb_ok mb 0',
   'tag @a[tag=mb_source] remove mb_source',
   'data remove storage ~:args index','data remove storage ~:args source')
fn('modes/inventory_swap/step',when('ok','0','return 0'),
   'execute store result storage ~:args index int 1 run scoreboard players get #mb_order mb',
   'scoreboard players remove #mb_order mb 1',
   'execute store result storage ~:args source int 1 run scoreboard players get #mb_order mb',
   'function ~:modes/inventory_swap/select with storage ~:args')
fn('modes/inventory_swap/select',
   '$execute if score #mb_order mb matches 1.. run tag @a[tag=mb_live,tag=mb_batch,scores={mb_order=$(source)},limit=1] add mb_source',
   '$execute unless entity @a[tag=mb_live,tag=mb_batch,scores={mb_order=$(index)},limit=1] run return run scoreboard players set #mb_ok mb 0',
   '$execute as @a[tag=mb_live,tag=mb_batch,scores={mb_order=$(index)},limit=1] run function ~:modes/inventory_swap/commit',
   'tag @a[tag=mb_source] remove mb_source')
fn('modes/inventory_swap/commit',
   'execute store result storage ~:args donor int 1 run scoreboard players get @s mb_last',
   'execute if score #mb_order mb matches 1.. unless score @a[tag=mb_source,limit=1] mb_id = @s mb_last run return run scoreboard players set #mb_ok mb 0',
   when('order','1..',call('modes/inventory_swap/copy')),
   when('order','0','function ~:modes/inventory_swap/close with storage ~:args'),
   'function ~:modes/inventory_swap/verify with storage ~:args')
fn('modes/inventory_swap/copy',*[f'item replace entity @s {slot} from entity @a[tag=mb_source,limit=1] {slot}' for field,slot in slots])
lines=[]
for field,slot in slots:
    path=f'record.p$(donor).{field}'
    lines += [f'$execute if data storage ~:round {path} run data modify entity {buffer} item set from storage ~:round {path}',
              f'$execute if data storage ~:round {path} run data modify storage ~:round expected set from storage ~:round {path}',
              'data remove storage ~:round expected.Slot',
              f'$execute if data storage ~:round {path} unless data entity {buffer} item run return run scoreboard players set #mb_ok mb 0',
              f'$execute if data storage ~:round {path} store success score #mb_changed mb run data modify storage ~:round expected set from entity {buffer} item',
              f'$execute if data storage ~:round {path} if score #mb_changed mb matches 1 run return run scoreboard players set #mb_ok mb 0',
              f'$execute if data storage ~:round {path} store success score #mb_ok mb run item replace entity @s {slot} from entity {buffer} contents',
              f'$execute unless data storage ~:round {path} store success score #mb_ok mb run item replace entity @s {slot} with minecraft:air',
              when('ok','0','return 0')]
fn('modes/inventory_swap/close',*lines,'data remove storage ~:round expected')
lines=[]
for field,source in [('items','Inventory'),('equipment','equipment')]:
    lines += ['data modify storage ~:round verify set value {}',
              f'$execute if data storage ~:round record.p$(donor).{field} run data modify storage ~:round verify set from storage ~:round record.p$(donor).{field}',
              f'execute unless data entity @s {source} store success score #mb_changed mb run data modify storage ~:round verify set value {{}}',
              f'execute if data entity @s {source} store success score #mb_changed mb run data modify storage ~:round verify set from entity @s {source}',
              'data remove storage ~:round verify',when('changed','1','return run scoreboard players set #mb_ok mb 0')]
fn('modes/inventory_swap/verify',*lines)
out=Path('dist/Minecraft-But-by-Caesar-Kairos.zip')
out.parent.mkdir(exist_ok=True)
with zipfile.ZipFile(out,'w',zipfile.ZIP_DEFLATED) as archive:
    for file in sorted(root.rglob('*')):
        if file.is_file():
            archive.write(file,file.relative_to(root))
