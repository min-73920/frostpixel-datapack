effect give @s resistance 2 0 true
effect give @s regeneration 2 4 true
scoreboard players set @s passive_ct 800
execute at @s run playsound minecraft:block.note_block.bit master @a ~ ~ ~ 1 0
#execute at @s run particle happy_villager ~ ~ ~ 1 1 1 0 150 normal
execute at @s run particle glow ~ ~ ~ 1 1 1 0 150 normal
