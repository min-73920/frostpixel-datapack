# Goatのactionbar

# skill (rc)
data modify storage actionbar: actionbar.charge1 set value '{"text":"✖","color":"red","bold":false,"italic":false}'
execute if score @s charge matches 30..47 run data modify storage actionbar: actionbar.charge1 set value '{"text":"✔","color":"green","bold":false,"italic":false}'
data modify storage actionbar: actionbar.charge2 set value '{"text":"✖","color":"red","bold":false,"italic":false}'
execute if score @s charge matches 48..71 run data modify storage actionbar: actionbar.charge2 set value '{"text":"✔","color":"green","bold":false,"italic":false}'
data modify storage actionbar: actionbar.charge3 set value '{"text":"✖","color":"red","bold":false,"italic":false}'
execute if score @s charge matches 72.. run data modify storage actionbar: actionbar.charge3 set value '{"text":"✔","color":"green","bold":false,"italic":false}'



# passive2
execute if score @s passive_ct matches 1.. run scoreboard players operation #temp temporary = @s passive_ct
execute if score @s passive_ct matches 700.. run scoreboard players operation #temp temporary -= #700 temporary
execute if score @s passive_ct matches 100..699 run scoreboard players operation #temp temporary -= #100 temporary
execute if score @s passive_ct matches 1.. run function te:game/get_tick_conversion_second
execute if score @s passive_ct matches 1.. run scoreboard players operation #passive_ct temporary = #temp temporary
# クールタイム中
execute if score @s passive_ct matches 1..800 run data modify storage actionbar: actionbar.passive_ct set value '{"bold":true,"color":"red","italic":false,"score":{"name":"#passive_ct","objective":"temporary"}},{"bold":true,"color":"red","italic":false,"text":"s"}'
# 効果中
execute if score @s passive_ct matches 700.. run data modify storage actionbar: actionbar.passive_ct set value '{"bold":true,"color":"red","italic":false,"text":"20% "},{"bold":true,"color":"red","italic":false,"score":{"name":"#passive_ct","objective":"temporary"}},{"bold":true,"color":"red","italic":false,"text":"s"}'
# クールタイム完了
execute if score @s passive_ct matches ..0 run data modify storage actionbar: actionbar.passive_ct set value '{"text":"✔","color":"green","bold":false,"italic":false}'


# passive2
execute if score @s passive2_ct matches 1.. run scoreboard players operation #temp temporary = @s passive2_ct
execute if score @s passive2_ct matches 700.. run scoreboard players operation #temp temporary -= #700 temporary
execute if score @s passive2_ct matches 100..699 run scoreboard players operation #temp temporary -= #100 temporary

execute if score @s passive2_ct matches 1.. run function te:game/get_tick_conversion_second
execute if score @s passive2_ct matches 1.. run scoreboard players operation #passive2_ct temporary = #temp temporary
# クールタイム中
execute if score @s passive2_ct matches 1..699 run data modify storage actionbar: actionbar.passive2_ct set value '{"bold":true,"color":"red","italic":false,"score":{"name":"#passive2_ct","objective":"temporary"}},{"bold":true,"color":"red","italic":false,"text":"s"}'
# 効果中
execute if score @s passive2_ct matches 700.. run data modify storage actionbar: actionbar.passive2_ct set value '{"bold":true,"color":"red","italic":false,"text":"20% "},{"bold":true,"color":"red","italic":false,"score":{"name":"#passive2_ct","objective":"temporary"}},{"bold":true,"color":"red","italic":false,"text":"s"}'

# クールタイム完了
execute if score @s passive2_ct matches ..0 run data modify storage actionbar: actionbar.passive2_ct set value '{"text":"✔","color":"green","bold":false,"italic":false}'


# eph
data modify storage actionbar: actionbar.eph set value '{"bold":true,"color":"white","italic":false,"text":"EPH Melee: "},{"color":green,"score":{"name":"@s","objective":"melee_eph"}},{"bold":true,"color":"white","italic":false,"text":" Bow: "},{"color":green,"score":{"name":"@s","objective":"bow_eph"}}'



execute if score @s class_temporary_0 matches 1.. run scoreboard players operation #temp temporary = @s class_temporary_0
execute if score @s class_temporary_0 matches 1.. run function te:game/get_tick_conversion_second
execute if score @s class_temporary_0 matches 1.. run scoreboard players operation #30_ temporary = #temp temporary
data modify storage actionbar: actionbar.30 set value '{"bold":true,"color":"gray","italic":false,"text":" ("},{"bold":true,"color":"gray","italic":false,"text":"+0 0s"},{"bold":true,"color":"gray","italic":false,"text":")"}'
execute if score @s class_temporary_0 matches 1.. run data modify storage actionbar: actionbar.30 set value '{"bold":true,"color":"green","italic":false,"text":" ("},{"bold":true,"color":"green","italic":false,"text":"+6 "},{"color":yellow,"score":{"name":"#30_","objective":"temporary"}},{"bold":true,"color":"yellow","italic":false,"text":"s"},{"bold":true,"color":"green","italic":false,"text":")"}'


execute if score @s class_temporary_1 matches 1.. run scoreboard players operation #temp temporary = @s class_temporary_1
execute if score @s class_temporary_1 matches 1.. run function te:game/get_tick_conversion_second
execute if score @s class_temporary_1 matches 1.. run scoreboard players operation #48_ temporary = #temp temporary
data modify storage actionbar: actionbar.48 set value '{"bold":true,"color":"gray","italic":false,"text":" ("},{"bold":true,"color":"gray","italic":false,"text":"+0 0s"},{"bold":true,"color":"gray","italic":false,"text":")"}'
execute if score @s class_temporary_1 matches 1.. run data modify storage actionbar: actionbar.48 set value '{"bold":true,"color":"green","italic":false,"text":" ("},{"bold":true,"color":"green","italic":false,"text":"+6 "},{"color":yellow,"score":{"name":"#48_","objective":"temporary"}},{"bold":true,"color":"yellow","italic":false,"text":"s"},{"bold":true,"color":"green","italic":false,"text":")"}'




# compass (必須)
function te:compass/search_player
# bar2
$function te:game/class/$(id)/bar2 with storage actionbar: actionbar
tag @a remove compass_target
