# hp
execute store result score #hp temporary run data get entity @s Health 100
execute store result score #max_hp temporary run attribute @s max_health get 100
scoreboard players operation #max_hp temporary -= #hp temporary
scoreboard players operation #max_hp temporary *= #bond_heal_percent temporary
scoreboard players operation #max_hp temporary /= #100 temporary
scoreboard players operation @s heal += #max_hp temporary

scoreboard players operation #bond_heal_percent temporary *= #50 temporary
scoreboard players operation #bond_heal_percent temporary /= #100 temporary

scoreboard players operation #bond_heal_count temporary += #max_hp temporary


# charge
scoreboard players operation #energy_heal temporary = @s melee_eph
execute if score @s melee_eph < @s bow_eph run scoreboard players operation #energy_heal temporary = @s bow_eph 
scoreboard players operation #energy_heal temporary *= #3 temporary
scoreboard players operation @s charge += #energy_heal temporary

execute store result storage temp: temp.result double 0.01 run scoreboard players get #max_hp temporary
execute store result storage temp: temp.result2 int 1 run scoreboard players get #energy_heal temporary

function te:game/class/11/result with storage temp: temp