from pathlib import Path
import random
import json
import zipfile
import re

archive = Path('dist/Minecraft-But-by-Caesar-Kairos.zip')
with zipfile.ZipFile(archive) as pack:
    assert pack.testzip() is None
    assert set(p.split('/')[0] for p in pack.namelist()) == {'pack.mcmeta','data'}
    meta = json.loads(pack.read('pack.mcmeta'))['pack']
    assert meta['min_format'] == meta['max_format'] == [94,1]
    prefix = 'data/minecraft_but/function/'
    functions = {f[len(prefix):-11]:pack.read(f).decode() for f in pack.namelist() if f.endswith('.mcfunction')}
    for name, content in functions.items():
        for target in re.findall(r'function minecraft_but:([\w/]+)',content):
            assert target in functions, (name,target)
    slots = re.findall(r'item replace entity @s (\S+) from entity',functions['modes/inventory_swap/copy'])
    assert len(set(slots)) == len(slots) == 41
    assert 'v0.7.0' in functions['version']
    for name in ('position_swap','inventory_swap','random_laws','random_inventory','hot_potato','linked_fate','shared_vault'):
        assert 'setgame/'+name in functions['menu']
    assert not any(name.startswith('lab/') for name in functions)
    assert 'setgame/global_inventory' not in functions
    assert 'mb_mode mb 6' in functions['setgame/linked_fate']
    assert 'mb_mode mb 7' in functions['setgame/shared_vault']
    assert 'mb_training mb 0' in functions['config/preset/default']
    assert 'mb_mode mb matches 6..7' in functions['core/round/start']
    assert 'mb_mode mb matches 6..7' in functions['core/game']
    assert 'mb_group' in functions['core/restore']
    assert 'mb_partner' in functions['core/restore']
    start = functions['start']
    assert start.index('core/spread') < start.index('core/pairs/prepare') < start.index('mb_state mb 2')
    prepare = functions['core/pairs/prepare']
    assert prepare.index('sort=random') < prepare.index('pairs/safe') < prepare.index('pairs/move')
    assert 'tp @s ' in functions['core/pairs/teleport']
    assert 'kill @s' in functions['core/pairs/propagate']
    assert 'kill @a' not in functions['core/pairs/propagate']
    assert 'core/lose' in functions['core/pairs/propagate']
    assert 'mb_practice mb matches 1' in functions['core/pairs/result']
    assert 'mb_consent' in functions['core/pairs/validate']
    assert 'mb_consent' in functions['modes/shared_vault/tick']
    assert 'stock.s$(session).g$(group)' in functions['modes/shared_vault/deposit_stack']
    assert 'stock.s$(session).g$(group)' in functions['modes/shared_vault/take_stack']
    assert 'equipment.offhand' in functions['modes/shared_vault/take_stack']
    assert 'mb_changed' in functions['admin/reclaim']
    registry=json.loads(Path('tools/items-1.21.11.json').read_text())
    assert len(registry)==1504 and 'air' not in registry
    for profile,expected in [('full',1504),('filtered',1400)]:
        table=json.loads(pack.read('data/minecraft_but/loot_table/random_inventory/'+profile+'.json'))
        pool=table['pools'][0]
        assert pool['rolls']['target']['name']=='#mb_stacks'
        entries=[]
        for bucket in pool['entries']:
            assert bucket.get('weight',1)==1
            path=bucket['value'].split(':')[1]
            part=json.loads(pack.read('data/minecraft_but/loot_table/'+path+'.json'))['pools'][0]
            assert part['rolls']==1 and len(part['entries'])==(32 if profile=='full' else 35)
            entries.extend(part['entries'])
        ids=[e['name'].split(':')[1] for e in entries]
        assert len(set(ids))==len(ids)==expected
        assert set(ids)<=registry.keys()
        for item in entries:
            assert item.get('weight',1)==1
            assert ('functions' in item)==(registry[item['name'].split(':')[1]]>1)
        if profile=='filtered':
            assert not any('command_block' in name or name.endswith('_spawn_egg') for name in ids)
    assert 'mb_confirm' in functions['core/lobby']
    assert 'mb_consent' in functions['core/join']
    assert 'hotbar.0 36' in functions['modes/random_inventory/commit']
    assert 'tag=mb_curse' in functions['modes/hot_potato/explode']
    assert 'sort=nearest,limit=1' in functions['modes/hot_potato/near']
    assert 'mb_cd' in functions['modes/hot_potato/pass']
    assert '1..36' in functions['config/value/stacks']
    assert '1..99' in functions['config/value/percent']
    for file in pack.namelist():
        if file.endswith('.json'):
            json.loads(pack.read(file))
    assert '2..500' in functions['config/value/capacity']
    assert 'capacity mb 500' in functions['config/preset/default']
    assert 'spread mb 1' in functions['config/preset/large_event']
    assert 'sort=random' in functions['core/round/transfer']
    assert 'set string entity @s Pos[0] 0 -1' in functions['modes/position_swap/save']
    assert 'function minecraft_but:core/round/finish' in functions['core/round/start']
    assert 'setgame/random_laws' in functions['menu']
    assert 'minecraft_but:modes/random_laws/check' in functions['core/game']
    assert 'minecraft_but:modes/random_laws/baseline' in functions['resume']
    assert 'minecraft_but:modes/random_laws/draw' in functions['core/clock/active']
    assert 'minecraft_but:modes/random_laws/draw' in functions['core/round/finish']
    assert 'minecraft_but:modes/random_laws/draw' not in functions['core/clock/interval']
    assert 'data/minecraft_but/predicate/is_in_water.json' in pack.namelist()
    assert 'data/minecraft_but/predicate/is_on_fire.json' in pack.namelist()
    assert 'capacity mb 300' in functions['config/preset/large_event']
    assert 'capacity mb 50' in functions['config/preset/large_event']
    laws = (
        'jump','sprint','crouch','empty_hand','no_armor','no_damage','dry','move','drop','ground',
        'chest','hold','hurt','offhand','fire','fall','crafting','furnace','swim','boat',
        'consume','place','near','alone','look_down','look_up','turn','slot_lock','slot_move','first_slot',
        'center_slot','shield','sword','axe','pickaxe','bow','food','blocks','stack','free_slot',
        'health','hunger','height','depth','edge','grass','stone','wood','sky','roof',
    )
    assert 'enabled mb 50' in functions['modes/random_laws/init']
    for law in laws:
        assert any('config/laws/'+law in functions['config/laws/page/'+str(page)] for page in range(1,6))
        assert 'core/lose' in functions['modes/random_laws/violation/'+law]
        assert any('modes/random_laws/check/'+law in functions['modes/random_laws/check/page'+str(page)] for page in range(1,6))
        assert 'config/laws/'+law in functions
    assert 'mb_enabled mb matches 1' in functions['config/laws/jump']
    assert 'groups mb 0' in functions['config/preset/default']
    assert 'group_size mb 10' in functions['config/preset/default']
    assert '3..20' in functions['config/value/group_size']
    assert 'group_wait mb 20' in functions['modes/inventory_swap/groups/complete']
    assert 'tag=mb_pending' in functions['modes/inventory_swap/groups/select']
    assert 'mb_mode mb matches 2..4 if score #mb_groups' in functions['core/round/start']
    assert 'mb_mode mb matches 4 run return run function minecraft_but:modes/random_inventory/round' in functions['core/round/transfer']
    grouped = functions['modes/inventory_swap/groups/next']
    for key in ('pending', 'remaining'):
        assert f'mb_mode mb matches 2 if score #mb_{key} mb matches 1' in grouped
    random_round = functions['modes/random_inventory/round']
    for action in ('snapshot', 'commit'):
        assert f'as @a[tag=mb_live,tag=mb_batch] run function minecraft_but:modes/random_inventory/{action}' in random_round
    assert '#mb_cost mb *= #mb_batch_size mb' in random_round
    assert 'groups/complete' in random_round
    assert 'remove mb_batch' in random_round
    assert 'mb_batch' in functions['core/round/transfer']
    assert 'mb_batching mb matches 1' in functions['swap_now']
    for key in ('consume','place'):
        assert 'data/minecraft_but/advancement/'+key+'.json' in pack.namelist()
        assert 'mb_grace_ticks mb matches 0' in functions['modes/random_laws/event/'+key]
    assert 'mb_grace_ticks mb matches 0' in functions['core/game']
    assert 'random value 60..300' in functions['modes/inventory_swap/surprise']
    assert 'random value 10..20' in functions['modes/inventory_swap/surprise']
    assert '#mb_alert mb 5' in functions['modes/inventory_swap/surprise']
    assert '#mb_hidden mb matches 0' in functions['core/clock/tick']
    assert 'function minecraft_but:core/clock/interval' in functions['core/round/finish']
    assert 'set from entity @s equipment' in functions['modes/inventory_swap/save']
    for key in ('feet','legs','chest','head','offhand'):
        assert 'equipment.'+key in functions['modes/inventory_swap/close']
    assert 'mb_excluded = #mb_session mb' in functions['exclude']
    assert 'function minecraft_but:core/restore' in functions['exclude']
    assert 'tag @s remove mb_live' in functions['core/restore']
    assert 'mb_excluded = #mb_session mb' in functions['core/join']
    assert 'mb_excluded = #mb_session mb' in functions['core/game']
    assert 'reset @s mb_excluded' in functions['include']
    print(len(functions),'functions,',len(slots),'slots')

