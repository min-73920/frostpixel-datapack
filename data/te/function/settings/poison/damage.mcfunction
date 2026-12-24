scoreboard players remove @s poison_duration 1

scoreboard players operation #temp_poison temporary = @s poison_duration
scoreboard players operation #temp_poison temporary %= #12 temporary
execute if score #temp_poison temporary matches 0 run function te:settings/poison/damage2
