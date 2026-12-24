# potion
advancement revoke @s only te:potion

# heal hp12
execute if items entity @s weapon.mainhand *[repair_cost=12] run scoreboard players add @s heal 1200
execute if items entity @s weapon.mainhand *[repair_cost=14] run scoreboard players add @s heal 1400
execute if items entity @s weapon.mainhand *[repair_cost=16] run scoreboard players add @s heal 1600
execute if items entity @s weapon.mainhand *[repair_cost=20] run scoreboard players add @s heal 2000

execute if score @s class_id matches 1 run function te:game/class/1/inner_ink