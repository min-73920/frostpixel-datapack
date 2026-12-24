# RC ただ実行するだけ
# 条件
$execute at @s unless entity @a[team=!$(team),distance=..5.25,gamemode=survival] run tellraw @s [{"bold":false,"color":"red","italic":false,"text":"対象が見つかりませんでした。"}]
$execute at @s unless entity @a[team=!$(team),distance=..5.25,gamemode=survival] run return 0

# エネルギー消費
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy
scoreboard players set @s skill_ct 40

# tagつける
tag @a remove attacker
tag @a remove victim
tag @s add attacker
$execute at @s as @a[team=!$(team),distance=..5.25,gamemode=survival] run tag @s add victim
# ダメージ
execute as @a[tag=victim] run scoreboard players add @s _damage 350
# last_attacked_uid
execute as @a[tag=victim] run scoreboard players operation @s last_attacked_uid = @a[tag=attacker] uid

# healは2.45x人数
execute store result score #count temporary if entity @a[tag=victim]
scoreboard players operation #regene temporary = #count temporary
scoreboard players operation #regene temporary *= #245 temporary
execute if score #regene temporary matches 701.. run scoreboard players set #regene temporary 700
scoreboard players operation @s heal += #regene temporary

# チャージ人数分回復
scoreboard players operation #healenergy temporary = #count temporary
scoreboard players operation #healenergy temporary *= #10 temporary
scoreboard players operation @s charge += #healenergy temporary

# 引き寄せ
execute as @a[tag=victim] run function te:game/class/1/attract

# 演出
execute as @e[tag=attacker] at @s run summon block_display ~ ~ ~ {Tags:[killat0,sq_splash,new]}
execute as @e[tag=victim] at @s run summon block_display ~ ~ ~ {Tags:[killat0,sq_splash,new]}
execute as @e[tag=sq_splash,tag=new] run scoreboard players set @s portalcooldown 21
execute as @e[tag=sq_splash,tag=new] run tag @s remove new


execute at @s run playsound minecraft:entity.player.splash master @a ~ ~ ~ 1 1
tag @a remove attacker
tag @a remove victim