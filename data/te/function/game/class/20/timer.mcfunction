execute store result score #hp temporary run data get entity @s Health 100
execute if score #hp temporary matches ..2399 unless score @s passive2_ct matches 1.. run function te:game/class/20/passive2

function te:game/class/20/parrot

execute if score @s passive2_count matches 2..3 run function te:game/class/20/parrot_attack