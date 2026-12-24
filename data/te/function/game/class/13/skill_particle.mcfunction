scoreboard players remove @s temporary 15
$execute positioned ~ ~2.2 ~ rotated 0 ~ rotated ~$(yaw) ~ positioned ^ ^ ^0.4 run particle dust{color:[1.000,1.000,0.000],scale:0.6} ~ ~ ~ 0 0 0 0 1 normal
$execute positioned ~ ~2.2 ~ rotated 90 ~ rotated ~$(yaw) ~ positioned ^ ^ ^0.4 run particle dust{color:[1.000,1.000,0.000],scale:0.6} ~ ~ ~ 0 0 0 0 1 normal
$execute positioned ~ ~2.2 ~ rotated 180 ~ rotated ~$(yaw) ~ positioned ^ ^ ^0.4 run particle dust{color:[1.000,1.000,0.000],scale:0.6} ~ ~ ~ 0 0 0 0 1 normal
$execute positioned ~ ~2.2 ~ rotated 270 ~ rotated ~$(yaw) ~ positioned ^ ^ ^0.4 run particle dust{color:[1.000,1.000,0.000],scale:0.6} ~ ~ ~ 0 0 0 0 1 normal


execute store result storage temp: temp.yaw int 1 run scoreboard players get @s temporary
execute if score @s temporary matches 1.. run function te:game/class/13/skill_particle with storage temp: temp