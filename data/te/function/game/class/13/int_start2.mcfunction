# res中全ての実行をtickでする
execute if score @s divine_intervention_time matches 66 run kill @e[type=item,distance=..10]
execute if score @s divine_intervention_time matches 66 run scoreboard players set @s divine_intervention_count 0
execute if score @s divine_intervention_time matches 60 run function te:game/class/13/paste
execute if score @s divine_intervention_time matches 60 run effect give @s night_vision infinite 0 true
execute if score @s divine_intervention_time matches 60.. run effect give @s resistance 4 4 true
execute if score @s divine_intervention_time matches 60.. run attribute @s max_health base set 0.5
execute if score @s divine_intervention_time matches 60.. run attribute @s knockback_resistance base set 10
execute if score @s divine_intervention_time matches 60.. run attribute @s fall_damage_multiplier base set 0


execute if score @s divine_intervention_time matches 60 at @s run playsound block.note_block.pling master @s ~ ~ ~ 1 1
execute if score @s divine_intervention_time matches 40 at @s run playsound block.note_block.pling master @s ~ ~ ~ 1 1.5
execute if score @s divine_intervention_time matches 20 at @s run playsound block.note_block.pling master @s ~ ~ ~ 1 2

execute if score @s divine_intervention_time matches 1..60 if score @s divine_intervention_count matches 1.. run function te:game/class/13/undying

execute if score @s angel_skill_timer matches 1 if score @s divine_intervention_time matches 2..60 run scoreboard players set @s divine_intervention_time 2

execute if score @s divine_intervention_time matches 1 run scoreboard players set @s angel_skill_timer 0
execute if score @s divine_intervention_time matches 1 run attribute @s max_health base set 44
execute if score @s divine_intervention_time matches 1 run attribute @s knockback_resistance base reset
execute if score @s divine_intervention_time matches 1 run attribute @s fall_damage_multiplier base reset
execute if score @s divine_intervention_time matches 1 run kill @s
execute if score @s divine_intervention_time matches 1 run scoreboard players reset @s divine_intervention_time
