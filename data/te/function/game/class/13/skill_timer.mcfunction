execute if score @s angel_skill_timer matches 126 run effect give @s absorption 6 0 true
execute if score @s angel_skill_timer matches 126 at @s run playsound minecraft:entity.elder_guardian.hurt master @a ~ ~ ~ 1 1.5

tag @e remove new
execute if score @s angel_skill_timer matches 1..126 at @s run summon block_display ~ ~ ~ {Tags:[new,"killat0"]}
execute as @e[tag=new] run scoreboard players set @s temporary 90
data modify storage temp: temp.yaw set value 0
execute if score @s angel_skill_timer matches 1..126 as @e[tag=new] at @s run function te:game/class/13/skill_particle with storage temp: temp
kill @e[tag=new]
tag @e remove new


execute if score @s angel_skill_timer matches 126 run scoreboard players add @s attack_damage_percent 20
execute if score @s angel_skill_timer matches 1 run scoreboard players remove @s attack_damage_percent 20
