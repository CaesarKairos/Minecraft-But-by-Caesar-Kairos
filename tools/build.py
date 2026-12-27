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
def count(tag):
    return f'execute store result score #mb_count mb if entity @a[tag=mb_{tag}]'

fn('version',say(title+' • v0.3.0 • Java 1.21.11'))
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
   'execute if score #mb_state mb matches 3..4 unless score #mb_alert mb matches 1.. run scoreboard players operation #mb_alert mb = #mb_warning mb',
   when('state','6',say('Recuperação pendente. Consulte docs/MODES.md.', '@a[tag=mb_live]')))
fn('core/exclusions','scoreboard objectives add mb_excluded dummy','data modify storage ~:meta exclusions set value 1b')
fn('init',*[f'scoreboard objectives add {k} {v}' for k,v in objectives.items() if k!='mb_excluded'],'team add mb_game','bossbar add ~:clock "Minecraft, But..."',*[setv(k,v) for k,v in dict(state=0,mode=0,count=0,session=0,x=0,z=0,round=0,elapsed=0,tps=20,two=2,minute=60,neg=-1,center=0).items()],call('config/preset/default'),'data modify storage ~:meta ready set value 1b')
fn('uninstall',guard('0'),'execute if entity @a[tag=mb_restore] run return run '+say('Aguarde a restauração dos jogadores.'),'bossbar remove ~:clock','team remove mb_game',*[f'scoreboard objectives remove {k}' for k in objectives],'data remove storage ~:meta ready','data remove storage ~:meta mode','data remove storage ~:meta exclusions','data remove storage ~:meta surprise',say('Remova o ZIP antes do próximo /reload.'))
fn('menu',say([dict(text=title,color='gold'),button('Position Swap','setgame/position_swap'),button('Inventory Swap','setgame/inventory_swap')]),call('status'),say([button(a,b) for a,b in [('Inscrições','open'),('Iniciar','start'),('Pausar','pause'),('Retomar','resume'),('Trocar','swap_now'),('Parar','stop'),('Configurar','config/menu'),('Ajuda','help')]]))
fn('status',say(['Modo: ',dict(nbt='mode',storage='minecraft_but:meta'),' | Fase: ',score('state'),' | Jogadores: ',score('count'),' | Rodadas: ',score('round'),' | Diâmetro: ',score('size')]),call('config/show'))
fn('help',say('0 Livre • 1 Inscrições • 2 Preparação • 3 Jogo • 4 Pausa • 5 Encerramento • 6 Recuperação. Use /trigger mb_join, /trigger mb_leave ou /trigger mb_watch. Operador: /execute as <jogador> run function minecraft_but:exclude ou minecraft_but:include.'))
for index,mode in enumerate(['Position Swap','Inventory Swap'],1):
    fn('setgame/'+mode.lower().replace(' ','_'),guard('0..1'),setv('mode',index),f'data modify storage ~:meta mode set value "{mode}"',say(mode+' selecionado.'))
config=dict(prep=300,interval=60,warning=10,border=1,initial=1200,step=50,minimum=50,pvp=1,spread=0,sound=1,capacity=20)
fn('core/surprise_init',setv('surprise',1),setv('quick',0),'data modify storage ~:meta surprise set value 1b')
for name,values in [('default',{}),('friends',dict(initial=256,step=20,minimum=32)),('quick_test',dict(prep=15,interval=15,initial=128,step=8,minimum=32))]:
    fn('config/preset/'+name,guard('0..1'),*[setv(k,v) for k,v in (config|values).items()],setv('quick',int(name=='quick_test')),setv('surprise',1),op('size','initial'),call('config/show'))
