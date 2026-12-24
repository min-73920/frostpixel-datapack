data remove storage temp: temp
execute store result storage temp: temp.yaw int 0.01 run scoreboard players get @s dread_yaw
execute store result storage temp: temp.pitch int 0.01 run scoreboard players get @s dread_pitch
execute if entity @s[tag=team-green] run data modify storage temp: temp.team set value green
execute if entity @s[tag=team-yellow] run data modify storage temp: temp.team set value yellow
execute if entity @s[tag=team-blue] run data modify storage temp: temp.team set value blue
execute if entity @s[tag=team-red] run data modify storage temp: temp.team set value red

execute if entity @s[tag=death] run tp @s ~ ~-2000 ~

execute if entity @s[tag=death] run kill @s
execute at @s unless block ~ ~ ~ #te:real_air unless block ~ ~ ~ ladder unless entity @s[tag=used] run tag @s add death




function te:game/class/21/rush2 with storage temp: temp
#execute unless block ~ ~ ~ #te:real_air unless block ~ ~ ~ ladder unless entity @s[tag=used,tag=kill_r] run tag @s add kill_r
#execute unless block ~ ~ ~ #te:real_air unless block ~ ~ ~ ladder unless entity @s[tag=used] run tag @s add kill_r



