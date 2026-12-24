

execute if score @s skill_ct matches 1 run item replace entity @s armor.head from entity @s enderchest.1
execute if score @s skill_ct matches 1 run item replace entity @s armor.feet from entity @s enderchest.2
execute if score @s skill_ct matches 1 run item replace entity @s armor.chest from entity @s enderchest.3
execute if score @s skill_ct matches 1 run item replace entity @s armor.legs from entity @s enderchest.4
execute if score @s skill_ct matches 1.. at @s if predicate {condition:"minecraft:random_chance",chance:0.5} run particle dust_plume ~ ~ ~ 0.1 0.1 0.1 0 1 normal

execute unless score @s passive2_ct matches 1.. run function te:game/class/19/passive2
execute unless score @s gathering_ct matches 1.. run function te:game/class/get_team
execute unless score @s gathering_ct matches 1.. at @s run function te:game/class/19/gathering with storage temp: temp