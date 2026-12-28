"""Create a disposable GameTestServer pack. Never install it in a live world."""
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import argparse

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('output', type=Path, help='New ZIP outside the release directory')
args = parser.parse_args()
release = Path('dist/Minecraft-But-by-Caesar-Kairos.zip')
if args.output.resolve().is_relative_to(release.parent.resolve()):
    parser.error('Keep the experiment outside dist')
slots = [f'hotbar.{i}' for i in range(9)] + [f'inventory.{i}' for i in range(27)]
slots += ['armor.head','armor.chest','armor.legs','armor.feet','weapon.offhand']
prefix = 'data/minecraft_but/function/lab/'
with ZipFile(release) as source, ZipFile(args.output, 'x', ZIP_DEFLATED) as lab:
    for name in source.namelist():
        lab.writestr(name, source.read(name))
    lab.writestr(prefix+'read.mcfunction', '\n'.join([
        'scoreboard players set #mb_probe_count mb 0',
        'execute as @a[tag=mb_lab] run function minecraft_but:lab/scan',
    ]))
    lab.writestr(prefix+'scan.mcfunction', '\n'.join(
        f'execute if items entity @s {slot} * run scoreboard players add #mb_probe_count mb 1'
        for slot in slots))
    lab.writestr(prefix+'project.mcfunction',
        'execute as @a[tag=mb_lab] run item replace entity @s weapon.mainhand with minecraft:diamond')
    lab.writestr(prefix+'snapshot.mcfunction', '\n'.join([
        'data remove storage minecraft_but:lab current',
        'execute as @a[tag=mb_lab] run function minecraft_but:lab/capture',
    ]))
    lab.writestr(prefix+'capture.mcfunction', '\n'.join([
        'data modify storage minecraft_but:lab current append value {}',
        'data modify storage minecraft_but:lab current[-1].inventory set from entity @s Inventory',
        'data modify storage minecraft_but:lab current[-1].equipment set from entity @s equipment',
    ]))
