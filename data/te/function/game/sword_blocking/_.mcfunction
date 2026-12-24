# 剣をガードしているとき
execute store result score #temp temporary run data get entity @s equipment.head.components.minecraft:enchantments.minecraft:reduce
execute if score #temp temporary matches ..0 run item modify entity @s armor.head te:set_reduce

stopsound @a * minecraft:item.armor.equip_iron
stopsound @a * minecraft:item.armor.equip_diamond
stopsound @a * minecraft:item.armor.equip_gold

stopsound @a * minecraft:item.armor.equip_leather