fn('config/show',say([part for k in config for part in [' '+k+'=',score(k)]]),say(['Centro: ',score('x'),' / ',score('z')]),
   when('surprise','0',say('Inventory Swap: intervalo fixo.')),
   when('surprise','1',say('Inventory Swap: surpresa. Aviso de 5 s. Intervalo e aviso configurados acima valem para o relógio fixo.')),
   when('surprise','1','execute if score #mb_quick mb matches 1 run '+say('Sorteio: 10 a 20 s.')),
   when('surprise','1','execute if score #mb_quick mb matches 0 run '+say('Sorteio: 1 a 5 minutos.')))
fn('config/menu',call('config/show'),say([button(n,'config/preset/'+n) for n in ['default','friends','quick_test']]+[button('Centro aqui','config/set_center')]),say([button(k,'config/'+k) for k in ['pvp','border','spread','sound']]+[button('Surpresa de inventário','config/surprise')]),say('Ajuste números com /function minecraft_but:config/set {key:"interval",value:60}'))
for k in ['pvp','border','spread','sound','surprise']:
    fn('config/'+k,guard('0..1'),f'scoreboard players add #mb_{k} mb 1',when(k,'2',setv(k,0)),call('config/show'))
fn('config/set_center',guard('0..1'),'execute unless dimension minecraft:overworld run return run '+say('Escolha o centro no Overworld.'), 'execute store result score #mb_x mb run data get entity @s Pos[0]','execute store result score #mb_z mb run data get entity @s Pos[2]',call('config/center'))
fn('config/center',setv('center',1),call('config/show'))
fn('config/coordinates',guard('0..1'),'scoreboard players reset #mb_cx mb','scoreboard players reset #mb_cz mb','$scoreboard players set #mb_cx mb $(x)','$scoreboard players set #mb_cz mb $(z)',*[f'execute unless score #mb_c{k} mb matches -29980000..29980000 run return run '+say('Centro inválido.') for k in 'xz'],op('x','cx'),op('z','cz'),call('config/center'))
ranges=dict(prep='1..86400',interval='5..86400',warning='4..86399',initial='32..30000',step='1..30000',minimum='32..30000',capacity='2..20')
fn('config/set',guard('0..1'),'scoreboard players reset #mb_candidate mb','$scoreboard players set #mb_candidate mb $(value)','data remove storage ~:meta key','$data modify storage ~:meta key set value "$(key)"',*[f'execute if data storage ~:meta {{key:"{key}"}} run return run function ~:config/value/{key}' for key in ranges],say('Chave inválida.'))
for key,limits in ranges.items():
    checks=[]
    for left,cmp,right in [('warning','<','interval'),('minimum','<=','initial'),('step','<=','initial')]:
        if key in (left,right):
            a,b=['candidate' if x==key else x for x in [left,right]]
            checks.append(f'execute unless score #mb_{a} mb {cmp} #mb_{b} mb run return run '+say('Valor incompatível.'))
    fn('config/value/'+key,'execute unless score #mb_candidate mb matches '+limits+' run return run '+say('Fora da faixa.'),*checks,op(key,'candidate'),op('size','initial'),call('config/show'))

live='@a[tag=mb_live]'
members='@a[tag=mb_member]'
audience='@a[tag=mb_member]'
eligible='@s[gamemode=survival,team=,nbt=!{Health:0.0f}]'
def add(key):
    return f'scoreboard players add #mb_{key} mb 1'

fn('tick','execute as @a[tag=mb_member] unless score @s mb_session = #mb_session mb run function ~:core/restore',
   'execute if score #mb_state mb matches 0 as @a[tag=mb_member] run function ~:core/restore',
   when('state','1',call('core/lobby')),when('state','2..4',call('core/game')))
