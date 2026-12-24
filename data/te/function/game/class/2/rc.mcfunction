# RC ただ実行するだけ
# 条件
# エネルギー消費
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy

# tagつける
tag @a remove healer
tag @a remove recieve
tag @s add healer
$execute at @s as @a[team=$(team),distance=..5,gamemode=survival,tag=!healer] run tag @s add recieve

# 回復
scoreboard players add @s heal 800
execute as @a[tag=recieve] at @s run scoreboard players add @s heal 500

# 演出
execute at @s run playsound entity.player.levelup master @a ~ ~ ~ 1 2
execute at @s run playsound entity.firework_rocket.blast master @a ~ ~ ~ 1 1
execute at @s run playsound entity.firework_rocket.blast master @a ~ ~ ~ 1 1
execute at @s positioned ~ ~1 ~ run particle flash{color:[0.173,0.780,0.173,1.00]} ~ ~ ~ 0 0 0 0 0 normal
execute at @s positioned ~ ~1 ~ run particle firework ~ ~ ~ 0 0 0 0.3 50 normal
execute as @a[tag=recieve] at @s run playsound minecraft:entity.zombie_villager.converted master @a ~ ~ ~ 1 2

tag @a remove healer
tag @a remove recieve