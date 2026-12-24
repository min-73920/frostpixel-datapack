##### =========================
##### MegaWalls tick
##### =========================


# -----------------------------
# Bossbar（残り時間そのまま表示）
# -----------------------------

# 時間
# 秒 = portalcooldown / 20
scoreboard players operation #temp temporary = @s portalcooldown
scoreboard players operation #temp temporary -= #200 temporary
scoreboard players operation #sec temporary = #temp temporary
scoreboard players operation #sec temporary /= #20 temporary
# 分
scoreboard players operation #min temporary = #sec temporary
scoreboard players operation #min temporary /= #60 temporary

scoreboard players operation #sec temporary %= #60 temporary
execute store result storage temp: temp.min int 1 run scoreboard players get #min temporary
execute store result storage temp: temp.sec int 1 run scoreboard players get #sec temporary

# チーム人数
execute store result storage temp: temp.r_count int 1 if entity @a[gamemode=survival,team=red]
execute store result storage temp: temp.b_count int 1 if entity @a[gamemode=survival,team=blue]
execute store result storage temp: temp.g_count int 1 if entity @a[gamemode=survival,team=green]
execute store result storage temp: temp.y_count int 1 if entity @a[gamemode=survival,team=yellow]

scoreboard players set #r_count temporary 0
scoreboard players set #b_count temporary 0
scoreboard players set #g_count temporary 0
scoreboard players set #y_count temporary 0

execute store result score #r_count temporary if entity @a[gamemode=survival,team=red]
execute store result score #b_count temporary if entity @a[gamemode=survival,team=blue]
execute store result score #g_count temporary if entity @a[gamemode=survival,team=green]
execute store result score #y_count temporary if entity @a[gamemode=survival,team=yellow]

# FK
scoreboard players set #red_fk temporary 0
scoreboard players set #blue_fk temporary 0
scoreboard players set #green_fk temporary 0
scoreboard players set #yellow_fk temporary 0

execute as @a[gamemode=survival,team=red] run scoreboard players operation #red_fk temporary += @s finalkills
execute as @a[gamemode=survival,team=blue] run scoreboard players operation #blue_fk temporary += @s finalkills
execute as @a[gamemode=survival,team=green] run scoreboard players operation #green_fk temporary += @s finalkills
execute as @a[gamemode=survival,team=yellow] run scoreboard players operation #yellow_fk temporary += @s finalkills

#execute store result storage temp: temp.r_fk int 1 run scoreboard players get #red_fk temporary
#execute store result storage temp: temp.b_fk int 1 run scoreboard players get #blue_fk temporary
#execute store result storage temp: temp.g_fk int 1 run scoreboard players get #green_fk temporary
#execute store result storage temp: temp.y_fk int 1 run scoreboard players get #yellow_fk temporary

scoreboard players set #red_dmg temporary 0
scoreboard players set #blue_dmg temporary 0
scoreboard players set #green_dmg temporary 0
scoreboard players set #yellow_dmg temporary 0

execute store result storage temp: temp.r_dmg int 0.01 run scoreboard players operation #red_dmg temporary += @a[team=red,gamemode=survival] damage_dealt
execute store result storage temp: temp.b_dmg int 0.01 run scoreboard players operation #blue_dmg temporary += @a[team=blue,gamemode=survival] damage_dealt
execute store result storage temp: temp.g_dmg int 0.01 run scoreboard players operation #green_dmg temporary += @a[team=green,gamemode=survival] damage_dealt
execute store result storage temp: temp.y_dmg int 0.01 run scoreboard players operation #yellow_dmg temporary += @a[team=yellow,gamemode=survival] damage_dealt

execute if score #r_count temporary matches 0 run data modify storage temp: temp.red set value gray 
execute if score #b_count temporary matches 0 run data modify storage temp: temp.blue set value gray
execute if score #g_count temporary matches 0 run data modify storage temp: temp.green set value gray
execute if score #y_count temporary matches 0 run data modify storage temp: temp.yellow set value gray

execute if score #r_count temporary matches 1.. run data modify storage temp: temp.red set value red 
execute if score #b_count temporary matches 1.. run data modify storage temp: temp.blue set value blue
execute if score #g_count temporary matches 1.. run data modify storage temp: temp.green set value green
execute if score #y_count temporary matches 1.. run data modify storage temp: temp.yellow set value yellow

# scoreboard
function te:map/scoreboard with storage temp: temp

# 残り1チームだった場合即時終了
scoreboard players set #alive temporary 0

execute if score #r_count temporary matches 1.. run scoreboard players add #alive temporary 1
execute if score #b_count temporary matches 1.. run scoreboard players add #alive temporary 1
execute if score #g_count temporary matches 1.. run scoreboard players add #alive temporary 1
execute if score #y_count temporary matches 1.. run scoreboard players add #alive temporary 1