fn('open',guard('0'),'execute if score #mb_mode mb matches 0 run return run '+say('Escolha o modo.'),add('session'),setv('state',1),setv('count',0),say('Inscrições abertas. Use /trigger mb_join.','@a'))
fn('core/lobby','execute as @a[tag=mb_member] unless score @s mb_session = #mb_session mb run function ~:core/restore',
   'execute as @a[scores={mb_leave=1},tag=mb_member] run function ~:core/restore',count('member'),
   'execute as @a[scores={mb_join=1},tag=!mb_member] run function ~:core/join',
   'scoreboard players reset @a mb_join','scoreboard players reset @a mb_leave',
   'execute as @a[tag=!mb_member] unless score @s mb_excluded = #mb_session mb run scoreboard players enable @s mb_join','scoreboard players enable @a[tag=mb_member] mb_leave')
fn('admin/add',guard('1'),call('core/join'))
fn('admin/remove',guard('1'),'execute if entity @s[tag=mb_member] run function ~:core/restore',count('member'))
fn('core/join','execute if score @s mb_excluded = #mb_session mb run return run '+say('Você está excluído desta partida.'),
   'execute unless entity '+eligible+' run return run '+say('Entre em Survival, vivo e sem equipe.'),
   'execute unless dimension minecraft:overworld run return run '+say('Entre no Overworld.'),
   'execute if entity @s[tag=mb_member] run return 0',
   'execute if score #mb_count mb >= #mb_capacity mb run return run '+say('Partida cheia.'),
   'tag @s add mb_member','scoreboard players operation @s mb_session = #mb_session mb',add('count'),say('Inscrição confirmada.'))
fn('core/restore','execute if entity @s[tag=mb_restore,gamemode=spectator] run gamemode survival @s','execute if entity @s[team=mb_game] run team leave @s',
   *[f'tag @s remove mb_{tag}' for tag in ['member','live','restore','pool','watch','lost']],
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
   'execute as @a[tag=mb_member] run function ~:core/activate',
   'scoreboard players reset @a mb_join','scoreboard players reset @a mb_leave',
   'bossbar set ~:clock players @a[tag=mb_member]',setv('hidden',0),op('left','prep'),call('core/clock/init'),say('Preparação iniciada.',members))
fn('core/spread',*[f'execute store result storage ~:args {k} int 1 run scoreboard players get #mb_{k} mb' for k in ['x','z','half']],
   'execute store success score #mb_ok mb run function ~:core/spread_at with storage ~:args')
fn('core/spread_at','$return run execute in minecraft:overworld run spreadplayers $(x) $(z) 8 $(half) false @a[tag=mb_member]')
fn('core/activate',add('id'),'scoreboard players operation @s mb_id = #mb_id mb','tag @s add mb_live','tag @s add mb_restore','scoreboard players set @s mb_death 0','scoreboard players set @s mb_quit 0')
fn('core/game','execute as @a[tag=mb_member] unless score @s mb_session = #mb_session mb run function ~:core/restore',
   'execute as @a[tag=mb_live] if score @s mb_quit matches 1.. run function ~:core/lose',
   'execute as @a[tag=mb_live] if score @s mb_death matches 1.. run function ~:core/lose',
   'execute as @a[tag=mb_live] unless entity @s[gamemode=survival,team=mb_game,nbt=!{Health:0.0f}] run function ~:core/lose',
   'execute as @a[tag=mb_live] unless dimension minecraft:overworld run function ~:core/lose',
   'execute as @a[tag=mb_member,scores={mb_leave=1}] run function ~:core/restore',
   'execute as @a[tag=!mb_member,scores={mb_watch=1},gamemode=survival,team=] unless score @s mb_excluded = #mb_session mb if dimension minecraft:overworld run function ~:core/watch',
   'scoreboard players reset @a mb_leave','scoreboard players reset @a mb_watch','scoreboard players enable @a[tag=mb_member] mb_leave','execute as @a[tag=!mb_member] unless score @s mb_excluded = #mb_session mb run scoreboard players enable @s mb_watch',
   'gamemode spectator @a[tag=mb_lost,gamemode=survival,nbt=!{Health:0.0f}]',
   count('live'),when('count','..1','return run function ~:core/result'),
   'bossbar set ~:clock players @a[tag=mb_member]',when('state','4','return 0'),call('core/clock/tick'))
