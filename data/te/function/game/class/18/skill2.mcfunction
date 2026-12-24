$execute as @e[tag=ren_pin] if score @s pet_owner_uid matches $(uid) if score @s ren_arrow_hit_uid matches $(enemy_uid) run tag @s add used
scoreboard players set #count temporary 0
execute store result score #count temporary if entity @e[tag=ren_pin,tag=used]
execute if score #count temporary matches 0 run return 0
execute if score #count temporary matches 7.. run scoreboard players set #count temporary 6
scoreboard players set #damage temporary 200
scoreboard players operation #damage temporary *= #count temporary
scoreboard players operation @s _damage += #damage temporary
scoreboard players operation @s last_attacked_uid = @a[tag=attacker] uid

execute store result storage temp: temp.dmg double 0.01 run scoreboard players get #damage temporary

tellraw @a[tag=attacker] [{"selector":"@s"},{"color":"gray","italic":false,"text":"に "},{"nbt":"temp.dmg","storage":"temp:","color":red},{"color":"gray","italic":false,"text":" ダメージ与えました。"}]

execute at @s run particle block{block_state:"minecraft:redstone_block"} ~ ~ ~ 0.3 0.3 0.3 1 40 normal
execute at @s run particle block{block_state:"minecraft:redstone_block"} ~ ~1 ~ 0.3 0.3 0.3 1 40 normal

tag @s add ren_skill_dmg












kill @e[tag=used,tag=ren_pin]
