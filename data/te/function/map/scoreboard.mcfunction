$execute if score #sec temporary matches 10.. run scoreboard players display name _0 scoreboard [{"color":"white","italic":false,"text":"Game End: "},{"color":"green","italic":false,"text":"$(min):$(sec)"}]
$execute if score #sec temporary matches ..9 run scoreboard players display name _0 scoreboard [{"color":"white","italic":false,"text":"Game End: "},{"color":"green","italic":false,"text":"$(min):0$(sec)"}]


$scoreboard players display name _1 scoreboard [{"color":"red","italic":false,"text":"[R]"},{"color":"white","italic":false,"text":" Players: "},{"color":"$(red)","italic":false,"text":"$(r_count) ($(r_dmg) Damage)"}]
$scoreboard players display name _2 scoreboard [{"color":"blue","italic":false,"text":"[B]"},{"color":"white","italic":false,"text":" Players: "},{"color":"$(blue)","italic":false,"text":"$(b_count) ($(b_dmg) Damage)"}]
$scoreboard players display name _3 scoreboard [{"color":"green","italic":false,"text":"[G]"},{"color":"white","italic":false,"text":" Players: "},{"color":"$(green)","italic":false,"text":"$(g_count) ($(g_dmg) Damage)"}]
$scoreboard players display name _4 scoreboard [{"color":"yellow","italic":false,"text":"[Y]"},{"color":"white","italic":false,"text":" Players: "},{"color":"$(yellow)","italic":false,"text":"$(y_count) ($(y_dmg) Damage)"}]