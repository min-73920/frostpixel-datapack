$execute rotated $(yaw) $(pitch) run tp @s ^ ^ ^1.5
tag @e remove this
tag @s add this
execute store result storage temp: temp.uid int 1 run scoreboard players get @s pet_owner_uid



$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~ ~-0.3 ~ as @e[distance=..1,tag=this] at @s run function te:game/class/20/damage with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~ ~0 ~ as @e[distance=..1,tag=this] at @s run function te:game/class/20/damage with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~ ~1 ~ as @e[distance=..1,tag=this] at @s run function te:game/class/20/damage with storage temp: temp
#$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~ ~2 ~ as @e[distance=..1,tag=this] at @s run function te:game/class/20/damage with storage temp: temp
#$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~ ~1.5 ~ as @e[distance=..1,tag=this] at @s run function te:game/class/20/damage with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~ ~-1 ~ as @e[distance=..1,tag=this] at @s run function te:game/class/20/damage with storage temp: temp


$execute as @a[team=!$(team),gamemode=survival] at @s positioned ^ ^ ^1 positioned ~ ~-1 ~ as @e[distance=..1,tag=this] at @s run function te:game/class/20/damage with storage temp: temp

$execute as @a[team=!$(team),gamemode=survival] at @s positioned ^ ^ ^1 positioned ~ ~-0.3 ~ as @e[distance=..1,tag=this] at @s run function te:game/class/20/damage with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ^ ^ ^1 positioned ~ ~0 ~ as @e[distance=..1,tag=this] at @s run function te:game/class/20/damage with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ^ ^ ^1 positioned ~ ~1 ~ as @e[distance=..1,tag=this] at @s run function te:game/class/20/damage with storage temp: temp
#$execute as @a[team=!$(team),gamemode=survival] at @s positioned ^ ^ ^1 positioned ~ ~2 ~ as @e[distance=..1,tag=this] at @s run function te:game/class/20/damage with storage temp: temp
#$execute as @a[team=!$(team),gamemode=survival] at @s positioned ^ ^ ^1 positioned ~ ~1.5 ~ as @e[distance=..1,tag=this] at @s run function te:game/class/20/damage with storage temp: temp
#$execute as @a[team=!$(team),gamemode=survival] at @s positioned ^ ^ ^1 positioned ~ ~2.5 ~ as @e[distance=..1,tag=this] at @s run function te:game/class/20/damage with storage temp: temp

particle note ~ ~ ~ 0 0 0 1 1
#$execute at @s positioned ~0.25 ~ ~0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this,tag=!used] at @s run function te:game/class/14/explode with storage temp: temp
#$execute at @s positioned ~-0.25 ~ ~-0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this,tag=!used] at @s run function te:game/class/14/explode with storage temp: temp
#$execute at @s positioned ~0.25 ~ ~-0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this,tag=!used] at @s run function te:game/class/14/explode with storage temp: temp
#$execute at @s positioned ~-0.25 ~ ~0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this,tag=!used] at @s run function te:game/class/14/explode with storage temp: temp




tag @e remove this

