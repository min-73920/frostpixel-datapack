execute if score @s passive2_ct matches ..0 run scoreboard players set @s passive2_ct 400
execute if score @s passive2_ct matches 200 run scoreboard players set @s passive2_count 0
execute if score @s passive2_ct matches 200 store result score @s passive2_count run random value 1..6

# 1 : Speed I + Regen I (11s)
execute if score @s passive2_ct matches 1 if score @s passive2_count matches 1 run effect give @s minecraft:speed 11 0 true
execute if score @s passive2_ct matches 1 if score @s passive2_count matches 1 run effect give @s minecraft:regeneration 11 0 true

# 2 : Resistance I (7s)
execute if score @s passive2_ct matches 1 if score @s passive2_count matches 2 run effect give @s minecraft:resistance 7 0 true

# 3 : attack damage +75%
execute if score @s passive2_ct matches 1 if score @s passive2_count matches 3 run scoreboard players add @s attack_damage_percent 75
# 4 : Regeneration III (5s)
execute if score @s passive2_ct matches 1 if score @s passive2_count matches 4 run effect give @s minecraft:regeneration 5 2 true

# 5 : Speed II (8s)
execute if score @s passive2_ct matches 1 if score @s passive2_count matches 5 run effect give @s minecraft:speed 8 1 true

# 6 : Absorption II (8s)
execute if score @s passive2_ct matches 1 if score @s passive2_count matches 6 run effect give @s minecraft:absorption 8 1 true


# 演出
execute if score @s passive2_ct matches 1 if score @s passive2_count matches 4 run playsound minecraft:entity.cat.ambient master @a ~ ~ ~ 1 0
execute if score @s passive2_ct matches 1 if score @s passive2_count matches 2 run playsound minecraft:block.anvil.place master @a ~ ~ ~ 1 0
execute if score @s passive2_ct matches 1 if score @s passive2_count matches 3 run playsound item.firecharge.use master @a ~ ~ ~ 1 0
execute if score @s passive2_ct matches 1 if score @s passive2_count matches 3 run particle block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0 0 0 0 30 normal
execute if score @s passive2_ct matches 1 if score @s passive2_count matches 4 anchored eyes positioned ^ ^ ^0.001 run particle heart ~ ~0.8 ~ 0 0 0 0 10 normal
execute if score @s passive2_ct matches 1 if score @s passive2_count matches 5 run particle minecraft:firework ~ ~ ~ 0 0 0 1 30
execute if score @s passive2_ct matches 1..2 if score @s passive2_count matches 6 run playsound minecraft:block.grass.break master @a ~ ~ ~ 1 0
execute if score @s passive2_ct matches 1..2 if score @s passive2_count matches 6 run playsound minecraft:block.grass.break master @a ~ ~ ~ 1 0
execute if score @s passive2_ct matches 1 if score @s passive2_count matches 5 run playsound minecraft:entity.firework_rocket.large_blast master @a ~ ~ ~ 1 0

