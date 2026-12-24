execute if score @s passive_count matches 4 at @s run playsound block.anvil.place master @a ~ ~ ~ 1 1.5
execute if score @s passive_count matches 3 at @s run playsound block.anvil.place master @a ~ ~ ~ 1 1.6
execute if score @s passive_count matches 2 at @s run playsound block.anvil.place master @a ~ ~ ~ 1 1.7
execute if score @s passive_count matches 1 at @s run playsound block.anvil.place master @a ~ ~ ~ 1 1.8

scoreboard players remove @s passive_count 1
scoreboard players add @s heal 200
