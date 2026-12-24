scoreboard players set @s passive_ct 80
function te:game/class/4/get_team
execute store result score #temp temporary run random value 1..7
execute at @s run function te:game/class/4/companion with storage temp: temp
