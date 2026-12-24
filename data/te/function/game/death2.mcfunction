$scoreboard players add @a[scores={uid=$(uid)},limit=1] finalkills 1
tag @e remove fk
tag @e remove death_player
tag @s add death_player

$tag @a[scores={uid=$(uid)},limit=1] add fk
# uid=$(uid)のプレイヤーはplayer killをしてる
$execute as @a[scores={uid=$(uid)},limit=1] if score @s class_id matches 3 run function te:game/class/3/passive1

$execute as @a[scores={uid=$(uid)},limit=1] if score @s class_id matches 5 run function te:game/class/5/passive1

$execute as @a[scores={uid=$(uid)},limit=1] if score @s class_id matches 8 run function te:game/class/8/passive2

$execute as @a[scores={uid=$(uid)},limit=1] if score @s class_id matches 10 run function te:game/class/10/passive1
$execute as @a[scores={uid=$(uid)},limit=1] if score @s class_id matches 14 run function te:game/class/14/passive1

$execute as @a[scores={uid=$(uid)},limit=1] if score @s class_id matches 13 run scoreboard players add @s passive3_count 1
$execute as @a[scores={uid=$(uid)},limit=1] if score @s class_id matches 18 run scoreboard players add @s heal 500
$execute as @a[scores={uid=$(uid)},limit=1] if score @s class_id matches 20 run function te:game/class/20/give_item

# @sの死んだプレイヤーをassistしているプレイヤー
tag @e remove assisted
$execute as @a[scores={save_assisted_uid1=$(myuid)},tag=!fk,tag=!death_player] run tag @s add assisted
$execute as @a[scores={save_assisted_uid2=$(myuid)},tag=!fk,tag=!death_player] run tag @s add assisted
$execute as @a[scores={save_assisted_uid3=$(myuid)},tag=!fk,tag=!death_player] run tag @s add assisted
$execute as @a[scores={save_assisted_uid4=$(myuid)},tag=!fk,tag=!death_player] run tag @s add assisted
$execute as @a[scores={save_assisted_uid5=$(myuid)},tag=!fk,tag=!death_player] run tag @s add assisted
$execute as @a[scores={save_assisted_uid6=$(myuid)},tag=!fk,tag=!death_player] run tag @s add assisted
$execute as @a[scores={save_assisted_uid7=$(myuid)},tag=!fk,tag=!death_player] run tag @s add assisted
$execute as @a[scores={save_assisted_uid8=$(myuid)},tag=!fk,tag=!death_player] run tag @s add assisted
$execute as @a[scores={save_assisted_uid9=$(myuid)},tag=!fk,tag=!death_player] run tag @s add assisted
$execute as @a[scores={save_assisted_uid10=$(myuid)},tag=!fk,tag=!death_player] run tag @s add assisted

$execute unless entity @a[tag=assisted] run tellraw @a [{"selector":"@s"},{"color":"gray","italic":false,"text":"は"},{"selector":"@a[scores={uid=$(uid)}]"},{"color":"gray","italic":false,"text":"によって殺された。"}]
$execute if entity @a[tag=assisted] run tellraw @a [{"selector":"@s"},{"color":"gray","italic":false,"text":"は"},{"selector":"@a[scores={uid=$(uid)}]"},{"color":"gray","italic":false,"text":"によって殺された。"},{"color":"aqua","italic":false,"text":"Assist: "},{"selector":"@a[tag=assisted]"}]


$scoreboard players add @a[scores={uid=$(uid)},limit=1] finalkills 1


execute if entity @s[tag=renegade_skill_kill] run scoreboard players set @s charge 100


#execute as @a[tag=assisted] if score @s class_id matches 13 run scoreboard players add @s passive3_count 1
execute as @a[tag=assisted] if score @s class_id matches 13 if score @s passive3_count matches 2.. run function te:game/class/13/gathering
execute as @a[tag=fk] if score @s class_id matches 13 if score @s passive3_count matches 2.. run function te:game/class/13/gathering
execute as @a[tag=fk] if score @s halo_owner_uid matches 1.. run function te:game/class/13/gathering_fka
execute as @a[tag=assisted] if score @s halo_owner_uid matches 1.. run function te:game/class/13/gathering_fka



execute as @a[tag=assisted] if score @s divine_intervention_time matches 1..66 run scoreboard players set @s divine_intervention_count 1
execute as @a[tag=fk] if score @s divine_intervention_time matches 1..66 run scoreboard players set @s divine_intervention_count 1
execute as @a[tag=fk] if score @s class_id matches 18 run scoreboard players set @s passive_ct 0
execute as @a[tag=assisted] if score @s class_id matches 18 run scoreboard players set @s passive_ct 0


execute as @a[tag=assisted] if score @s class_id matches 17 run function te:game/class/17/passive1
execute as @a[tag=fk] if score @s class_id matches 17 run function te:game/class/17/passive1




tag @e remove fk
tag @e remove assisted
tag @e remove death_player
