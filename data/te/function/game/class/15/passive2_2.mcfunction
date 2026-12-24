scoreboard players set #temp temporary 0
$execute store result score #temp temporary if entity @e[tag=sha_wolf,scores={pet_owner_uid=$(uid)}]
execute if score #temp temporary matches 3.. run return 0
tag @e remove new
execute at @s run summon wolf ~ ~ ~ {Tags:[new,"sha_wolf","killat0"],attributes:[{id:"minecraft:attack_damage",base:2.6},{id:"minecraft:max_health",base:14}]}


execute as @e[tag=new] run scoreboard players set @s portalcooldown 240
scoreboard players operation @e[tag=new] pet_owner_uid = @s uid
scoreboard players set @s passive2_ct 80

scoreboard players set @s passive2_count 0


execute at @s run playsound entity.wolf.ambient master @a ~ ~ ~ 1 1
$execute as @e[tag=new] at @s run data modify entity @s angry_at set from entity @p[team=!$(team),distance=..15] UUID


tag @e remove new
