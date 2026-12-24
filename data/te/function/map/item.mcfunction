# itemをkillする
execute as @s[type=item,nbt={Item:{components:{"minecraft:rarity":"epic"}}}] unless data entity @s {Glowing:1b} run data merge entity @s {Glowing:1b}
execute as @s[type=item,nbt={Item:{components:{"minecraft:rarity":"epic"}}}] run return 0

tag @e remove this
tag @s add this
execute as @s[type=item] run scoreboard players set @s temporary 0
tag @e remove thrower
execute as @s[type=item] store success score @s temporary on origin if entity @s run tag @s add thrower
execute as @s[type=item] if data entity @s Owner run scoreboard players add @s temporary 1
execute as @s[type=item,scores={temporary=0}] run kill @s
execute as @s[type=item,scores={temporary=1}] unless data entity @s {PickupDelay:0} run data merge entity @s {PickupDelay:0}
execute as @s[type=item,scores={temporary=1}] run data modify entity @s Owner set from entity @a[tag=thrower,limit=1,sort=nearest] UUID


tag @e remove this

tag @e remove thrower
