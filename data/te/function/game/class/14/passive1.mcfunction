tag @e remove new
execute at @s run summon blaze ~ ~ ~ {Tags:[new]}
execute at @s run summon blaze ~ ~ ~ {Tags:[new]}
execute as @e[tag=new] run scoreboard players set @s portalcooldown 600

execute if entity @s[team=green] as @e[tag=new] run team join green
execute if entity @s[team=yellow] as @e[tag=new] run team join yellow
execute if entity @s[team=blue] as @e[tag=new] run team join blue
execute if entity @s[team=red] as @e[tag=new] run team join red

tag @e remove new
