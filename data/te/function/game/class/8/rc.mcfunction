# RC
# エネルギー消費
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy
scoreboard players set @s skill_ct 0

execute at @s run playsound entity.zombie.ambient master @a ~ ~ ~ 1 0
execute at @s run playsound minecraft:entity.wither.shoot master @a ~ ~ ~ 1 0

function te:game/class/8/summon_skull
function te:game/class/8/summon_skull
function te:game/class/8/summon_skull



