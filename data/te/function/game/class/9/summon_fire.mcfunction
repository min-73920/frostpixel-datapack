tag @e remove new
execute at @s anchored eyes positioned ^ ^ ^0.01 run summon item_display ~ ~ ~ {Tags:[dragon_fire,killat0,new],billboard:"center",item:{id:"minecraft:blaze_powder",count:1,components:{"minecraft:enchantment_glint_override":true}},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[.5f,.5f,.5f]}}
execute as @e[tag=new] run scoreboard players set @s portalcooldown 50
data modify entity @n[tag=new] Rotation set from entity @s Rotation 
scoreboard players operation @e[tag=new] pet_owner_uid = @s uid
execute store result score #yaw temporary run data get entity @s Rotation[0] 100
execute store result score #pitch temporary run data get entity @s Rotation[1] 100

execute if entity @s[team=green] run tag @e[tag=new] add team-green
execute if entity @s[team=blue] run tag @e[tag=new] add team-blue
execute if entity @s[team=yellow] run tag @e[tag=new] add team-yellow
execute if entity @s[team=red] run tag @e[tag=new] add team-red

scoreboard players add @s passive2_count 6

# pitch = passive2_count
scoreboard players operation #sound_pitch temporary = @s passive2_count

# (x - 1)
scoreboard players operation #sound_pitch temporary -= #1 temporary

# (x - 1) * 150
scoreboard players operation #sound_pitch temporary *= #150 temporary

# ((x - 1) * 150) / 149
scoreboard players operation #sound_pitch temporary /= #149 temporary

# +50
scoreboard players operation #sound_pitch temporary += #50 temporary

scoreboard players operation @e[tag=new] temporary = #sound_pitch temporary

execute if entity @s[scores={passive3_count=10..}] run tag @s add blazing

execute store result score @n[tag=new] dread_yaw run scoreboard players get #yaw temporary
execute store result score @n[tag=new] dread_pitch run scoreboard players get #pitch temporary



tag @e remove new

