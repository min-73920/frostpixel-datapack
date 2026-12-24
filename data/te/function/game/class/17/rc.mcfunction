# RC

# エネルギー消費
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy

# tagつける
tag @a remove attacker
tag @a remove victim
tag @s add attacker
tag @e remove new
execute at @s run summon block_display ~ ~ ~ {Tags:["killat0","new",arcane_beam]}
tp @n[tag=new,tag=arcane_beam] @s
execute as @e[tag=new] at @s run function te:game/class/17/beam with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival,tag=!victim] at @s positioned ~ ~ ~ if entity @a[distance=..4,tag=victim] at @s run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival,tag=!victim] at @s positioned ~ ~1 ~ if entity @a[distance=..4,tag=victim] at @s run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival,tag=!victim] at @s positioned ~ ~2 ~ if entity @a[distance=..4,tag=victim] at @s run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival,tag=!victim] at @s positioned ~ ~-1 ~ if entity @a[distance=..4,tag=victim] at @s run tag @s add victim

execute at @s run playsound minecraft:entity.firework_rocket.launch master @a ~ ~ ~ 1 1

execute as @e[tag=victim] run function te:game/class/17/explode

execute if entity @a[tag=victim] run scoreboard players add @s charge 34

tag @a remove attacker
tag @a remove victim
tag @e remove new
kill @e[tag=new,tag=arcane_beam]