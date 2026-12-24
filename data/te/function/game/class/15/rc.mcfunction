# RC ただ実行するだけ
# エネルギー消費
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy


function te:game/class/15/summon_tornado

execute at @s run playsound entity.firework_rocket.blast master @a ~ ~ ~ 1 0
tag @a remove attacker
tag @a remove victim