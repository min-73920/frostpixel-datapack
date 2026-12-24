tag @e remove new
execute at @s anchored eyes positioned ^ ^ ^0.01 run summon block_display ~ ~-0.3 ~ {Tags:[blaze_fb,killat0,new],block_state:{Name:"minecraft:magma_block"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.35f,-0.35f,-0.35f],scale:[.75f,.75f,.75f]}}
execute at @s run playsound item.firecharge.use master @a ~ ~ ~
execute as @e[tag=new] run scoreboard players set @s portalcooldown 80
data modify entity @n[tag=new] Rotation set from entity @s Rotation
data modify entity @n[tag=new] Owner set from entity @s UUID
scoreboard players operation @n[tag=new] pet_owner_uid = @s uid

execute store result score #yaw temporary run data get entity @s Rotation[0] 100
execute store result score #pitch temporary run data get entity @s Rotation[1] 100

execute store result score @n[tag=new] dread_yaw run scoreboard players get #yaw temporary
execute store result score @n[tag=new] dread_pitch run scoreboard players get #pitch temporary

execute if entity @s[team=green] run tag @n[tag=new] add team-green 
execute if entity @s[team=yellow] run tag @n[tag=new] add team-yellow 
execute if entity @s[team=blue] run tag @n[tag=new] add team-blue 
execute if entity @s[team=red] run tag @n[tag=new] add team-red 


execute as @e[tag=new] run rotate @s ~-180 ~

tag @e remove new