rng = random.Random(42)
sizes = [2,3,4,20,50,100,200,300,500]
for size in sizes:
    for trial in range(100):
        order = rng.sample(range(size),size)
        donors = dict(zip(order,order[-1:]+order[:-1]))
        assert all(donors[i]!=i for i in order)
        assert sorted(donors.values()) == list(range(size))
        original = [[(i,slot) if rng.randrange(3) else None for slot in range(41)] for i in order]
        result = original.copy()
        for i in reversed(order[1:]):
            result[i] = result[donors[i]]
        result[order[0]] = original[order[-1]]
        assert all(result[i] == original[donors[i]] for i in order)
        assert sorted(map(repr,result)) == sorted(map(repr,original))
for preparation,interval,initial,step,minimum in [(300,60,1200,50,50),(15,15,128,8,32)]:
    clock = preparation*20
    rounds = 0
    size = initial
    for tick in range(1, (preparation+interval*30)*20+1):
        clock -= 1
        if not clock:
            clock = interval*20
            if tick > preparation*20:
                rounds += 1
                size = max(minimum,size-step)
                assert tick == (preparation+interval*rounds)*20
    assert rounds == 30 and size == minimum
for capacity in (1,2,20,500,501):
    assert (2 <= capacity <= 500) == (capacity in (2,20,500))
