$execute rotated $(yaw) $(pitch) run tp @s ^ ^ ^1.5
tag @e remove this
tag @s add this
execute store result storage temp: temp.uid int 1 run scoreboard players get @s pet_owner_uid

# 範囲はプレイヤーから実行してblazeの玉が~-1 ~0 ~1にあればいいとすれば足元じゃなくなるな　玉は1x1だけどplayerは0.8x1.7だから


$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~ ~-0.3 ~ as @e[distance=..3,tag=this,tag=!used] at @s run function te:game/class/21/explode with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~ ~0 ~ as @e[distance=..3,tag=this,tag=!used] at @s run function te:game/class/21/explode with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~ ~1 ~ as @e[distance=..3,tag=this,tag=!used] at @s run function te:game/class/21/explode with storage temp: temp
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~ ~1.3 ~ as @e[distance=..3,tag=this,tag=!used] at @s run function te:game/class/21/explode with storage temp: temp


#$execute at @s positioned ~0.25 ~ ~0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this,tag=!used] at @s run function te:game/class/21/explode with storage temp: temp
#$execute at @s positioned ~-0.25 ~ ~-0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this,tag=!used] at @s run function te:game/class/21/explode with storage temp: temp
#$execute at @s positioned ~0.25 ~ ~-0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this,tag=!used] at @s run function te:game/class/21/explode with storage temp: temp
#$execute at @s positioned ~-0.25 ~ ~0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this,tag=!used] at @s run function te:game/class/21/explode with storage temp: temp


particle snowflake ~ ~ ~ 0 0 0 .3 10
particle firework ~ ~ ~ 0 0 0 .3 10

tag @e remove this

