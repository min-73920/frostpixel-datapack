tag @e remove new
summon block_display ~ ~ ~ {Tags:["killat0","new",tnt_arm]}
execute as @e[tag=new] run scoreboard players set @s portalcooldown 4

execute as @e[tag=new] store result score @s tnt_uid run random value -1000000000..1000000000
execute as @e[tag=new] store result storage tnt: tnt.uid int 1 run scoreboard players get @s tnt_uid
# default = 1, set #tnt_power temporary 値で強さ変えられる 10倍
data modify storage tnt: tnt.power set value 1
execute if score #tnt_power temporary matches 1.. store result storage tnt: tnt.power int 0.1 run scoreboard players get #tnt_power temporary
scoreboard players reset #tnt_power temporary
execute as @e[tag=new] at @s run function te:explode/start with storage tnt: tnt
data remove storage tnt: tnt
tag @e remove new

