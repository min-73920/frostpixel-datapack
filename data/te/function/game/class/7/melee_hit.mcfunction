# skill中のmelee hit
scoreboard players reset #temp_wer temporary
scoreboard players operation #temp_wer temporary = @a[tag=victim,limit=1] uid
execute if score @s wer_skill_hit_enemy_uid_1 = #temp_wer temporary run return 0
execute if score @s wer_skill_hit_enemy_uid_2 = #temp_wer temporary run return 0
execute if score @s wer_skill_hit_enemy_uid_3 = #temp_wer temporary run return 0

### slot 1,2 が埋まっていて、slot 3 が空いている場合
execute if score @s wer_skill_hit_enemy_uid_1 matches -100.. if score @s wer_skill_hit_enemy_uid_2 matches -100.. unless score @s wer_skill_hit_enemy_uid_3 matches -100.. run scoreboard players operation @s wer_skill_hit_enemy_uid_3 = @a[tag=victim,limit=1] uid
### slot 1 が埋まっていて、slot 2 が空いている場合
execute if score @s wer_skill_hit_enemy_uid_1 matches -100.. unless score @s wer_skill_hit_enemy_uid_2 matches -100.. run scoreboard players operation @s wer_skill_hit_enemy_uid_2 = @a[tag=victim,limit=1] uid
### slot 1 が空いている場合
execute unless score @s wer_skill_hit_enemy_uid_1 matches -100.. run scoreboard players operation @s wer_skill_hit_enemy_uid_1 = @a[tag=victim,limit=1] uid


