execute unless entity @e[tag=target,distance=..10] run scoreboard players add #dist temporary 10
execute unless entity @e[tag=target,distance=..10] positioned ^ ^ ^10.0 run function te:game/class/6/leap_distance
execute if entity @e[tag=target,distance=..0] run scoreboard players remove #dist temporary 1
execute if entity @e[tag=target,distance=..1] run scoreboard players remove #dist temporary 1
execute if entity @e[tag=target,distance=..2] run scoreboard players remove #dist temporary 1
execute if entity @e[tag=target,distance=..3] run scoreboard players remove #dist temporary 1
execute if entity @e[tag=target,distance=..4] run scoreboard players remove #dist temporary 1
execute if entity @e[tag=target,distance=..5] run scoreboard players remove #dist temporary 1
execute if entity @e[tag=target,distance=..6] run scoreboard players remove #dist temporary 1
execute if entity @e[tag=target,distance=..7] run scoreboard players remove #dist temporary 1
execute if entity @e[tag=target,distance=..8] run scoreboard players remove #dist temporary 1
execute if entity @e[tag=target,distance=..9] run scoreboard players remove #dist temporary 1
execute if entity @e[tag=target,distance=..10] run scoreboard players add #dist temporary 10

