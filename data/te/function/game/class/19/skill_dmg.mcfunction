#execute as @a[tag=attacker] if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{speed:{amplifier:0}}}} run effect clear @s speed
execute as @a[tag=attacker] run effect clear @s resistance
execute as @a[tag=attacker] run effect clear @s invisibility

execute store result score #hp temporary run data get entity @s Health 100
execute store result score #max_hp temporary run attribute @s max_health get 100

scoreboard players operation #lost temporary = #max_hp temporary
scoreboard players operation #lost temporary -= #hp temporary
scoreboard players operation #lost temporary /= #10 temporary
execute if score #lost temporary matches ..100 run scoreboard players set #lost temporary 100

scoreboard players operation @s _damage += #lost temporary
execute as @a[tag=victim] run scoreboard players operation @s last_attacked_uid = @a[tag=attacker] uid

execute as @a[tag=attacker] store result score #skill temporary run scoreboard players get @s skill_ct
scoreboard players operation #skill temporary /= #20 temporary
scoreboard players operation #skill temporary *= #4 temporary
execute as @a[tag=attacker] run scoreboard players operation @s charge += #skill temporary

execute as @a[tag=attacker] run scoreboard players set @s skill_ct 2
execute as @a[tag=attacker] at @s run playsound minecraft:entity.player.burp master @a ~ ~ ~ 1 2
execute store result storage temp: temp.dmg double 0.01 run scoreboard players get #lost temporary

execute as @a[tag=victim] run tellraw @a[tag=attacker] [{"selector":"@s"},{"color":"gray","italic":false,"text":"に"},{"color":"green","nbt":"temp.dmg","storage":"temp:"},{"color":"gray","italic":false,"text":"ダメージ与えました。"}]
