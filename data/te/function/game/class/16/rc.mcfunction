# RC ただ実行するだけ

# エネルギー消費
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy
scoreboard players set @s skill_ct 12
execute at @s run tp @s ~ ~0.1 ~
execute at @s run attribute @s gravity base set 0


scoreboard players reset @s save_hit_uid1
scoreboard players reset @s save_hit_uid2
scoreboard players reset @s save_hit_uid3
scoreboard players reset @s save_hit_uid4
scoreboard players reset @s save_hit_uid5
scoreboard players reset @s save_hit_uid6
scoreboard players reset @s save_hit_uid7
scoreboard players reset @s save_hit_uid8
scoreboard players reset @s save_hit_uid9
scoreboard players reset @s save_hit_uid10


function te:game/class/get_team
execute store result storage temp: temp.uid int 1 run scoreboard players get @s uid
function te:game/class/16/summon with storage temp: temp

scoreboard players set @s eps_start_count 0
effect give @s resistance 2 0 true