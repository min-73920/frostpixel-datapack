# function

execute if entity @s[tag=used] run return 0


tag @e remove sunray_teammate
tag @e remove sunray_enemy
scoreboard players set @s range 300
data modify storage temp: temp.particle set value "dust{color:[1.000,0.431,0.867],scale:1}"
execute at @s positioned ~ ~.5 ~ run function te:game/class/11/sunray_particle
execute at @s run playsound entity.player.levelup master @a ~ ~ ~ 1 2

execute as @a[tag=sunray_teammate] run scoreboard players add @s heal 150
execute as @a[tag=sunray_teammate] run effect give @s speed 8 0 true

tag @e remove sunray_teammate
tag @e remove sunray_enemy


$kill @e[tag=sunray_entity,scores={pet_owner_uid=$(uid)}]
execute at @s run tp @s ~ ~-1000 ~
tag @s add used
execute on passengers if entity @s[tag=sunray_entity] run tag @s add used
kill @s
