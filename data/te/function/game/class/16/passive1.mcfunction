scoreboard players set @s mine_dirt 0
scoreboard players set @s mine_gravel 0
scoreboard players set @s mine_sand 0
scoreboard players set @s mine_grass_block 0
scoreboard players set @s mine_dirt_path 0
scoreboard players set @s mine_farmland 0
scoreboard players set @s mine_clay 0
scoreboard players set @s mine_snow 0
scoreboard players set @s mine_snow_block 0
scoreboard players set @s mine_coarse_dirt 0

scoreboard players add @s passive_count 1
execute unless score @s passive_count matches 3.. run return 0
scoreboard players set @s passive_count 0
execute unless predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:haste":{}}}} at @s run playsound minecraft:entity.player.burp master @a ~ ~ ~ 1 2

effect give @s speed 4 1 true
effect give @s haste 4 1 true
