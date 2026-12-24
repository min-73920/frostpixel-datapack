# 剣のガードが終了した時
scoreboard players set #temp temporary 0
execute store result score #temp temporary run data get entity @s equipment.head.components.minecraft:enchantments.minecraft:reduce
execute if score #temp temporary matches 0 run return 0
execute if score #temp temporary matches 1.. run item modify entity @s armor.head te:set_reduce0

stopsound @a * minecraft:item.armor.equip_iron
stopsound @a * minecraft:item.armor.equip_diamond
stopsound @a * minecraft:item.armor.equip_gold
stopsound @a * minecraft:item.armor.equip_leather