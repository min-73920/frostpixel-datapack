data remove storage temp: temp
function te:game/class/get_team
execute store result storage temp: temp.uid int 1 run scoreboard players get @s pet_owner_uid
execute at @s if score @s portalcooldown matches 1 run function te:game/class/5/skill_damage2 with storage temp: temp
execute at @s run function te:game/class/5/skill_flame_particle with storage temp: temp

#execute at @s if score @s portalcooldown matches 5 run function te:game/class/5/skill_motion with storage temp: temp
