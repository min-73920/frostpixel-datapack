execute if score @s gathering_ct matches 1.. run return 0
give @s arrow 3
execute as @e[type=arrow,scores={class_temporary_1=1}] run kill @s
scoreboard players set @s gathering_ct 60
execute at @s run playsound entity.item.pickup master @a ~ ~ ~ 1 0