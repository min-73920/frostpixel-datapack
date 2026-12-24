execute if score @s charge matches 91.. run scoreboard players set @s charge 90


execute if score @s class_temporary_0 matches 1 run scoreboard players remove @s melee_eph 6
execute if score @s class_temporary_0 matches 1 run scoreboard players remove @s bow_eph 6
execute if score @s class_temporary_1 matches 1 run scoreboard players remove @s melee_eph 12
execute if score @s class_temporary_1 matches 1 run scoreboard players remove @s bow_eph 12
execute if score @s class_temporary_0 matches 1.. run scoreboard players remove @s class_temporary_0 1
execute if score @s class_temporary_1 matches 1.. run scoreboard players remove @s class_temporary_1 1


# class_temporary_2 = 前回のcharge記録
execute if score @s class_temporary_2 matches ..71 if score @s charge matches 72.. run scoreboard players set @s charge 72
execute if score @s class_temporary_2 matches ..71 if score @s charge matches 72.. if score @s class_temporary_0 matches 1.. run scoreboard players set @s class_temporary_0 1
execute if score @s class_temporary_2 matches ..71 if score @s charge matches 72.. if score @s class_temporary_1 matches 1.. run scoreboard players set @s class_temporary_1 1

execute if score @s class_temporary_2 matches ..29 if score @s charge matches 30.. at @s run playsound entity.arrow.hit_player master @s ~ ~ ~ 1 1.3
execute if score @s class_temporary_2 matches ..47 if score @s charge matches 48.. at @s run playsound entity.arrow.hit_player master @s ~ ~ ~ 1 1.5
execute if score @s class_temporary_2 matches ..71 if score @s charge matches 72.. at @s run playsound entity.arrow.hit_player master @s ~ ~ ~ 1 1.7


scoreboard players operation @s class_temporary_2 = @s charge

execute store result score #hp temporary run data get entity @s Health
execute if score @s class_temporary_4 matches 30.. if score #hp temporary matches ..29 unless score @s passive_ct matches 101.. run scoreboard players set @s passive_ct 100
execute if score @s class_temporary_4 matches 20.. if score #hp temporary matches ..19 unless score @s passive2_ct matches 101.. run scoreboard players set @s passive2_ct 100

execute if score @s class_temporary_4 matches 30.. if score #hp temporary matches ..29 unless score @s passive_ct matches 101.. at @s run playsound minecraft:entity.goat.prepare_ram master @s ~ ~ ~ 1 0.7
execute if score @s class_temporary_4 matches 20.. if score #hp temporary matches ..19 unless score @s passive2_ct matches 101.. at @s run playsound minecraft:entity.goat.prepare_ram master @s ~ ~ ~ 1 0.8
execute if score @s class_temporary_4 matches 30.. if score #hp temporary matches ..29 unless score @s passive_ct matches 101.. at @s run playsound item.firecharge.use master @s ~ ~ ~ 1 0.7
execute if score @s class_temporary_4 matches 20.. if score #hp temporary matches ..19 unless score @s passive2_ct matches 101.. at @s run playsound item.firecharge.use master @s ~ ~ ~ 1 0.8

execute if score @s passive_ct matches 101 run scoreboard players set @s passive_ct 0
execute if score @s passive2_ct matches 101 run scoreboard players set @s passive2_ct 0

scoreboard players operation @s class_temporary_4 = #hp temporary
execute if score @s passive_ct matches 701 run scoreboard players remove @s attack_damage_percent 20
execute if score @s passive2_ct matches 701 run scoreboard players remove @s attack_damage_percent 20

execute if score @s passive_ct matches 701 at @s run playsound minecraft:entity.sheep.death master @a ~ ~ ~ 1 0
execute if score @s passive2_ct matches 701 at @s run playsound minecraft:entity.sheep.death master @a ~ ~ ~ 1 0
execute if score @s passive_ct matches 701 at @s run playsound block.fire.extinguish master @a ~ ~ ~ 1 1.8
execute if score @s passive2_ct matches 701 at @s run playsound block.fire.extinguish master @a ~ ~ ~ 1 2
