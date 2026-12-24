# itemをchestコピーする 死亡から1tick前のものにしている　そのtickのものは死んだ時の何も持っていないものが保存されているはず？


tag @e remove me
tag @s add me
scoreboard players set #aaa temporary 0

$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] store success score #aaa temporary if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.0 from entity @s container.0
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.1 from entity @s container.1
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.2 from entity @s container.2
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.3 from entity @s container.3
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.4 from entity @s container.4
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.5 from entity @s container.5
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.6 from entity @s container.6
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.7 from entity @s container.7
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.8 from entity @s container.8


$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.9 from entity @s container.9
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.10 from entity @s container.10
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.11 from entity @s container.11
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.12 from entity @s container.12
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.13 from entity @s container.13
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.14 from entity @s container.14
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.15 from entity @s container.15
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.16 from entity @s container.16
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.17 from entity @s container.17
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.18 from entity @s container.18
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.19 from entity @s container.19
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.20 from entity @s container.20
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.21 from entity @s container.21
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.22 from entity @s container.22
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.23 from entity @s container.23
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.24 from entity @s container.24
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.25 from entity @s container.25
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.26 from entity @s container.26

$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory2] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.27 from entity @s container.0
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory2] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.28 from entity @s container.1
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory2] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.29 from entity @s container.2
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory2] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.30 from entity @s container.4
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory2] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.31 from entity @s container.5
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory2] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.32 from entity @s container.6
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory2] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.33 from entity @s container.7
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory2] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.34 from entity @s container.8
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory2] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] container.35 from entity @s container.9

$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory2] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] weapon.offhand from entity @s container.10
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory2] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] armor.feet from entity @s container.11
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory2] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] armor.legs from entity @s container.12
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory2] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] armor.chest from entity @s container.13
$execute as @e[scores={pet_owner_uid=$(uid)},tag=ang_save_inventory2] if score @s portalcooldown matches 0.. if data entity @s Items.[{}] run item replace entity @a[tag=me,limit=1] armor.head from entity @s container.14


$execute as @e[tag=ang_chest,scores={pet_owner_uid=$(uid)}] run data merge entity @s {Items:[]}
$kill @e[tag=ang_chest,scores={pet_owner_uid=$(uid)}]
tag @e remove me

