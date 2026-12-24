execute as @a[scores={cow_milk=1..}] run function te:game/class/12/passive2



# bucket
scoreboard players set #temp temporary 0
execute store result score #temp temporary run data get entity @s equipment.head.components.minecraft:enchantments.minecraft:bucket_barrier

execute if score @s passive_count matches 1.. if score #temp temporary matches ..0 run item modify entity @s armor.head te:set_bucket_barrier
execute if score @s passive_count matches 1.. if score #temp temporary matches ..0 run item modify entity @s armor.head te:set_curse_binding
execute if score @s passive_count matches 1.. if score #temp temporary matches ..0 at @s run stopsound @a * minecraft:item.armor.equip_iron
execute if score @s passive_count matches 1.. if score #temp temporary matches ..0 at @s run stopsound @a * minecraft:item.armor.equip_diamond

execute if score @s passive_count matches 0 if score #temp temporary matches 1.. run item modify entity @s armor.head te:set_bucket_barrier0
execute if score @s passive_count matches 0 if score #temp temporary matches 1.. run item modify entity @s armor.head te:set_curse_binding0
execute if score @s passive_count matches 0 if score #temp temporary matches 1.. at @s run stopsound @a * minecraft:item.armor.equip_iron
execute if score @s passive_count matches 0 if score #temp temporary matches 1.. at @s run stopsound @a * minecraft:item.armor.equip_diamond

execute unless score @s passive_ct matches 201.. if score @s passive_count matches 1.. run scoreboard players set @s passive_count 0

execute if score @s passive_count matches 1.. run function te:game/class/12/bucket