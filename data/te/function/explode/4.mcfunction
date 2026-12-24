$scoreboard players set @s tnt_uid $(uid)

$kill @e[tag=tnt_cbm,scores={tnt_uid=$(uid)}]
execute as @a at @s run attribute @s explosion_knockback_resistance base set 0
execute as @a at @s run stopsound @s * entity.generic.explode
