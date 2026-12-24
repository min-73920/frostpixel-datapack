execute if score @s passive_ct matches 1..100 run scoreboard players set @s passive_ct 801
execute if score @s passive2_ct matches 1..100 run scoreboard players set @s passive2_ct 801

execute if score @s passive_ct matches 801 at @s run playsound minecraft:entity.goat.ram_impact master @a ~ ~ ~ 1 0
execute if score @s passive2_ct matches 801 at @s run playsound minecraft:entity.goat.ram_impact master @a ~ ~ ~ 1 0

execute if score @s passive_ct matches 801 at @s run playsound item.firecharge.use master @a ~ ~ ~ 1 0
execute if score @s passive2_ct matches 801 at @s run playsound item.firecharge.use master @a ~ ~ ~ 1 0

execute if score @s passive_ct matches 801 at @s run playsound entity.goat.screaming.death master @a ~ ~ ~ 1 1
execute if score @s passive2_ct matches 801 at @s run playsound entity.goat.screaming.death master @a ~ ~ ~ 1 1

execute if score @s passive_ct matches 801 at @s run scoreboard players add @s attack_damage_percent 20
execute if score @s passive2_ct matches 801 at @s run scoreboard players add @s attack_damage_percent 20

execute if score @s passive_ct matches 801 at @s run particle crit ~ ~1 ~ 0 0 0 1 30 normal
execute if score @s passive2_ct matches 801 at @s run particle crit ~ ~1 ~ 0 0 0 1 30 normal

execute if score @s passive_ct matches 801 at @s run effect give @s speed 5 0 true
execute if score @s passive2_ct matches 801 at @s run effect give @s speed 5 0 true

execute if score @s passive_ct matches 801 at @s run scoreboard players add @s heal 300
execute if score @s passive2_ct matches 801 at @s run scoreboard players add @s heal 300


execute if score @s passive_ct matches 801 at @s run return 0
execute if score @s passive2_ct matches 801 at @s run return 0

#execute if score @s charge >= @s max_rc_energy if score @s class_id matches 21 run tag @s add goat_skill
#execute if score @s charge >= @s max_rc_energy run function te:game/class/rc2 with storage temp: temp