$scoreboard players add @s temporary $(turn)
$execute rotated $(pitch) 0 if predicate {condition:"minecraft:random_chance",chance:0.3} run particle flame ^ ^ ^$(range) 0 0 0 0 1 force
$execute rotated $(pitch) 0 if predicate {condition:"minecraft:random_chance",chance:0.3} run particle $(particle) ^ ^ ^$(range) 0 0 0 0 1 force

$execute rotated $(pitch) 0 positioned ^ ^ ^$(range) positioned ~0 ~0 ~0 as @a[team=$(team),gamemode=survival,dx=0] positioned ~-0.25 ~-1.5 ~-0.25 if entity @s[dx=0] run tag @s add sunray_teammate
$execute rotated $(pitch) 0 positioned ^ ^ ^$(range) positioned ~0 ~0 ~0 as @a[team=$(team),gamemode=survival,dx=0] positioned ~-0.25 ~-0.25 ~-0.25 if entity @s[dx=0] run tag @s add sunray_teammate
$execute rotated $(pitch) 0 positioned ^ ^ ^$(range) positioned ~0 ~0 ~0 as @a[team=$(team),gamemode=survival,dx=0] positioned ~-0.25 ~1.0 ~-0.25 if entity @s[dx=0] run tag @s add sunray_teammate
$execute rotated $(pitch) 0 positioned ^ ^ ^$(range) positioned ~0 ~0 ~0 as @a[team=$(team),gamemode=survival,dx=0] positioned ~-0.25 ~-1.0 ~-0.25 if entity @s[dx=0] run tag @s add sunray_teammate
$execute rotated $(pitch) 0 positioned ^ ^ ^$(range) positioned ~0 ~0 ~0 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.25 ~-0.25 ~-0.25 if entity @s[dx=0] run tag @s add sunray_enemy
$execute rotated $(pitch) 0 positioned ^ ^ ^$(range) positioned ~0 ~0 ~0 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.25 ~1.0 ~-0.25 if entity @s[dx=0] run tag @s add sunray_enemy
$execute rotated $(pitch) 0 positioned ^ ^ ^$(range) positioned ~0 ~0 ~0 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.25 ~-1.0 ~-0.25 if entity @s[dx=0] run tag @s add sunray_enemy
$execute rotated $(pitch) 0 positioned ^ ^ ^$(range) positioned ~0 ~0 ~0 as @a[team=!$(team),gamemode=survival,dx=0] positioned ~-0.25 ~-1.5 ~-0.25 if entity @s[dx=0] run tag @s add sunray_enemy

execute store result storage temp: temp.pitch int 1 run scoreboard players get @s temporary
execute if score @s temporary matches ..360 run function te:game/class/11/circle with storage temp: temp


