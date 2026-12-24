$scoreboard players add @s temporary $(turn)
$execute at @s positioned ~ ~1 ~ rotated $(pitch) 0 if predicate {condition:"minecraft:random_chance",chance:0.3} run particle instant_effect{color:[1.000,1.000,1.000]} ^ ^ ^1 0 0 0 0 1 force
$execute at @s positioned ~ ~2 ~ rotated $(pitch) 0 if predicate {condition:"minecraft:random_chance",chance:0.3} run particle instant_effect{color:[1.000,1.000,1.000]} ^ ^ ^2 0 0 0 0 1 force
$execute at @s positioned ~ ~3 ~ rotated $(pitch) 0 if predicate {condition:"minecraft:random_chance",chance:0.3} run particle instant_effect{color:[1.000,1.000,1.000]} ^ ^ ^3 0 0 0 0 1 force
$execute at @s positioned ~ ~4 ~ rotated $(pitch) 0 if predicate {condition:"minecraft:random_chance",chance:0.3} run particle instant_effect{color:[1.000,1.000,1.000]} ^ ^ ^4 0 0 0 0 1 force

$execute at @s positioned ~ ~1 ~ rotated $(pitch) 0 if predicate {condition:"minecraft:random_chance",chance:0.3} run particle end_rod ^ ^ ^1 0 0 0 0 1 force
$execute at @s positioned ~ ~2 ~ rotated $(pitch) 0 if predicate {condition:"minecraft:random_chance",chance:0.3} run particle end_rod ^ ^ ^2 0 0 0 0 1 force
$execute at @s positioned ~ ~3 ~ rotated $(pitch) 0 if predicate {condition:"minecraft:random_chance",chance:0.3} run particle end_rod ^ ^ ^3 0 0 0 0 1 force
$execute at @s positioned ~ ~4 ~ rotated $(pitch) 0 if predicate {condition:"minecraft:random_chance",chance:0.3} run particle end_rod ^ ^ ^4 0 0 0 0 1 force

$execute at @s positioned ~ ~5 ~ rotated $(pitch) 0 if predicate {condition:"minecraft:random_chance",chance:0.003} positioned ^ ^ ^2 run function te:game/class/15/explode
$execute at @s positioned ~ ~2 ~ rotated $(pitch) 0 if predicate {condition:"minecraft:random_chance",chance:0.003} positioned ^ ^ ^2 run function te:game/class/15/explode
$execute at @s positioned ~ ~3 ~ rotated $(pitch) 0 if predicate {condition:"minecraft:random_chance",chance:0.003} positioned ^ ^ ^2 run function te:game/class/15/explode
$execute at @s positioned ~ ~4 ~ rotated $(pitch) 0 if predicate {condition:"minecraft:random_chance",chance:0.003} positioned ^ ^ ^2 run function te:game/class/15/explode








#instant_effect{color:[1.000,1.000,1.000]}


execute store result storage temp: temp.pitch int 1 run scoreboard players get @s temporary
execute if score @s temporary matches ..360 run function te:game/class/15/circle with storage temp: temp


