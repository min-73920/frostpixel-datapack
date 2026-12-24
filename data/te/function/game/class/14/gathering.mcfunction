scoreboard players set @s iron_ore 0
scoreboard players set @s coal_ore 0
execute if score @s gathering_ct matches 1.. run return 0
# regene 2.5s
item modify entity @s saddle te:add_soothing_moo_owner
execute as @s run item modify entity @s saddle te:add_soothing_moo
scoreboard players set @s gathering_ct 200
execute at @s run playsound minecraft:item.firecharge.use master @a ~ ~ ~ 1 0

execute at @s run particle flame ~ ~1 ~ 0.3 0.3 0.3 0 30
