# blaのactionbar

# passive1


# passive2
execute if score @s passive2_count matches 0..7 run data modify storage actionbar: actionbar.passive2_count set value '{"bold":false,"color":"gray","italic":false,"score":{"name":"@s","objective":"passive2_count"}},{"text":"/8","color":"green","bold":false,"italic":false}'
execute if score @s passive2_count matches 8.. run data modify storage actionbar: actionbar.passive2_count set value '{"text":"✔","color":"green","bold":false,"italic":false}'

# gathering
execute if score @s gathering_ct matches 1.. run scoreboard players operation #temp temporary = @s gathering_ct
execute if score @s gathering_ct matches 1.. run function te:game/get_tick_conversion_second
execute if score @s gathering_ct matches 1.. run scoreboard players operation #gathering_ct temporary = #temp temporary
# クールタイム中
execute if score @s gathering_ct matches 1.. run data modify storage actionbar: actionbar.gathering_ct set value '{"bold":true,"color":"red","italic":false,"score":{"name":"#gathering_ct","objective":"temporary"}},{"bold":true,"color":"red","italic":false,"text":"s"}'
# クールタイム完了
execute if score @s gathering_ct matches ..0 run data modify storage actionbar: actionbar.gathering_ct set value '{"text":"✔","color":"green","bold":false,"italic":false}'




# compass (必須)
function te:compass/search_player
# bar2
$function te:game/class/$(id)/bar2 with storage actionbar: actionbar
tag @a remove compass_target
