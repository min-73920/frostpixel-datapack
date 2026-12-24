execute store result score #temp temporary run data get entity @s Health
execute if score #temp temporary matches ..20 if score @s passive_ct matches ..0 run function te:game/class/1/passive1
execute if score @s passive_ct matches 770 run effect clear @s resistance
execute if score @s passive_ct matches 770 run effect clear @s regeneration
