# RC ただ実行するだけ
# 条件
$execute at @s unless entity @a[team=!$(team),distance=..4.5,gamemode=survival] run tellraw @s [{"bold":false,"color":"red","italic":false,"text":"対象が見つかりませんでした。"}]
$execute at @s unless entity @a[team=!$(team),distance=..4.5,gamemode=survival] run return 0

# エネルギー消費
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy
scoreboard players set @s skill_ct 20

execute as @e[tag=new] run tag @s remove new
execute at @s positioned ~-0.5 ~ ~-0.5 run summon minecraft:block_display ~3.5 ~9 ~ {Tags:["1","killat0","new","gol_iron"],block_state:{Name:"minecraft:iron_block"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1f,1f,1f]}}
execute at @s positioned ~-0.5 ~ ~-0.5 run summon minecraft:block_display ~1.75 ~9 ~3.031 {Tags:["2","killat0","new","gol_iron"],block_state:{Name:"minecraft:iron_block"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1f,1f,1f]}}
execute at @s positioned ~-0.5 ~ ~-0.5 run summon minecraft:block_display ~-1.75 ~9 ~3.031 {Tags:["3","killat0","new","gol_iron"],block_state:{Name:"minecraft:iron_block"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1f,1f,1f]}}
execute at @s positioned ~-0.5 ~ ~-0.5 run summon minecraft:block_display ~-3.5 ~9 ~ {Tags:["4","killat0","new","gol_iron"],block_state:{Name:"minecraft:iron_block"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1f,1f,1f]}}
execute at @s positioned ~-0.5 ~ ~-0.5 run summon minecraft:block_display ~-1.75 ~9 ~-3.031 {Tags:["5","killat0","new","gol_iron"],block_state:{Name:"minecraft:iron_block"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1f,1f,1f]}}
execute at @s positioned ~-0.5 ~ ~-0.5 run summon minecraft:block_display ~1.75 ~9 ~-3.031 {Tags:["6","killat0","new","gol_iron"],block_state:{Name:"minecraft:iron_block"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1f,1f,1f]}}

execute as @e[tag=new] run data modify entity @s start_interpolation set value -1
execute as @e[tag=new] run data modify entity @s interpolation_duration set value 4
execute as @e[tag=new] run data merge entity @s {transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-9f,0f],scale:[1f,1f,1f]}}

execute at @s run playsound minecraft:block.anvil.place master @a ~ ~ ~ 1 2


execute as @e[tag=new] run scoreboard players set @s portalcooldown 5
execute at @s run summon minecraft:block_display ~ ~ ~ {Tags:["killat0","new","gol_skill"]}
execute as @e[tag=new,tag=gol_skill] run scoreboard players set @s portalcooldown 6
scoreboard players operation @e[tag=new] pet_owner_uid = @s uid
$team join $(team) @e[tag=new,tag=gol_skill]

execute as @e[tag=new] run tag @s remove new
