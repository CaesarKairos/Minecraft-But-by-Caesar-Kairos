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
    slots = re.findall(r'item replace entity @s (\S+) from entity',functions['modes/inventory_swap/commit'])
    assert len(set(slots)) == len(slots) == 41
    assert 'v0.3.0' in functions['version']
    assert 'random value 60..300' in functions['modes/inventory_swap/surprise']
    assert 'random value 10..20' in functions['modes/inventory_swap/surprise']
    assert '#mb_alert mb 5' in functions['modes/inventory_swap/surprise']
    assert '#mb_hidden mb matches 0' in functions['core/clock/tick']
    assert 'function minecraft_but:core/clock/interval' in functions['core/round/start']
    assert 'set from entity @s equipment' in functions['modes/inventory_swap/save']
    for key in ('feet','legs','chest','head','offhand'):
        assert 'equipment.'+key in functions['modes/inventory_swap/commit']
    assert 'mb_excluded = #mb_session mb' in functions['exclude']
    assert 'function minecraft_but:core/restore' in functions['exclude']
    assert 'tag @s remove mb_live' in functions['core/restore']
    assert 'mb_excluded = #mb_session mb' in functions['core/join']
    assert 'mb_excluded = #mb_session mb' in functions['core/game']
    assert 'reset @s mb_excluded' in functions['include']
    print(len(functions),'functions,',len(slots),'slots')

rng = random.Random(42)
for size in range(2,21):
    for trial in range(100):
        order = rng.sample(range(size),size)
        donors = dict(zip(order,order[1:]+order[:1]))
        assert all(donors[i]!=i for i in order)
        assert sorted(donors.values()) == list(range(size))
        original = [[(i,slot) if rng.randrange(3) else None for slot in range(41)] for i in order]
        result = [original[donors[i]] for i in range(size)]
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
print('1900 cycles and 2 clock profiles passed')
