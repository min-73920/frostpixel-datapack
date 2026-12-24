scoreboard players set @s temporary 0
data modify storage temp: temp.pitch set value 0
data modify storage temp: temp.turn set value 3
execute if entity @s[tag=team-blue] run data modify storage temp: temp.team set value blue
execute if entity @s[tag=team-yellow] run data modify storage temp: temp.team set value yellow
execute if entity @s[tag=team-red] run data modify storage temp: temp.team set value red
execute if entity @s[tag=team-green] run data modify storage temp: temp.team set value green
function te:game/class/15/circle with storage temp: temp
execute at @s run playsound minecraft:entity.ender_dragon.flap master @a ~ ~ ~ 1 0

