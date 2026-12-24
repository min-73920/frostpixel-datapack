scoreboard players set #temp temporary 0
execute store result score #temp temporary run random value 1..3
execute if score #temp temporary matches 1 run particle instant_effect{color:[1.000,0.000,0.000]} ~ ~ ~ 0.2 0.01 0.2 0 1 normal
execute if score #temp temporary matches 2 run particle instant_effect{color:[0.510,0.012,0.012]} ~ ~ ~ 0.2 0.01 0.2 0 1 normal
execute if score #temp temporary matches 3 run particle instant_effect{color:[0.431,0.035,0.035]} ~ ~ ~ 0.2 0.01 0.2 0 1 normal
