execute if entity @s[tag=used] run return 0
scoreboard players set #temp temporary 0
execute store success score #temp temporary on vehicle if entity @s[tag=sunray]
execute on vehicle if entity @s[tag=sunray,tag=used] run return 0
execute on passengers if entity @s[tag=sunray,tag=used] run return 0

execute if score #temp temporary matches 1 run return 0

execute at @s run tp @s ~ ~-1 ~
# crimson ray


tag @s add crimson_ray



tag @e remove sunray_teammate
tag @e remove sunray_enemy
scoreboard players set @s range 500
data modify storage temp: temp.particle set value "instant_effect{color:[1.000,0.349,0.349]}"
execute at @s if entity @s[type=block_display] positioned ~ ~.5 ~ run function te:game/class/11/sunray_particle
execute at @s if entity @s[tag=sunray] positioned ~ ~1 ~ run function te:game/class/11/sunray_particle

execute at @s run playsound minecraft:entity.puffer_fish.death master @a ~ ~ ~ 1 2
execute at @s run playsound minecraft:entity.arrow.hit_player master @a ~ ~ ~ 1 2

execute as @a[tag=sunray_enemy] run scoreboard players add @s _damage 150
scoreboard players set #crimson_ray_count temporary 0
execute store result score #crimson_ray_count temporary if entity @a[tag=sunray_enemy]
scoreboard players operation #crimson_ray_dmg temporary = #crimson_ray_count temporary
scoreboard players operation #crimson_ray_dmg temporary *= #15 temporary
scoreboard players operation #crimson_ray_dmg temporary *= #10 temporary
scoreboard players operation #crimson_ray_dmg temporary *= #2 temporary
execute as @a[tag=sunray_teammate] run scoreboard players operation @s heal += #crimson_ray_dmg temporary


tag @e remove sunray_teammate
tag @e remove sunray_enemy

tag @s add used
execute on passengers if entity @s[tag=sunray_entity,tag=used] run tag @s add used
execute on passengers if entity @s[tag=sunray_entity,tag=used] run kill @s
$kill @e[tag=sunray_entity,scores={pet_owner_uid=$(uid)}]
execute at @s run tp @s ~ ~-1000 ~
kill @s







