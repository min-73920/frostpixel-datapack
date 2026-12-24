## バイクを動かす
# 乗っていてかつそれがコントロール可能か
scoreboard players set #riding temporary 0
execute store success score #riding temporary on vehicle if entity @s[type=pig]
execute if score #riding temporary matches 0 run return 0

# 全体のspeed 使用する場合ここから取って使う
#scoreboard players set #speed temporary 1800
execute unless score @s horse_speed matches -10000.. run scoreboard players set @s horse_speed 1800
execute store result score #speed temporary run scoreboard players get @s horse_speed


# speeddown
execute on vehicle at @s if block ~ ~ ~ #te:waterlava if entity @s[type=!#te:canswim] run scoreboard players operation #speed temporary /= #4 temporary
execute on vehicle at @s unless block ~ ~ ~ #te:waterlava if entity @s[type=#te:canswim] run scoreboard players operation #speed temporary /= #4 temporary


execute if predicate {"condition":"minecraft:entity_properties","entity":"this","predicate":{"type_specific":{"type":"minecraft:player","input":{"forward":true}}}} run tag @s add move.forward
execute if predicate {"condition":"minecraft:entity_properties","entity":"this","predicate":{"type_specific":{"type":"minecraft:player","input":{"backward":true}}}} run tag @s add move.backward
execute if predicate {"condition":"minecraft:entity_properties","entity":"this","predicate":{"type_specific":{"type":"minecraft:player","input":{"left":true}}}} run tag @s add move.left
execute if predicate {"condition":"minecraft:entity_properties","entity":"this","predicate":{"type_specific":{"type":"minecraft:player","input":{"right":true}}}} run tag @s add move.right

scoreboard players set #move_split_count temporary 0
execute if entity @s[tag=move.forward] run scoreboard players add #move_split_count temporary 1
execute if entity @s[tag=move.backward] run scoreboard players add #move_split_count temporary 1
execute if entity @s[tag=move.left] run scoreboard players add #move_split_count temporary 1
execute if entity @s[tag=move.right] run scoreboard players add #move_split_count temporary 1


scoreboard players set #speed_split_num temporary 0
scoreboard players operation #speed_split_num temporary = #speed temporary
scoreboard players operation #speed_split_num temporary /= #move_split_count temporary

scoreboard players set #move_forward temporary 0
scoreboard players set #move_backward temporary 0
scoreboard players set #move_left temporary 0
scoreboard players set #move_right temporary 0

execute if entity @s[tag=move.forward] run scoreboard players operation #move_forward temporary = #speed_split_num temporary
execute if entity @s[tag=move.backward] run scoreboard players operation #move_backward temporary = #speed_split_num temporary
execute if entity @s[tag=move.left] run scoreboard players operation #move_left temporary = #speed_split_num temporary
execute if entity @s[tag=move.right] run scoreboard players operation #move_right temporary = #speed_split_num temporary

execute store result score #vehicle_speed temporary on vehicle run attribute @s movement_speed get 1000

#tellraw @s {"score":{"name":"#move_forward","objective":"temporary"}}
#tellraw @s {"score":{"name":"#vehicle_speed","objective":"temporary"}}

execute if entity @s[tag=move.forward] run scoreboard players operation #move_forward temporary *= #vehicle_speed temporary
execute if entity @s[tag=move.backward] run scoreboard players operation #move_backward temporary *= #vehicle_speed temporary
execute if entity @s[tag=move.left] run scoreboard players operation #move_left temporary *= #vehicle_speed temporary
execute if entity @s[tag=move.right] run scoreboard players operation #move_right temporary *= #vehicle_speed temporary

#tellraw @s {"score":{"name":"#move_forward","objective":"temporary"}}

data remove storage horse: horse
execute store result storage horse: horse.w double 0.00000085 run scoreboard players get #move_forward temporary
execute store result storage horse: horse.s double 0.00000085 run scoreboard players get #move_backward temporary
execute store result storage horse: horse.a double 0.00000085 run scoreboard players get #move_left temporary
execute store result storage horse: horse.d double 0.00000085 run scoreboard players get #move_right temporary
execute store result storage horse: horse.r0 double 1 run data get entity @s Rotation[0]
execute store result storage horse: horse.r1 double 1 run data get entity @s Rotation[1]
execute on vehicle at @s unless block ~ ~ ~ #te:waterlava run data modify storage horse: horse.r1 set value 0



#execute store result storage horse: horse.0 double
#execute store result storage horse: horse.2 double

function te:game/class/4/tp with storage horse: horse