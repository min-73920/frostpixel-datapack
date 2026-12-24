$execute at @s as @a[team=!$(team),distance=..4,gamemode=survival] run scoreboard players add @s _damage 200
execute at @s run playsound entity.sheep.death master @a ~ ~ ~ 1 1.5
