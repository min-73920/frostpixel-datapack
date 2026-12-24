# cowのactionbar
execute if score @s skill_ct matches 1.. run scoreboard players operation #temp temporary = @s skill_ct
execute if score @s skill_ct matches 1.. run function te:game/get_tick_conversion_second
execute if score @s skill_ct matches 1.. run scoreboard players operation #skill_ct temporary = #temp temporary
# クールタイム中
execute if score @s skill_ct matches 1.. run data modify storage actionbar: actionbar.skill_ct set value '{"bold":true,"color":"red","italic":false,"score":{"name":"#skill_ct","objective":"temporary"}},{"bold":true,"color":"red","italic":false,"text":"s"}'
# クールタイム完了
execute if score @s skill_ct matches ..0 run data modify storage actionbar: actionbar.skill_ct set value '{"text":"✔","color":"green","bold":false,"italic":false}'
# クールタイム完了ではあるが、チャージが足りない
execute if score @s skill_ct matches ..0 if score @s charge < @s max_rc_energy run data modify storage actionbar: actionbar.skill_ct set value '{"text":"✖","color":"red","bold":true,"italic":false}'



# passive1
execute if score @s passive_ct matches 1.. run scoreboard players operation #temp temporary = @s passive_ct
execute if score @s passive_ct matches 1.. run function te:game/get_tick_conversion_second
execute if score @s passive_ct matches 1.. run scoreboard players operation #passive_ct temporary = #temp temporary
# クールタイム中
execute if score @s passive_ct matches 1.. run data modify storage actionbar: actionbar.passive_ct set value '{"bold":true,"color":"red","italic":false,"score":{"name":"#passive_ct","objective":"temporary"}},{"bold":true,"color":"red","italic":false,"text":"s"}'
# クールタイム完了
execute if score @s passive_ct matches ..0 run data modify storage actionbar: actionbar.passive_ct set value '{"text":"✔","color":"green","bold":false,"italic":false}'

# passive2
execute if score @s passive2_ct matches 1.. run scoreboard players operation #temp temporary = @s passive2_ct
execute if score @s passive2_ct matches 1.. run function te:game/get_tick_conversion_second
execute if score @s passive2_ct matches 1.. run scoreboard players operation #passive2_ct temporary = #temp temporary
# クールタイム中
execute if score @s passive2_ct matches 1.. run data modify storage actionbar: actionbar.passive2_ct set value '{"bold":true,"color":"red","italic":false,"score":{"name":"#passive2_ct","objective":"temporary"}},{"bold":true,"color":"red","italic":false,"text":"s"}'
# クールタイム完了
execute if score @s passive2_ct matches ..0 run data modify storage actionbar: actionbar.passive2_ct set value '{"text":"✔","color":"green","bold":false,"italic":false}'




# compass (必須)
function te:compass/search_player
# bar2
$function te:game/class/$(id)/bar2 with storage actionbar: actionbar
tag @a remove compass_target
