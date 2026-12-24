
# tagつける
tag @e remove this
tag @a remove attacker
tag @a remove victim
tag @s add this
$tag @a[scores={uid=$(uid)}] add attacker
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~ ~-1 ~ if entity @e[tag=this,distance=..4.5] run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~ ~0 ~ if entity @e[tag=this,distance=..4.5] run tag @s add victim
$execute as @a[team=!$(team),gamemode=survival] at @s positioned ~ ~1 ~ if entity @e[tag=this,distance=..4.5] run tag @s add victim

# ダメージ
execute as @a[tag=victim] run scoreboard players add @s _damage 600
# last_attacked_uid
execute as @a[tag=victim] run scoreboard players operation @s last_attacked_uid = @a[tag=attacker] uid

# 引き寄せ

execute as @e[tag=victim] run function te:game/class/5/attract


# 演出


execute at @s run playsound minecraft:entity.generic.explode master @a ~ ~ ~ 1 1
tag @a remove attacker
tag @a remove victim
tag @e remove this
kill @e[tag=gol_skill]