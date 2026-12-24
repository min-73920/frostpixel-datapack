scoreboard players set #count temporary 0
scoreboard players set #count2 temporary 0
scoreboard players set #heal temporary 1200

$execute as @a[tag=fk,team=$(team)] store result score #count temporary if entity @s
$execute as @a[tag=assisted,team=$(team)] store result score #count2 temporary if entity @s

scoreboard players operation #count temporary += #count2 temporary
scoreboard players operation #heal temporary /= #count temporary

$execute as @a[tag=fk,team=$(team)] run scoreboard players operation @s heal += #heal temporary
$execute as @a[tag=assisted,team=$(team)] run scoreboard players operation @s heal += #heal temporary
$execute as @a[tag=fk,team=$(team)] at @s run playsound minecraft:entity.elder_guardian.ambient master @s ~ ~ ~ 1 2
$execute as @a[tag=assisted,team=$(team)] at @s run playsound minecraft:entity.elder_guardian.ambient master @s ~ ~ ~ 1 2



