# ヘッダ
tellraw @s [{"text":"■ Werewolf - Skill Result","color":"dark_green","bold":false,"italic":false}]

$execute unless score #temp_wer_food temporary matches 5 run tellraw @s [{"color":"gray","text":"バーストダメージは "},  {"color":"gold","text":"$(burst_damage_hit)"},  {"color":"gray","text":" 人に当たり、一人当たり "},  {"color":"aqua","text":"$(burst_damage)"},  {"color":"gray","text":" ダメージと、満腹度 "},  {"color":"red","text":"$(food)"},  {"color":"gray","text":" を減らしました。\nスキルダメージは合計で "},  {"color":"aqua","text":"$(burst_damage_total)"},  {"color":"gray","text":"、スキル中近接ダメージは合計で "},  {"color":"dark_red","text":"$(damage_dealt)"},  {"color":"gray","text":"、そのため "},  {"color":"green","text":"$(heal)"},  {"color":"gray","text":" HP回復しました。"}]


$execute if score #temp_wer_food temporary matches 5 run tellraw @s [{"color":"gray","text":"バーストダメージは "},  {"color":"gold","text":"$(burst_damage_hit)"},  {"color":"gray","text":" 人に当たり、一人当たり "},  {"color":"aqua","text":"$(burst_damage)"},  {"color":"gray","text":" ダメージと、満腹度 "},  {"color":"red","text":"0$(food)"},  {"color":"gray","text":" を減らしました。\nスキルダメージは合計で "},  {"color":"aqua","text":"$(burst_damage_total)"},  {"color":"gray","text":"、スキル中近接ダメージは合計で "},  {"color":"dark_red","text":"$(damage_dealt)"},  {"color":"gray","text":"、そのため "},  {"color":"green","text":"$(heal)"},  {"color":"gray","text":" HP回復しました。"}]
