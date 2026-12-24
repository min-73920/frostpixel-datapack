tag @e remove me
tag @e remove victim
tag @s add me
$execute as @a[team=!$(team),gamemode=survival,tag=!victim] at @s positioned ~ ~ ~ if entity @a[distance=..5,tag=me] at @s run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival,tag=!victim] at @s positioned ~ ~1 ~ if entity @a[distance=..5,tag=me] at @s run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival,tag=!victim] at @s positioned ~ ~2 ~ if entity @a[distance=..5,tag=me] at @s run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival,tag=!victim] at @s positioned ~ ~-1 ~ if entity @a[distance=..5,tag=me] at @s run tag @s add victim

execute as @a[tag=victim] run scoreboard players add @s _damage 200

execute at @s run particle explosion ~ ~ ~ 0 0 0 0 5
execute at @s run playsound entity.dragon_fireball.explode master @a ~ ~ ~ 1 2

tag @e remove me
tag @e remove victim
