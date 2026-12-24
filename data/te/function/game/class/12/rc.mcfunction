# RC ただ実行するだけ
# 条件
# エネルギー消費
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy

# tagつける
tag @a remove me
tag @a remove recieve
tag @s add me
$execute at @s as @a[team=$(team),distance=..7,gamemode=survival,tag=!me] unless score @s class_id matches 12 run tag @s add recieve

# 回復
item modify entity @s saddle te:add_soothing_moo_owner
execute as @a[tag=recieve] run item modify entity @s saddle te:add_soothing_moo

# 演出
execute at @s run playsound entity.cow.death master @a ~ ~ ~ 1 1
execute as @a[tag=recieve] at @s run playsound minecraft:entity.mooshroom.convert master @a ~ ~ ~ 1 1

execute at @s run particle dust{color:[1.000,1.000,1.000],scale:3} ~ ~3 ~ 0 2 0 0 10 normal
execute as @e[tag=recieve] at @s run particle dust{color:[1.000,1.000,1.000],scale:3} ~ ~3 ~ 0 2 0 0 10 normal

tag @a remove me
tag @a remove recieve