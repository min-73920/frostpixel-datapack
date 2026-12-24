$execute unless score #bond_heal_count temporary matches ..99 run tellraw @s [{"color":"gray","italic":false,"text":"自身を "},{"color":"green","text":"$(result) HP"},{"color":"gray","italic":false,"text":"回復しました。"}]

$execute if score #bond_heal_count temporary matches ..99 run tellraw @s [{"color":"gray","italic":false,"text":"自身を "},{"color":"green","text":"0$(result) HP"},{"color":"gray","italic":false,"text":"回復しました。"}]