execute if score @s portalcooldown matches 201.. if score #alive temporary matches 1 run scoreboard players set @n[tag=game_timer] portalcooldown 200


# -----------------------------
# 開始前 10 秒（18400 ～ 18201）
# -----------------------------
execute if score @s portalcooldown matches 18400 run tellraw @a {"text":"残り10秒でゲームを開始します。","color":"yellow"}
execute if score @s portalcooldown matches 18260 run title @a title {"text":"3","color":"red"}
execute if score @s portalcooldown matches 18240 run title @a title {"text":"2","color":"gold"}
execute if score @s portalcooldown matches 18220 run title @a title {"text":"1","color":"green"}


execute if score @s portalcooldown matches 18400 run playsound block.note_block.pling master @a ~ ~ ~ 0.7 1.2

execute if score @s portalcooldown matches 18260 run title @a title {"text":"3","color":"red"}
execute if score @s portalcooldown matches 18260 run playsound block.note_block.pling master @a ~ ~ ~ 1 1

execute if score @s portalcooldown matches 18240 run title @a title {"text":"2","color":"gold"}
execute if score @s portalcooldown matches 18240 run playsound block.note_block.pling master @a ~ ~ ~ 1 1

execute if score @s portalcooldown matches 18220 run title @a title {"text":"1","color":"green"}
execute if score @s portalcooldown matches 18220 run playsound block.note_block.pling master @a ~ ~ ~ 1 1


# -----------------------------
# ゲーム開始（18200）
# -----------------------------
# ここでTP
execute if score @s portalcooldown matches 18200 as @a run function te:map/display_classname
execute if score @s portalcooldown matches 18200 run function te:map/spawnpoint
execute if score @s portalcooldown matches 18200 if score #worldborder temporary matches 1 run function te:map/worldborder
execute if score @s portalcooldown matches 18200 run title @a title {"text":"ゲーム開始","color":"gold"}
execute if score @s portalcooldown matches 18200 run effect give @a instant_health 1 200
execute if score @s portalcooldown matches 18200 run effect give @a saturation 1 200
execute if score @s portalcooldown matches 18200 run scoreboard players set @a charge 100
execute if score @s portalcooldown matches 18199 run scoreboard players set @a charge 100

execute if score @s portalcooldown matches 18200 run kill @e[type=blaze]
execute if score @s portalcooldown matches 18200 run kill @e[tag=companion]
execute if score @s portalcooldown matches 18200 as @a at @s run playsound block.anvil.place master @s ~ ~ ~ 1 1.5
execute if score @s portalcooldown matches 18200 run gamerule pvp true

execute if score @s portalcooldown matches 18200 as @a[scores={class_id=11}] run scoreboard players set @s passive2_count 1

# -----------------------------
# 経過アラート
# -----------------------------
# 残り10分
execute if score @s portalcooldown matches 12200 run tellraw @a {"text":"残り10分です。","color":"yellow"}
execute if score @s portalcooldown matches 12200 as @a at @s run playsound block.note_block.hat master @s ~ ~ ~ 0.8 1

# 残り5分
execute if score @s portalcooldown matches 6200 run tellraw @a {"text":"残り5分です。","color":"yellow"}
execute if score @s portalcooldown matches 6200 as @a at @s run playsound block.note_block.hat master @s ~ ~ ~ 0.8 1

# 残り1分
execute if score @s portalcooldown matches 1400 run tellraw @a {"text":"残り1分です。","color":"yellow"}
execute if score @s portalcooldown matches 1400 as @a at @s run playsound block.note_block.hat master @s ~ ~ ~ 1 1.2
execute if score @s portalcooldown matches 800 run tellraw @a {"text":"残り30秒です。","color":"yellow"}
execute if score @s portalcooldown matches 800 as @a at @s run playsound block.note_block.hat master @s ~ ~ ~ 1 1.2


# -----------------------------
# ゲーム終了（200）
# -----------------------------
execute if score @s portalcooldown matches 400 run tellraw @a {"text":"ゲーム開始まで残り10秒です。","color":"yellow"}
execute if score @s portalcooldown matches 400 as @a at @s run playsound block.note_block.hat master @s ~ ~ ~ 0.8 1

execute if score @s portalcooldown matches 200 run tellraw @a {"text":"ゲームが終了しました。","color":"yellow"}
execute if score @s portalcooldown matches 200 as @a at @s run playsound entity.ender_dragon.death master @s ~ ~ ~ 0.6 1
execute if score @s portalcooldown matches 200 as @a at @s run effect give @a resistance infinite 4 true 
execute if score @s portalcooldown matches 200 as @a at @s run effect give @a instant_health infinite 200 true

# 勝敗判定
execute if score @s portalcooldown matches 200 run function te:map/result

execute if score @s portalcooldown matches 100 run function te:map/lobby

# itemをkillする
execute as @e[type=item] at @s run function te:map/item