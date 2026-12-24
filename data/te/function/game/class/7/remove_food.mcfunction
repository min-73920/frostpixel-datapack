$execute as @a[distance=..10,team=!$(team)] run scoreboard players add @s add_food 15
$execute as @a[distance=..10,team=!$(team)] run item modify entity @s saddle te:add_exhaustion
