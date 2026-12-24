data remove storage temp: temp
execute store result storage temp: temp.yaw int 0.01 run scoreboard players get @s dread_yaw
execute store result storage temp: temp.pitch int 0.01 run scoreboard players get @s dread_pitch
execute store result storage temp: temp.uid int 1 run scoreboard players get @s pet_owner_uid

execute if entity @s[tag=team-green] run data modify storage temp: temp.team set value green
execute if entity @s[tag=team-blue] run data modify storage temp: temp.team set value blue
execute if entity @s[tag=team-yellow] run data modify storage temp: temp.team set value yellow
execute if entity @s[tag=team-red] run data modify storage temp: temp.team set value red

execute unless block ~ ~ ~ #te:real_air unless block ~ ~ ~ ladder run kill @s

function te:game/class/9/fire_tick2 with storage temp: temp
execute if entity @s[tag=!blazing] at @s run particle flame ~ ~ ~ 0 0 0 0 1 normal
execute if entity @s[tag=blazing] at @s run particle lava ~ ~ ~ 0 0 0 0 1 normal



