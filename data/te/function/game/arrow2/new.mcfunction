data remove storage temp: temp
execute store result storage temp: temp.uid int 1 on origin run scoreboard players get @s uid
tag @s add detected
function te:game/arrow2/merge_arrow with storage temp: temp
execute if data entity @s {damage:2.0d} run data merge entity @s {damage:1.25d}
