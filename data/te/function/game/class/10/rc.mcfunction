# RC ただ実行するだけ
# 条件
tag @a remove attacker
tag @a remove victim

execute at @s anchored eyes positioned ^ ^ ^0.001 run function te:game/class/10/tp with storage temp: temp

execute at @s unless entity @a[tag=victim] run tellraw @s [{"bold":false,"color":"red","italic":false,"text":"対象が見つかりませんでした。"}]
execute at @s unless entity @a[tag=victim] run return 0

# エネルギー消費
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy
scoreboard players set @s skill_ct 160

scoreboard players set @s passive2_count 1

tag @s add attacker

execute at @s run particle witch ~ ~ ~ 0 0.6 0 1 50
execute as @a[tag=victim] at @s positioned ^ ^ ^-0.5 if block ~ ~ ~ #te:real_air run tp @a[tag=attacker] ~ ~ ~ ~ 0
execute as @a[tag=victim] at @s positioned ^ ^ ^-0.5 unless block ~ ~ ~ #te:real_air positioned ^ ^ ^0.5 run tp @a[tag=attacker] ~ ~ ~ ~ 0



effect give @s speed 5 2 true


execute at @s run playsound entity.enderman.teleport master @a ~ ~ ~ 1 0
tag @a remove attacker
tag @a remove victim