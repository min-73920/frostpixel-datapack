data remove storage temp: temp
execute store result storage temp: temp.amplifier int 1 run data get entity @s active_effects[{id:"minecraft:luck"}].amplifier
function te:game/arrow2/get_owner_energy with storage temp: temp
effect clear @s luck