for size in range(2,501):
    for limit in range(3,21):
        pending = size
        taken = []
        while pending:
            take = min(limit,pending)
            if pending-take == 1:
                take -= 1
            assert 2 <= take <= limit
            pending -= take
            taken.append(take)
        assert sum(taken) == size
for sample in range(10000):
    active = rng.sample(range(1,51),rng.randint(1,50))
    previous = 0
    for _ in range(4):
        choices = [law for law in active if law != previous] or active
        selected = rng.choice(choices)
        assert selected in active and (len(active)==1 or selected!=previous)
        previous = selected
print('900 cycles, 2 clock profiles, 8982 group splits, 10000 sampled law sets passed')
for n in range(2,501):
    for percent in range(1,100):
        count=min(n-1,(n*percent+99)//100)
        assert 1<=count<n
        if percent==20:
            assert count==(n+4)//5
print('49401 carrier counts checked')


pairs_rng = random.Random(7)
for size in range(2,501,2):
    participants = list(range(1,size+1))
    pairs_rng.shuffle(participants)
    partners = {}
    for mover,anchor in zip(participants[::2],participants[1::2]):
        partners[mover] = anchor
        partners[anchor] = mover
    assert len(partners)==size
    assert all(partner!=player and partners[partner]==player for player,partner in partners.items())
print('250 even populations checked')
