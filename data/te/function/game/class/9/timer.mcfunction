execute if entity @a[scores={last_fire_attacked_uid=1..}] run data remove storage temp: temp
execute if entity @a[scores={last_fire_attacked_uid=1..}] store result storage temp: temp.uid int 1 run scoreboard players get @s uid
execute if entity @a[scores={last_fire_attacked_uid=1..}] run function te:game/class/9/passive2 with storage temp: temp
execute as @s[scores={frenzied_flames_timer=..0}] run function te:game/class/9/passive2_heal

execute if score @s skill_ct matches 1.. run scoreboard players operation #odd temporary = @s skill_ct
execute if score @s skill_ct matches 1.. run scoreboard players operation #odd temporary %= #2 temporary
execute if score @s skill_ct matches 1.. if score #odd temporary matches 1 at @s run function te:game/class/9/summon_fire

