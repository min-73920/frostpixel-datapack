execute as @a at @s run attribute @s explosion_knockback_resistance base set 0
execute as @a at @s run stopsound @s * entity.generic.explode
execute as @a[tag=survival] at @s run gamemode survival
tag @a remove survival

execute at @s run fill ~-10 ~-10 ~-10 ~10 ~10 ~10 stone replace mushroom_stem
execute at @s run fill ~-10 ~-10 ~-10 ~10 ~10 ~10 cobblestone replace red_mushroom_block
