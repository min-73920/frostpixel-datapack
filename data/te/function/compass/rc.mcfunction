advancement revoke @s only te:compass_rc
# 3tick ct
execute if score @s compass_rc_ct matches 1.. run return 0
execute unless score @s compass_rc_ct matches 1.. run scoreboard players set @s compass_rc_ct 3

# 右クリックでチームを変更
scoreboard players add @s compass_target_team 1
execute if score @s compass_target_team matches 4 run scoreboard players set @s compass_target_team 0
execute if score @s compass_target_team matches 0 unless entity @a[team=red] run function te:compass/skip_next_team
execute if score @s compass_target_team matches 1 unless entity @a[team=blue] run function te:compass/skip_next_team
execute if score @s compass_target_team matches 2 unless entity @a[team=green] run function te:compass/skip_next_team
execute if score @s compass_target_team matches 3 unless entity @a[team=yellow] run function te:compass/skip_next_team
