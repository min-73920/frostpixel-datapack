scoreboard players set #temp temporary 0
execute store result score #temp temporary run random value 1..3
execute if score #temp temporary matches 1 run particle instant_effect{color:[0.412,0.412,0.412]} ~ ~ ~ 0.2 0.01 0.2 0 1 normal
execute if score #temp temporary matches 2 run particle instant_effect{color:[0.251,0.251,0.251]} ~ ~ ~ 0.2 0.01 0.2 0 1 normal
execute if score #temp temporary matches 3 run particle instant_effect{color:[0.180,0.180,0.180]} ~ ~ ~ 0.2 0.01 0.2 0 1 normal
