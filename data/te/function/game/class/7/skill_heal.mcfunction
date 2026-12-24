scoreboard players operation @s wer_damage_dealt *= #10 temporary
scoreboard players operation #temp_wer_heal temporary = @s wer_damage_dealt
scoreboard players operation #temp_wer_heal temporary += #temp_wer_damage temporary
scoreboard players operation #temp_wer_heal temporary /= #25 temporary

scoreboard players operation @s heal += #temp_wer_heal temporary



