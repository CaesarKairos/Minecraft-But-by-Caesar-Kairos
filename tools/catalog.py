"""Export the Minecraft 1.21.11 item registry and build the two loot tables."""
import json
import re
from pathlib import Path

SOURCE = Path(__file__).with_name('items-1.21.11.json')
DENY = {'command_block','chain_command_block','repeating_command_block','command_block_minecart',
        'structure_block','structure_void','jigsaw','barrier','debug_stick','light','knowledge_book',
        'spawner','trial_spawner','vault','bedrock','end_portal_frame','reinforced_deepslate'}

def export(log):
    # Output from the official server's BuiltInRegistries.ITEM iterator.
    entries = re.findall(r'ITEM minecraft:([a-z0-9_]+) (\d+) (true|false)',log)
    assert len(entries)==1505 and len({x[0] for x in entries})==1505
    assert [x[0] for x in entries if x[2]=='true']==['air']
    data={k:int(n) for k,n,empty in entries if empty=='false'}
    SOURCE.write_text(json.dumps(data,indent=2,sort_keys=True)+'\n',encoding='utf8')

def tables():
    data=json.loads(SOURCE.read_text(encoding='utf8'))
    assert len(data)==1504 and 'air' not in data and set(data.values())=={1,16,64}
    def fixed(key):
        return {'type':'minecraft:score','target':{'type':'minecraft:fixed','name':'#mb_'+key},'score':'mb'}
    for profile in ('full','filtered'):
        entries=[]
        for name,limit in data.items():
            if profile=='filtered' and (name in DENY or name.endswith('_spawn_egg')):
                continue
            entry={'type':'minecraft:item','name':'minecraft:'+name}
            if limit>1:
                entry['functions']=[{'function':'minecraft:set_count','count':{
                    'type':'minecraft:uniform','min':1,'max':fixed('quantity')}}]
            entries.append(entry)
        # Equal-sized buckets preserve uniform probability while reducing
        # vanilla's per-roll scan from 1504 entries to 47 + 32.
        width=32 if profile=='full' else 35
        assert len(entries)%width==0
        buckets=[]
        for start in range(0,len(entries),width):
            path=f'{profile}/{start//width}'
            buckets.append({'type':'minecraft:loot_table','value':'minecraft_but:random_inventory/'+path})
            yield path,{'type':'minecraft:generic','pools':[{'rolls':1,'entries':entries[start:start+width]}]}
        yield profile,{'type':'minecraft:generic','pools':[{'rolls':fixed('stacks'),'entries':buckets}]}

if __name__=='__main__':
    import sys
    export(Path(sys.argv[1]).read_text(encoding='utf8'))
    for name,table in tables():
        if '/' not in name:
            print(name,len(table['pools'][0]['entries']),'buckets')
