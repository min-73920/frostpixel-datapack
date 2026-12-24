data remove storage temp: temp
execute store result storage temp: temp.yaw int 0.01 run scoreboard players get @s dread_yaw
execute store result storage temp: temp.pitch int 0.01 run scoreboard players get @s dread_pitch

execute if entity @s[tag=team-green] run data modify storage temp: temp.team set value green
execute if entity @s[tag=team-yellow] run data modify storage temp: temp.team set value yellow
execute if entity @s[tag=team-blue] run data modify storage temp: temp.team set value blue
execute if entity @s[tag=team-red] run data modify storage temp: temp.team set value red
execute store result storage temp: temp.uid int 1 run scoreboard players get @s pet_owner_uid



function te:game/class/20/cannon2 with storage temp: temp

tag @e remove this
tag @s add this
execute at @s unless block ~ ~ ~ #te:real_air unless block ~ ~ ~ ladder unless entity @s[tag=used] run function te:game/class/20/explode with storage temp: temp
execute at @s positioned ^ ^ ^-1 unless block ~ ~ ~ #te:real_air unless block ~ ~ ~ ladder unless entity @s[tag=used] run function te:game/class/20/explode with storage temp: temp
tag @e remove this
