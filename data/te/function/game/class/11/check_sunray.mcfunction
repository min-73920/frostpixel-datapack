# arrowがプレイヤーの近くの時killする killするとcrimson rayを実行するので
tag @e remove this_arrow
tag @s add this_arrow


$execute at @s positioned ~0.25 ~ ~0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this_arrow] at @s run function te:game/class/11/crimson_ray with storage temp: temp

$execute at @s positioned ~-0.25 ~ ~-0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this_arrow] at @s run function te:game/class/11/crimson_ray with storage temp: temp

$execute at @s positioned ~0.25 ~ ~-0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this_arrow] at @s run function te:game/class/11/crimson_ray with storage temp: temp

$execute at @s positioned ~-0.25 ~ ~0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this_arrow] at @s run function te:game/class/11/crimson_ray with storage temp: temp


$execute at @s positioned ~0.25 ~1 ~0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this_arrow] at @s run function te:game/class/11/crimson_ray with storage temp: temp

$execute at @s positioned ~-0.25 ~1 ~-0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this_arrow] at @s run function te:game/class/11/crimson_ray with storage temp: temp

$execute at @s positioned ~0.25 ~1 ~-0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this_arrow] at @s run function te:game/class/11/crimson_ray with storage temp: temp

$execute at @s positioned ~-0.25 ~1 ~0.25 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this_arrow] at @s run function te:game/class/11/crimson_ray with storage temp: temp

$execute at @s positioned ~0 ~0 ~0 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.99 ~-0.99 ~-0.99 if entity @s[dx=0] as @e[tag=this_arrow] at @s run function te:game/class/11/crimson_ray with storage temp: temp


tag @e remove this_arrow
