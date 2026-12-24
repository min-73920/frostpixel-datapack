# @s= skull, pos=skull, attacker=owner, victim=victim
# tagつける
tag @a remove attacker
tag @a remove victim
execute if entity @s[tag=hit] run return 0

$execute as @a[scores={uid=$(uid)}] run tag @s add attacker
tag @s add victim

# ダメージ
execute as @a[tag=victim] run scoreboard players add @s _damage 175
# last_attacked_uid
execute as @a[tag=victim] run scoreboard players operation @s last_attacked_uid = @a[tag=attacker] uid

execute as @a[tag=victim] run tellraw @a[tag=attacker] [{"selector":"@s"},{"color":"gray","italic":false,"text":"に"},{"color":"green","italic":false,"text":"1.75"},{"color":"gray","italic":false,"text":"ダメージ与えました。"}]



execute as @a[tag=attacker] run scoreboard players add @s charge 5
execute as @a[tag=attacker] run scoreboard players add @s passive_count 1
execute as @a[tag=attacker] if score @s passive_count matches 6.. as @a[tag=victim] run effect give @s weakness 5 0 true


tag @a remove attacker
tag @a remove victim

tag @s add hit