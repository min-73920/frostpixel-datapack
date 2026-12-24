$scoreboard players set @s tnt_uid $(uid)

$execute as @e[tag=tnt_arm,scores={tnt_uid=$(uid)}] at @s run function te:explode/1_2


