
execute if entity @s[tag=fk] run effect give @s regeneration 5 1 true
execute if entity @s[tag=fk] run effect give @s speed 6 2 true


execute if entity @s[tag=assisted] run effect give @s speed 3 1 true
execute if entity @s[tag=assisted] run scoreboard players add @s heal 100
