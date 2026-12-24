execute at @s run playsound minecraft:entity.zombie.infect master @a ~ ~ ~ 1 1
execute at @s run playsound minecraft:entity.zombie.infect master @a ~ ~ ~ 1 1
scoreboard players operation @s charge -= @s max_rc_energy2


execute if score @s eps_start_count matches 2.. run scoreboard players set @s eps_start_count 2
scoreboard players remove @s eps_start_count 1
