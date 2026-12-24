# RC ただ実行するだけ
# 条件
# エネルギー消費
execute if entity @s[tag=!ren_skill] run return 0
tag @s remove ren_skill

$execute at @s unless entity @a[team=!$(team),distance=..8,gamemode=survival] run tellraw @s [{"bold":false,"color":"red","italic":false,"text":"対象が見つかりませんでした。"}]
$execute at @s unless entity @a[team=!$(team),distance=..8,gamemode=survival] run return 0
tag @e remove attacker
tag @s add attacker
scoreboard players set @s skill_ct 10

execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy


execute store result storage temp: temp.uid int 1 run scoreboard players get @s uid
$execute at @s as @a[team=!$(team),distance=..8,gamemode=survival] run function te:game/class/18/skill


execute at @s run playsound minecraft:entity.zombie.break_wooden_door master @a ~ ~ ~ 1 1


tag @e remove attacker