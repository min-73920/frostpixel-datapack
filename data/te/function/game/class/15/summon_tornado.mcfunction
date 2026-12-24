tag @e remove new
execute at @s run summon block_display ~ ~ ~ {Tags:[sha_tornado,killat0,new]}
execute as @e[tag=new] run scoreboard players set @s portalcooldown 102

scoreboard players operation @e[tag=new] pet_owner_uid = @s uid
execute if entity @s[team=green] run tag @n[tag=new] add team-green 
execute if entity @s[team=yellow] run tag @n[tag=new] add team-yellow 
execute if entity @s[team=blue] run tag @n[tag=new] add team-blue 
execute if entity @s[team=red] run tag @n[tag=new] add team-red 


tag @e remove new

