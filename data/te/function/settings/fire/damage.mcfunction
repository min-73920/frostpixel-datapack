scoreboard players remove @s fire_duration 1
execute if score @s fire_duration matches ..0 run function te:settings/fire/damage2
execute if score @s fire_duration matches ..0 run scoreboard players add @s fire_duration 20