fn('core/watch','tag @s add mb_member','tag @s add mb_restore','tag @s add mb_watch','scoreboard players operation @s mb_session = #mb_session mb','gamemode spectator @s')
fn('core/lose','tag @s remove mb_live','tag @s add mb_lost',say(['Eliminado: ',dict(selector='@s')],members))
fn('core/result',when('count','0',say('Empate.',members)),when('count','1',say(['Vitória de ',dict(selector=live)],members)),say(['Duração em ticks: ',score('elapsed'),' | Rodadas: ',score('round')],members),call('core/end'))
fn('stop',guard('1..4'),call('core/end'))
fn('core/end',setv('state',5),'bossbar set ~:clock players','title @a[tag=mb_member] reset','execute as @a[tag=mb_member] run function ~:core/restore','team empty mb_game','scoreboard players reset @a mb_join','scoreboard players reset @a mb_watch','scoreboard players reset @a mb_leave',add('session'),setv('count',0),setv('state',0))
fn('pause',guard('2..3'),op('previous','state'),setv('state',4),'bossbar set ~:clock name "PAUSA"')
fn('resume',guard('4'),op('state','previous'),call('core/clock/ui'))
fn('swap_now',guard('3'),call('core/round/start'))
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
   op('remainder','ticks'),op('remainder','tps','%'),when('remainder','0',call('core/clock/second')))
fn('core/clock/second',op('left','ticks'),op('left','tps','/'),
   'execute if score #mb_state mb matches 2 if score #mb_left mb matches 0 run return run function ~:core/clock/active',
   when('left','0','return run function ~:core/round/start'),
   when('state','3','execute if score #mb_left mb = #mb_alert mb run function ~:core/clock/warn'),
   
   when('state','3','execute if score #mb_left mb matches 1..3 run title @a[tag=mb_member] title {"score":{"name":"#mb_left","objective":"mb"}}'),
   when('border','1','execute as @a[tag=mb_live] run function ~:core/border'),call('core/clock/ui'))
fn('core/clock/active',setv('state',3),when('pvp','1','team modify mb_game friendlyFire true'),call('core/clock/interval'))
fn('core/clock/warn',setv('hidden',0),say(['Troca em ',score('left'),' s!'],members),when('mode','2',say('Guarde o item do cursor e feche as telas. Só os 41 slots serão trocados.',members)),when('sound','1','execute as @a[tag=mb_member] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5'))
fn('core/clock/ui','title @a[tag=mb_member] actionbar '+json.dumps(['Vivos: ',score('count'),' | Rodada: ',score('round'),' | ',dict(nbt='mode',storage=ns+':meta')]),
   when('hidden','1','return run bossbar set ~:clock name "INVENTORY SWAP • TROCA SURPRESA"'),
   op('minutes','left'),op('minutes','minute','/'),op('seconds','left'),op('seconds','minute','%'),
   *[f'execute store result storage ~:args {k} int 1 run scoreboard players get #mb_{k} mb' for k in ['minutes','seconds']],
   *[when(k,'..9',f'function ~:core/clock/pad_{k} with storage ~:args') for k in ['minutes','seconds']],
   when('state','2','function ~:core/clock/prep with storage ~:args'),when('state','3','function ~:core/clock/run with storage ~:args'))
for k in ['minutes','seconds']:
    fn('core/clock/pad_'+k,f'$data modify storage ~:args {k} set value "0$({k})"')
for k,label in [('prep','PREPARAÇÃO'),('run','PRÓXIMA TROCA EM')]:
    fn('core/clock/'+k,f'$bossbar set ~:clock name "{label} $(minutes):$(seconds)"')
