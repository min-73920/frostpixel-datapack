########################################
# attack_damage percent（modifier版）
########################################

# 使い方: attack_damage_percent の値をaddで追加/減らす　だけ (add 30 = 30%)

# percent が変わっていなければ何もしない
execute if score @s attack_damage_percent = @s prev_attack_damage_percent run return 0


# いったん既存 modifier を削除
attribute @s minecraft:attack_damage modifier remove 00000000-0000-0000-0000-000000000010

execute store result storage attribute: attribute.amount double 0.01 run scoreboard players get @s attack_damage_percent


function te:settings/attribute/set with storage attribute: attribute

# 前回値保存
scoreboard players operation @s prev_attack_damage_percent = @s attack_damage_percent
