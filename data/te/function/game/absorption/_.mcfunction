data remove storage temp: temp
data modify storage temp: temp.duration set value 0
execute store result storage temp: temp.duration int 1 run data get entity @s active_effects[{id:"minecraft:absorption"}].duration 0.05
execute store result storage temp: temp.AbsorptionAmount int 1 run data get entity @s AbsorptionAmount
function te:game/absorption/_2 with storage temp: temp
