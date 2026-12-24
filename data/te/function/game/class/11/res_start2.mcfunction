# res中全ての実行をtickでする
execute if score @s phx_restime matches 52 run function te:game/class/11/passive2
execute if score @s phx_restime matches 52 run scoreboard players set @s passive2_count 0
execute if score @s phx_restime matches 52 run effect give @s night_vision infinite 0 true
execute if score @s phx_restime matches 52.. run effect give @s resistance 3 4 true
execute if score @s phx_restime matches 52.. run effect give @s weakness 3 255 true
execute if score @s phx_restime matches 52.. run effect give @s slowness 3 255 true
execute if score @s phx_restime matches 52.. run attribute @s minecraft:jump_strength base set 0
execute if score @s phx_restime matches 52.. run attribute @s gravity base set 0

execute if score @s phx_restime matches 60 run scoreboard players set #tnt_power temporary 30
execute if score @s phx_restime matches 60 run execute at @s run function te:explode/summon

execute if score @s phx_restime matches 60 run tag @e remove new
execute if score @s phx_restime matches 60 at @s positioned ~0.0 ~-2.1 ~0.0 run summon interaction ~ ~ ~ {Tags:["killat0","new"],width:1f,height:2.4f}
execute if score @s phx_restime matches 60 as @e[tag=new] run scoreboard players set @s portalcooldown 60
execute if score @s phx_restime matches 60 run tag @e remove new

execute if score @s phx_restime matches 60 at @s run playsound entity.ender_dragon.ambient master @a ~ ~ ~ 1 2
execute if score @s phx_restime matches 60 at @s run playsound entity.generic.explode master @a ~ ~ ~ 1 1
execute if score @s phx_restime matches 60 at @s run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{phx_pot:1}}}},distance=..10]
#execute if score @s phx_restime matches 60 run scoreboard players set @s melee_eph 0
#execute if score @s phx_restime matches 60 run scoreboard players set @s bow_eph 0
#execute if score @s phx_restime matches 60 run scoreboard players set @s eps 0
execute if score @s phx_restime matches 60 run title @s subtitle {"bold":false,"color":"yellow","italic":false,"text":"PHOENIX PASSIVE"}
execute if score @s phx_restime matches 60 run title @s title {"bold":true,"color":"red","italic":false,"text":"RESURRECTING"}



$execute if score @s phx_restime matches 1.. positioned $(x) $(y) $(z) if entity @s[distance=0.1..] run tp @s ~ ~ ~ $(yaw) $(pitch)
#execute if score @s phx_restime matches 1 run scoreboard players set @s melee_eph 14
#execute if score @s phx_restime matches 1 run scoreboard players set @s bow_eph 8
#execute if score @s phx_restime matches 1 run scoreboard players set @s eps 1

execute if score @s phx_restime matches 1 run effect clear @s resistance
execute if score @s phx_restime matches 1 run effect clear @s weakness
execute if score @s phx_restime matches 1 run effect clear @s slowness
execute if score @s phx_restime matches 1 run attribute @s minecraft:jump_strength base reset
execute if score @s phx_restime matches 1 run attribute @s minecraft:gravity base reset

execute if score @s phx_restime matches 1 run effect give @s resistance 12 1 true
execute if score @s phx_restime matches 1 run effect give @s weakness 12 1 true
execute if score @s phx_restime matches 1 run effect give @s speed 12 1 true





