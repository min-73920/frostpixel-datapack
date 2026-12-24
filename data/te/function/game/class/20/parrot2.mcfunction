$execute unless entity @e[tag=parrot,scores={pet_owner_uid=$(uid)}] run return 0
$execute as @e[tag=parrot,scores={pet_owner_uid=$(uid)}] run scoreboard players set @s portalcooldown 2

$execute at @s positioned ~ ~3 ~ as @e[tag=parrot,scores={pet_owner_uid=$(uid)},tag=1a] unless score @s parrot_target_uid matches 1.. rotated $(r) 0 rotated ~ ~ run tp @s ^ ^ ^1.5 ~ ~
$execute at @s positioned ~ ~3 ~ as @e[tag=parrot,scores={pet_owner_uid=$(uid)},tag=2a] unless score @s parrot_target_uid matches 1.. rotated $(r) 0 rotated ~60 ~ run tp @s ^ ^ ^1.5 ~ ~
$execute at @s positioned ~ ~3 ~ as @e[tag=parrot,scores={pet_owner_uid=$(uid)},tag=3a] unless score @s parrot_target_uid matches 1.. rotated $(r) 0 rotated ~120 ~ run tp @s ^ ^ ^1.5 ~ ~
$execute at @s positioned ~ ~3 ~ as @e[tag=parrot,scores={pet_owner_uid=$(uid)},tag=4a] unless score @s parrot_target_uid matches 1.. rotated $(r) 0 rotated ~180 ~ run tp @s ^ ^ ^1.5 ~ ~
$execute at @s positioned ~ ~3 ~ as @e[tag=parrot,scores={pet_owner_uid=$(uid)},tag=5a] unless score @s parrot_target_uid matches 1.. rotated $(r) 0 rotated ~240 ~ run tp @s ^ ^ ^1.5 ~ ~
$execute at @s positioned ~ ~3 ~ as @e[tag=parrot,scores={pet_owner_uid=$(uid)},tag=6a] unless score @s parrot_target_uid matches 1.. rotated $(r) 0 rotated ~300 ~ run tp @s ^ ^ ^1.5 ~ ~

$execute as @e[tag=parrot,scores={pet_owner_uid=$(uid)}] unless score @s parrot_target_uid matches 1.. run data modify entity @s Rotation set from entity @a[scores={pet_owner_uid=$(uid)},limit=1] Rotation

# target先がいる場合
$execute as @e[tag=parrot,scores={pet_owner_uid=$(uid)}] if score @s parrot_target_uid matches 1.. run function te:game/class/20/parrot_homing



scoreboard players add @s passive3_count 4
execute if score @s passive3_count matches 360.. run scoreboard players set @s passive3_count 0