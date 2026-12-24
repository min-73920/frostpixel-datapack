scoreboard players set #count temporary 0
$execute store result score #count temporary if entity @a[scores={last_fire_attacked_uid=$(uid)}]
scoreboard players operation @s frenzied_flames_timer -= #count temporary
