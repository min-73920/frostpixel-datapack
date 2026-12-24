scoreboard players reset @s CCdeath
execute if score @s class_id matches 11 if score @s passive2_count matches 1 run scoreboard players set @s phx_restime 60
execute if score @s class_id matches 11 if score @s passive2_count matches 1 run return 0

execute if score @s angel_skill_timer matches 1.. run scoreboard players set @s divine_intervention_time 68
execute if score @s angel_skill_timer matches 1.. run return 0
data remove storage temp: temp
execute store result storage temp: temp.myuid int 1 run scoreboard players get @s uid
execute store result storage temp: temp.uid int 1 run scoreboard players get @s last_attacked_uid_save
execute if score @s last_attacked_uid_save matches 1.. run function te:game/death2 with storage temp: temp
execute unless score @s last_attacked_uid_save matches 1.. run tellraw @a [{"selector":"@s"},{"color":"gray","italic":false,"text":" は死んだ。"}]
scoreboard players reset @s last_attacked_uid_save
execute if entity @e[tag=game_timer,scores={portalcooldown=200..18200}] run gamemode spectator
execute if entity @e[tag=game_timer,scores={portalcooldown=200..18200}] run scoreboard players set @s finalkills 0
execute if entity @e[tag=game_timer,scores={portalcooldown=200..18200}] run team leave @s

tag @e remove death_player
tag @s add death_player
# halo ownerが死んだときhaloを貰ったプレイヤーのhaloは砕ける
execute as @a if score @s halo_owner_uid = @a[tag=death_player,limit=1] uid at @s run playsound minecraft:block.glass.break master @s ~ ~ ~ 1 0
execute as @a if score @s halo_owner_uid = @a[tag=death_player,limit=1] uid at @s run tellraw @s [{"bold":false,"color":"gold","text":"Halo"},{"bold":false,"color":"gray","italic":false,"text":"が砕けました。"}]
execute as @a if score @s halo_owner_uid = @a[tag=death_player,limit=1] uid run scoreboard players reset @s halo_timer
execute as @a if score @s halo_owner_uid = @a[tag=death_player,limit=1] uid run scoreboard players reset @s halo_owner_uid
tag @e remove death_player
tag @e remove renegade_skill_kill

scoreboard players reset @s halo_owner_uid
scoreboard players reset @s halo_timer


