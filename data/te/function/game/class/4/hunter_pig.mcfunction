attribute @s minecraft:fall_damage_multiplier base set 0
scoreboard players reset @s carrot_rc
execute if score @s hunter_pig_ct matches 1.. run return 0
scoreboard players set @s hunter_pig_ct 1800
execute as @e[tag=new] run tag @s remove new
summon pig ~ ~ ~ {Tags:[hunter_pig,new,killat0]}
ride @s mount @n[tag=new,tag=hunter_pig]
scoreboard players set @e[tag=hunter_pig,tag=new] portalcooldown 1800
effect give @e[tag=hunter_pig,tag=new] resistance infinite 4 true
execute as @e[tag=hunter_pig,tag=new] run attribute @s minecraft:fall_damage_multiplier base set 0
execute as @e[tag=new] run tag @s remove new
