execute if score @s cookie matches 1.. run scoreboard players add @s charge 3
execute if score @s pumpkin_pie matches 1.. run scoreboard players add @s charge 12
execute if score @s apple matches 1.. run effect give @s regeneration 5 1 true

execute if score @s cookie matches 1.. run scoreboard players set @s cookie 0
execute if score @s pumpkin_pie matches 1.. run scoreboard players set @s pumpkin_pie 0
execute if score @s apple matches 1.. run scoreboard players set @s apple 0
execute at @s run playsound minecraft:entity.player.burp master @a ~ ~ ~ 1 0
