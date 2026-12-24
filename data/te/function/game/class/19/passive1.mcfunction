execute unless predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{flags:{is_sneaking:1b}}} run return 0
execute if score @s skill_ct matches 1.. run return 0

execute as @a[tag=attacker] at @s positioned ^ ^ ^-0.5 if block ~ ~ ~ #te:real_air run tp @a[tag=victim] ~ ~ ~ ~ 0
execute as @a[tag=attacker] at @s positioned ^ ^ ^-0.5 unless block ~ ~ ~ #te:real_air positioned ^ ^ ^0.5 run tp @a[tag=victim] ~ ~ ~ ~ 0
execute at @s run playsound entity.enderman.teleport master @a ~ ~ ~ 1 2
scoreboard players set @s passive_ct 200
