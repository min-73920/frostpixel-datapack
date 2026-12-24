execute if score @s ang_attacked_uid matches -1.. unless score @s ang_attacked_uid = @s last_attacked_uid_save run scoreboard players set @s passive2_count 0
execute if score @s last_attacked_uid_save matches 1.. unless score @s ang_attacked_uid = @s last_attacked_uid_save run scoreboard players operation @s ang_attacked_uid = @s last_attacked_uid_save
execute if score @s passive2_count matches 0 if score @s ang_attacked_uid matches 1.. run scoreboard players reset @s ang_attacked_uid

execute if score @s passive2_count matches 4.. run function te:game/class/13/passive2

execute as @s[scores={carrot_rc=1..}] if items entity @s weapon.mainhand carrot_on_a_stick at @s run function te:game/class/13/halo/give

scoreboard players operation #temp temporary = @s uid
scoreboard players set @s passive_count 0
execute as @a if score @s halo_owner_uid = #temp temporary as @a if score @s uid = #temp temporary run scoreboard players set @s passive_count 1


execute as @a if score @s halo_timer matches ..0 run function te:game/class/13/passive1
