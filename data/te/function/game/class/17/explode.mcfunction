
# ダメージ
execute as @a[tag=victim] run scoreboard players add @s _damage 200
# last_attacked_uid
execute as @a[tag=victim] run scoreboard players operation @s last_attacked_uid = @a[tag=attacker] uid
# 演出
execute as @e[tag=victim] at @s run playsound entity.dragon_fireball.explode master @a ~ ~ ~ 1 0

execute as @e[tag=victim] at @s run particle explosion ~ ~1.2 ~ 0 0 0 0 5
execute as @e[tag=victim] at @s run particle flash{color:[1.000,0.000,0.000,1.00]} ~ ~1.2 ~ 0 0 0 0 0 normal

execute as @a[tag=victim] run tellraw @a[tag=attacker] [{"selector":"@s"},{"color":"gray","italic":false,"text":"に"},{"color":"green","italic":false,"text":"2.0"},{"color":"gray","italic":false,"text":"ダメージ与えました。"}]
