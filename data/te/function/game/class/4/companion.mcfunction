execute as @e[tag=new] run tag @s remove new
$execute if score #temp temporary matches 1 run summon chicken ~ ~ ~ {Tags:[killat0,new,companion],Passengers:[{id:"minecraft:zombie",Team:"$(team)",Tags:[killat0,hunter_companion_zombie],IsBaby:1b,equipment:{head:{id:"minecraft:oak_button",count:1}},drop_chances:{head:0.000}}]}
$execute if score #temp temporary matches 2 run summon zombified_piglin ~ ~ ~ {Tags:[killat0,new,companion],Team:"$(team)",anger_end_time:10000,equipment:{mainhand:{id:"minecraft:golden_sword",count:1}}}
$execute if score #temp temporary matches 3 run summon spider ~ ~ ~ {Tags:[killat0,new,companion],Team:"$(team)"}
$execute if score #temp temporary matches 4 run summon wolf ~ ~ ~ {Tags:[killat0,new,companion],Team:"$(team)"}
$execute if score #temp temporary matches 5 run summon cow ~ ~ ~ {Tags:[killat0,new,companion],Team:"$(team)"}
$execute if score #temp temporary matches 6 run summon sheep ~ ~ ~ {Tags:[killat0,new,companion,hunter_companion_sheep],Team:"$(team)"}
$execute if score #temp temporary matches 7 run summon skeleton ~ ~ ~ {Tags:[killat0,new,companion],Team:"$(team)",equipment:{head:{id:"minecraft:leather_helmet",count:1,components:{"minecraft:unbreakable":{}}}}}





effect give @e[type=cow,tag=new] resistance infinite 1 true

data modify entity @e[tag=new,type=wolf,limit=1] Owner set from entity @s UUID
scoreboard players operation @e[tag=new] pet_owner_uid = @s uid
$data modify entity @e[tag=new,type=zombified_piglin,limit=1] angry_at set from entity @p[team=!$(team)] UUID

scoreboard players set @e[tag=new] portalcooldown 1200
scoreboard players set @e[tag=hunter_companion_zombie] portalcooldown 1200
scoreboard players set @e[tag=hunter_companion_sheep] portalcooldown 60
item replace entity @e[tag=new,type=skeleton] weapon.mainhand with bow
execute as @e[tag=new] run tag @s remove new
