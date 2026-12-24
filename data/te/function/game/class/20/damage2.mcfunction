scoreboard players operation @s _damage += @e[tag=this] class_temporary_0


execute store result storage temp: temp.dmg double 0.01 run scoreboard players get @e[tag=this,limit=1] class_temporary_0
tellraw @a[tag=attacker] [{"selector":"@s"},{"color":"gray","italic":false,"text":"に"},{"color":"green","nbt":"temp.dmg","storage":"temp:"},{"color":"gray","italic":false,"text":"ダメージ与えました。"}]
execute as @a[tag=attacker] at @s run playsound entity.iron_golem.attack master @s ~ ~ ~ 1 1.5


execute as @e[tag=this] run scoreboard players operation @s class_temporary_0 /= #2 temporary
# last_attacked_uid
scoreboard players operation @s last_attacked_uid = @a[tag=attacker] uid