fn('core/border',*[line for k,i in [('x',0),('z',2)] for line in [f'execute store result score @s mb_{k} run data get entity @s Pos[{i}]',f'scoreboard players operation @s mb_{k} -= #mb_{k} mb',f'execute if score @s mb_{k} matches ..-1 run scoreboard players operation @s mb_{k} *= #mb_neg mb']],
   'execute if score @s mb_z > @s mb_x run scoreboard players operation @s mb_x = @s mb_z','execute if score @s mb_x > #mb_half mb run damage @s 1 minecraft:outside_border')

# A single cycle links a random ordering, including its last and first members.
fn('core/round/start',count('live'),when('count','..1','return run function ~:core/result'),
   'execute if entity @a[tag=mb_live,scores={mb_quit=1..}] run return 0',
   'execute if entity @a[tag=mb_live,scores={mb_death=1..}] run return 0',
   setv('ok',1),'execute as @a[tag=mb_live] unless dimension minecraft:overworld run scoreboard players set #mb_ok mb 0',
   'execute as @a[tag=mb_live] unless entity @s[gamemode=survival,team=mb_game,nbt=!{Health:0.0f}] run scoreboard players set #mb_ok mb 0',when('ok','0','return 0'),
   'data modify storage ~:round record set value {}',
   'execute store result storage ~:round record.session int 1 run scoreboard players get #mb_session mb',
   'execute store result storage ~:round record.number int 1 run scoreboard players get #mb_round mb',
   'tag @a[tag=mb_live] add mb_pool','execute as @r[tag=mb_pool] run function ~:core/round/head',
   setv('state',6),setv('ok',1),'execute as @a[tag=mb_live] run function ~:core/round/snapshot',
   when('ok','0','return run function ~:core/round/fail'),
   when('mode','2',call('modes/inventory_swap/prepare')),
   when('ok','0','return run function ~:core/round/fail'),
   'data modify storage ~:round record.writing set value 1b',
   'execute as @a[tag=mb_live] run function ~:core/round/commit',
   when('mode','2','kill @e[type=item_display,tag=mb_buffer]'),
   when('ok','0','return run function ~:core/round/fail'),
   'data remove storage ~:round record','data remove storage ~:args id','data remove storage ~:args donor',
   setv('state',3),add('round'),when('border','1',op('size','step','-')),
   'execute if score #mb_size mb < #mb_minimum mb run '+op('size','minimum'),op('half','size'),op('half','two','/'),
   say('Troca concluída.',members),call('core/clock/interval'))
fn('core/round/head','scoreboard players operation #mb_first mb = @s mb_id',call('core/round/next'))
fn('core/round/next','tag @s remove mb_pool','scoreboard players operation @s mb_last = #mb_first mb',
   'execute if entity @a[tag=mb_pool] run function ~:core/round/link')
fn('core/round/link','tag @r[tag=mb_pool] add mb_pick','scoreboard players operation @s mb_last = @a[tag=mb_pick,limit=1] mb_id','execute as @a[tag=mb_pick] run function ~:core/round/advance')
fn('core/round/advance','tag @s remove mb_pick',call('core/round/next'))
fn('core/round/snapshot','execute store result storage ~:args id int 1 run scoreboard players get @s mb_id',
   'execute store result storage ~:args donor int 1 run scoreboard players get @s mb_last',
   'function ~:core/round/save with storage ~:args')
fn('core/round/save','$data modify storage ~:round record.p$(id) set value {donor:$(donor)}',
   '$execute unless data storage ~:round record.p$(id) run return run scoreboard players set #mb_ok mb 0',
   '$data modify storage ~:round record.p$(id).uuid set from entity @s UUID',
   'execute if score #mb_mode mb matches 1 run function ~:modes/position_swap/save with storage ~:args',
   'execute if score #mb_mode mb matches 2 run function ~:modes/inventory_swap/save with storage ~:args')
fn('core/round/commit',when('ok','0','return 0'),
   'execute store result storage ~:args donor int 1 run scoreboard players get @s mb_last',
   when('mode','1','function ~:modes/position_swap/commit with storage ~:args'),
   when('mode','2','function ~:modes/inventory_swap/commit with storage ~:args'))
