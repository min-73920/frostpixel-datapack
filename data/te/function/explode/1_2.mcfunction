execute as @a at @s run attribute @s explosion_knockback_resistance base set 10
execute as @a at @s run stopsound @s * entity.generic.explode
execute as @a[gamemode=survival] run tag @s add survival
execute as @a[tag=survival] run gamemode creative

execute at @s run fill ~-10 ~-10 ~-10 ~10 ~10 ~10 mushroom_stem replace stone
execute at @s run fill ~-10 ~-10 ~-10 ~10 ~10 ~10 red_mushroom_block replace cobblestone
