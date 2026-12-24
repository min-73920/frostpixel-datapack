$execute rotated $(yaw) $(pitch) run tp @s ^ ^ ^1
tag @e remove this
tag @s add this
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~0 ~0 as @e[distance=..1.5,tag=this,tag=!used] at @s run function te:game/class/8/explode with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~1 ~0 as @e[distance=..1.5,tag=this,tag=!used] at @s run function te:game/class/8/explode with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~-0.3 ~0 as @e[distance=..1.5,tag=this,tag=!used] at @s run function te:game/class/8/explode with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~1.3 ~0 as @e[distance=..1.5,tag=this,tag=!used] at @s run function te:game/class/8/explode with storage temp: temp

$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~0 ~-1 ~0 as @e[distance=..1.5,tag=this,tag=!used] at @s run function te:game/class/8/explode with storage temp: temp

tag @e remove this