fn('core/round/fail','kill @e[type=item_display,tag=mb_buffer]','bossbar set ~:clock name "RECUPERAÇÃO"',say('Troca interrompida. Preserve o mundo e consulte minecraft_but:round record.',members))
fn('admin/resolve',guard('6'),'execute if entity @e[type=item_display,tag=mb_buffer] run kill @e[type=item_display,tag=mb_buffer]',
   'data remove storage ~:round record',call('core/end'))
fn('modes/position_swap/save',*[f'execute unless data entity @s {path} run return run scoreboard players set #mb_ok mb 0' for path in ['Pos[2]','Rotation[1]']],
   *[f'$data modify storage ~:round record.p$(id).{key} set from entity @s {path}' for key,path in zip('xyzab',['Pos[0]','Pos[1]','Pos[2]','Rotation[0]','Rotation[1]'])])
fn('modes/position_swap/commit','$execute store success score #mb_ok mb run function ~:modes/position_swap/teleport with storage ~:round record.p$(donor)')
fn('modes/position_swap/teleport','$return run teleport @s $(x) $(y) $(z) $(a) $(b)')
fn('modes/inventory_swap/save','$data modify storage ~:round record.p$(id).items set from entity @s Inventory',
   '$execute if data entity @s equipment run data modify storage ~:round record.p$(id).equipment set from entity @s equipment',
   '$execute unless data storage ~:round record.p$(id).items run scoreboard players set #mb_ok mb 0')
buffer='@e[type=item_display,tag=mb_buffer,limit=1]'
fn('modes/inventory_swap/prepare','execute if entity @e[type=item_display,tag=mb_buffer] run return run scoreboard players set #mb_ok mb 0',
   'execute at @a[tag=mb_live,limit=1] run summon minecraft:item_display ~ ~ ~ {Tags:["mb_buffer"],view_range:0f}',
   'execute unless entity '+buffer+' run scoreboard players set #mb_ok mb 0')
slots=[(f'items[{{Slot:{i}b}}]',f'hotbar.{i}') for i in range(9)]
slots.extend((f'items[{{Slot:{i+9}b}}]',f'inventory.{i}') for i in range(27))
slots.extend((f'equipment.{key}',f'armor.{key}') for key in ('feet','legs','chest','head'))
slots.append(('equipment.offhand','weapon.offhand'))
lines=[]
for field,slot in slots:
    path=f'record.p$(donor).{field}'
    lines += [f'$execute if data storage ~:round {path} run data modify entity {buffer} item set from storage ~:round {path}',
              f'$execute if data storage ~:round {path} store success score #mb_ok mb run item replace entity @s {slot} from entity {buffer} contents',
              f'$execute unless data storage ~:round {path} store success score #mb_ok mb run item replace entity @s {slot} with minecraft:air',
              when('ok','0','return 0')]
for field,source in [('items','Inventory'),('equipment','equipment')]:
    lines += ['data modify storage ~:round verify set value {}',
              f'$execute if data storage ~:round record.p$(donor).{field} run data modify storage ~:round verify set from storage ~:round record.p$(donor).{field}',
              f'execute unless data entity @s {source} store success score #mb_changed mb run data modify storage ~:round verify set value {{}}',
              f'execute if data entity @s {source} store success score #mb_changed mb run data modify storage ~:round verify set from entity @s {source}',
              'data remove storage ~:round verify',when('changed','1','return run scoreboard players set #mb_ok mb 0')]
fn('modes/inventory_swap/commit',*lines)
out=Path('dist/Minecraft-But-by-Caesar-Kairos.zip')
out.parent.mkdir(exist_ok=True)
with zipfile.ZipFile(out,'w',zipfile.ZIP_DEFLATED) as archive:
    for file in sorted(root.rglob('*')):
        if file.is_file():
            archive.write(file,file.relative_to(root))

