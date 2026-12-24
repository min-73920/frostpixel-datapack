scoreboard players set @s passive_ct 600
scoreboard players set @s passive_count 4
tag @e remove new
summon item_display ~ ~ ~ {Tags:[killat0,new,milk_shield,"1a"],billboard:"center",item:{id:"minecraft:milk_bucket",count:1},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon item_display ~ ~ ~ {Tags:[killat0,new,milk_shield,"2a"],billboard:"center",item:{id:"minecraft:milk_bucket",count:1},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon item_display ~ ~ ~ {Tags:[killat0,new,milk_shield,"3a"],billboard:"center",item:{id:"minecraft:milk_bucket",count:1},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}
summon item_display ~ ~ ~ {Tags:[killat0,new,milk_shield,"4a"],billboard:"center",item:{id:"minecraft:milk_bucket",count:1},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}}

scoreboard players operation @e[tag=new] pet_owner_uid = @s uid
scoreboard players set @e[tag=new] portalcooldown 2


tag @e remove new
