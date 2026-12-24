tag @e remove this
tag @e remove hit
tag @s add this
$execute as @a[team=!$(team),gamemode=survival,tag=!hit] at @s positioned ~0 ~-1 ~0 if entity @e[distance=..6,tag=this] run function te:game/class/15/damage with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival,tag=!hit] at @s positioned ~0 ~0 ~0 if entity @e[distance=..6,tag=this] run function te:game/class/15/damage with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival,tag=!hit] at @s positioned ~0 ~1 ~0 if entity @e[distance=..6,tag=this] run function te:game/class/15/damage with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival,tag=!hit] at @s positioned ~0 ~2 ~0 if entity @e[distance=..6,tag=this] run function te:game/class/15/damage with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival,tag=!hit] at @s positioned ~0 ~3 ~0 if entity @e[distance=..6,tag=this] run function te:game/class/15/damage with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival,tag=!hit] at @s positioned ~0 ~4 ~0 if entity @e[distance=..6,tag=this] run function te:game/class/15/damage with storage temp: temp


tag @e remove hit
tag @e remove this
