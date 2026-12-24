# scoreboard players add _damage 100 のような形で使う (100倍の値 addで)

execute store result score @s _health run data get entity @s Health 100

execute if score @s save_small_damage matches 1.. run scoreboard players operation @s _damage += @s save_small_damage
execute if score @s save_small_damage matches 1.. run scoreboard players reset @s save_small_damage

# 耐性
execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:resistance":{amplifier:0}}}} run scoreboard players operation @s _damage *= #80 temporary
execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:resistance":{amplifier:0}}}} run scoreboard players operation @s _damage *= #60 temporary
execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:resistance":{amplifier:0}}}} run scoreboard players operation @s _damage *= #40 temporary
execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:resistance":{amplifier:0}}}} run scoreboard players operation @s _damage *= #20 temporary
execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:resistance":{amplifier:0}}}} run scoreboard players operation @s _damage *= #0 temporary

execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:resistance":{}}}} run scoreboard players operation @s _damage /= #100 temporary

# 衝撃吸収
execute store result score #abs temporary run data get entity @s AbsorptionAmount 100
execute if score #abs temporary matches 1.. run tag @s add abs

# 残りダメージ
execute if entity @s[tag=abs] run scoreboard players operation #dmg_remain temporary = @s _damage
execute if entity @s[tag=abs] run scoreboard players operation #dmg_remain temporary -= #abs temporary
execute if entity @s[tag=abs] run execute if score #dmg_remain temporary matches ..-1 run scoreboard players set #dmg_remain temporary 0

# 残り衝撃吸収
execute if entity @s[tag=abs] run scoreboard players operation #abs_remain temporary = #abs temporary
execute if entity @s[tag=abs] run scoreboard players operation #abs_remain temporary -= @s _damage
execute if entity @s[tag=abs] if score #abs_remain temporary matches ..-1 run scoreboard players set #abs_remain temporary 0

# 衝撃吸収反映
execute if entity @s[tag=abs] store result storage temp: temp.abs double 0.01 run scoreboard players get #abs_remain temporary
execute if entity @s[tag=abs] run function te:game/absorption/set with storage temp: temp
tag @s remove abs

# ダメージ反映
scoreboard players operation @s _health -= @s _damage
execute if score @s _damage matches 1.. at @s run playsound entity.player.hurt master @a ~ ~ ~ 1 1
execute if score @s _damage matches 1.. run scoreboard players operation @s ScoreToHealth = @s _health

# HPが1以下の時は保存 次回追加する
execute if score @s _damage matches 1.. if score @s _health matches 1..99 run function te:damage_1over_save

execute if score @s ScoreToHealth matches ..0 run kill @s
scoreboard players set @s _damage 0
