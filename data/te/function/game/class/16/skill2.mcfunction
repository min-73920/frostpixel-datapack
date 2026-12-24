tag @e remove this
tag @e remove hit
tag @s add this

$execute as @a[team=!$(team),gamemode=survival,tag=!hit] at @s positioned ~0 ~ ~0 if entity @e[distance=..3,tag=this] run tag @s add now_hit
$execute as @a[team=!$(team),gamemode=survival,tag=!hit] at @s positioned ~0 ~-1 ~0 if entity @e[distance=..3,tag=this] run tag @s add now_hit
$execute as @a[team=!$(team),gamemode=survival,tag=!hit] at @s positioned ~0 ~1 ~0 if entity @e[distance=..3,tag=this] run tag @s add now_hit
$execute as @a[team=!$(team),gamemode=survival,tag=!hit] at @s positioned ~0 ~2 ~0 if entity @e[distance=..3,tag=this] run tag @s add now_hit

execute as @a[tag=now_hit] run function te:game/class/16/damage with storage temp: temp
execute as @a[tag=victim] run tellraw @a[tag=attacker] [{"selector":"@s"},{"color":"gray","italic":false,"text":"に"},{"color":"green","italic":false,"text":"7.0"},{"color":"gray","italic":false,"text":"ダメージ与えました。"}]



tag @e remove hit

tag @e remove this
