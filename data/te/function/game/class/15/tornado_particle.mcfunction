execute store result score #sha_temp temporary run scoreboard players get @s portalcooldown
scoreboard players remove #sha_temp temporary 1
scoreboard players operation #sha_temp temporary %= #20 temporary
execute if score #sha_temp temporary matches 0 run function te:game/class/15/tornado_particle2

execute if score #sha_temp temporary matches 0 store result storage temp: temp.uid int 1 run scoreboard players get @s pet_owner_uid
execute if score #sha_temp temporary matches 0 if entity @s[tag=team-blue] run data modify storage temp: temp.team set value blue
execute if score #sha_temp temporary matches 0 if entity @s[tag=team-yellow] run data modify storage temp: temp.team set value yellow
execute if score #sha_temp temporary matches 0 if entity @s[tag=team-red] run data modify storage temp: temp.team set value red
execute if score #sha_temp temporary matches 0 if entity @s[tag=team-green] run data modify storage temp: temp.team set value green
execute if score #sha_temp temporary matches 0 run function te:game/class/15/tornado_damage with storage temp: temp


