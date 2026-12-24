effect give @s saturation 2 0 true
scoreboard players add @s add_food 10
item modify entity @s saddle te:add_exhaustion
scoreboard players add @s heal 200
execute at @s run playsound entity.elder_guardian.hurt master @a ~ ~ ~ 1 1.5

scoreboard players set @s passive_count 0