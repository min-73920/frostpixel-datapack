scoreboard players set @s passive2_count 0
scoreboard players set @s passive2_ct 0
effect give @s speed 5 0 true
scoreboard players add @s charge 20
execute at @s run playsound entity.spider.ambient master @a ~ ~ ~ 1 1
execute at @s run particle witch ~ ~.5 ~ 0 0 0 1 10 force
