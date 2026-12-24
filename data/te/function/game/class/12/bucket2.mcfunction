$execute if score @s passive_count matches 4.. as @e[tag=4a,tag=milk_shield,scores={pet_owner_uid=$(uid)}] run scoreboard players set @s portalcooldown 2
$execute if score @s passive_count matches 3.. as @e[tag=3a,tag=milk_shield,scores={pet_owner_uid=$(uid)}] run scoreboard players set @s portalcooldown 2
$execute if score @s passive_count matches 2.. as @e[tag=2a,tag=milk_shield,scores={pet_owner_uid=$(uid)}] run scoreboard players set @s portalcooldown 2
$execute if score @s passive_count matches 1.. as @e[tag=1a,tag=milk_shield,scores={pet_owner_uid=$(uid)}] run scoreboard players set @s portalcooldown 2


$execute at @s positioned ~ ~2.3 ~ as @e[tag=milk_shield,scores={pet_owner_uid=$(uid)},tag=1a] rotated $(r) 0 rotated ~ ~ run tp @s ^ ^ ^0.5 ~ ~
$execute at @s positioned ~ ~2.3 ~ as @e[tag=milk_shield,scores={pet_owner_uid=$(uid)},tag=2a] rotated $(r) 0 rotated ~180 ~ run tp @s ^ ^ ^0.5 ~ ~
$execute at @s positioned ~ ~2.3 ~ as @e[tag=milk_shield,scores={pet_owner_uid=$(uid)},tag=3a] rotated $(r) 0 rotated ~90 ~ run tp @s ^ ^ ^0.5 ~ ~
$execute at @s positioned ~ ~2.3 ~ as @e[tag=milk_shield,scores={pet_owner_uid=$(uid)},tag=4a] rotated $(r) 0 rotated ~270 ~ run tp @s ^ ^ ^0.5 ~ ~

scoreboard players add @s passive3_count 10
execute if score @s passive3_count matches 360.. run scoreboard players set @s passive3_count 0