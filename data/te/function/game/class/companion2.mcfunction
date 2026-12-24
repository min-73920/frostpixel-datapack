tag @a[tag=owner] remove owner
$execute as @a[scores={uid=$(uid)}] run tag @s add owner
execute at @s if entity @a[tag=owner,distance=25..] run tp @s @a[tag=owner,distance=25..,limit=1]
tag @a[tag=owner] remove owner
