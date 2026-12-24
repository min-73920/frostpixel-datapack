$execute as @a[team=!$(team),gamemode=survival,tag=!victim] at @s positioned ~ ~ ~ if entity @e[distance=..2,tag=new,tag=arcane_beam] at @s run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival,tag=!victim] at @s positioned ~ ~1 ~ if entity @e[distance=..2,tag=new,tag=arcane_beam] at @s run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival,tag=!victim] at @s positioned ~ ~2 ~ if entity @e[distance=..2,tag=new,tag=arcane_beam] at @s run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival,tag=!victim] at @s positioned ~ ~-1 ~ if entity @e[distance=..2,tag=new,tag=arcane_beam] at @s run tag @s add victim



execute at @s run tp @s ^ ^ ^1
execute at @s if entity @a[tag=attacker,distance=..34] run function te:game/class/17/beam with storage temp: temp
