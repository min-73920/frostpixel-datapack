
# tagつける
tag @e remove attacker
tag @e remove victim
$tag @e[tag=gol_skill,scores={pet_owner_uid=$(uid)}] add attacker
$execute at @s as @e[tag=gol_iron,scores={pet_owner_uid=$(uid)}] run tag @s add victim

execute as @e[tag=attacker] at @s facing entity @e[tag=victim,tag=1] eyes rotated ~ 0 run function te:game/class/5/flame_particle
execute as @e[tag=attacker] at @s facing entity @e[tag=victim,tag=2] eyes rotated ~ 0 run function te:game/class/5/flame_particle
execute as @e[tag=attacker] at @s facing entity @e[tag=victim,tag=3] eyes rotated ~ 0 run function te:game/class/5/flame_particle
execute as @e[tag=attacker] at @s facing entity @e[tag=victim,tag=4] eyes rotated ~ 0 run function te:game/class/5/flame_particle
execute as @e[tag=attacker] at @s facing entity @e[tag=victim,tag=5] eyes rotated ~ 0 run function te:game/class/5/flame_particle
execute as @e[tag=attacker] at @s facing entity @e[tag=victim,tag=6] eyes rotated ~ 0 run function te:game/class/5/flame_particle

tag @e remove attacker
tag @e remove victim