execute store result storage temp: temp.r int 1 run scoreboard players get @s passive3_count
execute store result storage temp: temp.uid int 1 run scoreboard players get @s uid


execute if score @s passive_ct matches 0 at @s run function te:game/class/20/parrot_summon with storage temp: temp


execute at @s run function te:game/class/20/parrot2 with storage temp: temp
