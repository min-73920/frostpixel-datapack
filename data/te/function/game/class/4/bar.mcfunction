# Squidのactionbar

# hunter_pig
# passive2
execute if score @s hunter_pig_ct matches 1.. run scoreboard players operation #temp temporary = @s hunter_pig_ct
execute if score @s hunter_pig_ct matches 1200.. run scoreboard players operation #temp temporary -= #1200 temporary
execute if score @s hunter_pig_ct matches 1.. run function te:game/get_tick_conversion_second
execute if score @s hunter_pig_ct matches 1.. run scoreboard players operation #hunter_pig_ct temporary = #temp temporary
# クールタイム中
execute if score @s hunter_pig_ct matches 1..1200 run data modify storage actionbar: actionbar.hunter_pig_ct set value '{"bold":true,"color":"red","italic":false,"score":{"name":"#hunter_pig_ct","objective":"temporary"}},{"bold":true,"color":"red","italic":false,"text":"s"}'
# 効果中
execute if score @s hunter_pig_ct matches 1200.. run data modify storage actionbar: actionbar.hunter_pig_ct set value '{"bold":true,"color":"red","italic":false,"score":{"name":"#hunter_pig_ct","objective":"temporary"}},{"bold":true,"color":"red","italic":false,"text":"s"}'

# クールタイム完了
execute if score @s hunter_pig_ct matches ..0 run data modify storage actionbar: actionbar.hunter_pig_ct set value '{"text":"✔","color":"green","bold":false,"italic":false}'




# passive1
execute if score @s passive_ct matches 1.. run scoreboard players operation #temp temporary = @s passive_ct
execute if score @s passive_ct matches 200.. run scoreboard players operation #temp temporary -= #200 temporary
execute if score @s passive_ct matches 1.. run function te:game/get_tick_conversion_second
execute if score @s passive_ct matches 1.. run scoreboard players operation #passive_ct temporary = #temp temporary
execute if score @s passive_ct matches 1.. run data modify storage actionbar: actionbar.passive_ct set value '{"bold":false,"color":"red","italic":false,"score":{"name":"#passive_ct","objective":"temporary"}},{"text":"s","color":"red","bold":true,"italic":false}'
execute if score @s passive_ct matches ..0 run data modify storage actionbar: actionbar.passive_ct set value '{"text":"✔","color":"green","bold":false,"italic":false}'


# passive2
execute if score @s passive2_ct matches 1.. run scoreboard players operation #temp temporary = @s passive2_ct
execute if score @s passive2_ct matches 1.. run function te:game/get_tick_conversion_second
execute if score @s passive2_ct matches 1.. run scoreboard players operation #passive2_ct temporary = #temp temporary
# クールタイム中
execute if score @s passive2_ct matches 201.. run data modify storage actionbar: actionbar.passive2_ct set value '{"bold":true,"color":"yellow","italic":false,"score":{"name":"#passive2_ct","objective":"temporary"}}'
# 効果中
execute if score @s passive2_ct matches ..200 if score @s passive2_count matches 1 run data modify storage actionbar: actionbar.passive2_ct set value '{"bold":false,"color":"gray","italic":false,"text":"("},{"bold":true,"color":"dark_aqua","italic":false,"text":"Speed&Reg"},{"bold":false,"color":"gray","italic":false,"text":") "},{"bold":true,"color":"yellow","italic":false,"score":{"name":"#passive2_ct","objective":"temporary"}}'

execute if score @s passive2_ct matches ..200 if score @s passive2_count matches 2 run data modify storage actionbar: actionbar.passive2_ct set value '{"bold":false,"color":"gray","italic":false,"text":"("},{"bold":true,"color":"gray","italic":false,"text":"Resistance"},{"bold":false,"color":"gray","italic":false,"text":") "},{"bold":true,"color":"yellow","italic":false,"score":{"name":"#passive2_ct","objective":"temporary"}}'
execute if score @s passive2_ct matches ..200 if score @s passive2_count matches 3 run data modify storage actionbar: actionbar.passive2_ct set value '{"bold":false,"color":"gray","italic":false,"text":"("},{"bold":true,"color":"red","italic":false,"text":"+75% Strength"},{"bold":false,"color":"gray","italic":false,"text":") "},{"bold":true,"color":"yellow","italic":false,"score":{"name":"#passive2_ct","objective":"temporary"}}'
execute if score @s passive2_ct matches ..200 if score @s passive2_count matches 4 run data modify storage actionbar: actionbar.passive2_ct set value '{"bold":false,"color":"gray","italic":false,"text":"("},{"bold":true,"color":"light_purple","italic":false,"text":"Regeneration"},{"bold":false,"color":"gray","italic":false,"text":") "},{"bold":true,"color":"yellow","italic":false,"score":{"name":"#passive2_ct","objective":"temporary"}}'
execute if score @s passive2_ct matches ..200 if score @s passive2_count matches 5 run data modify storage actionbar: actionbar.passive2_ct set value '{"bold":false,"color":"gray","italic":false,"text":"("},{"bold":true,"color":"aqua","italic":false,"text":"Speed"},{"bold":false,"color":"gray","italic":false,"text":") "},{"bold":true,"color":"yellow","italic":false,"score":{"name":"#passive2_ct","objective":"temporary"}}'
execute if score @s passive2_ct matches ..200 if score @s passive2_count matches 6 run data modify storage actionbar: actionbar.passive2_ct set value '{"bold":false,"color":"gray","italic":false,"text":"("},{"bold":true,"color":"gold","italic":false,"text":"Absorption"},{"bold":false,"color":"gray","italic":false,"text":") "},{"bold":true,"color":"yellow","italic":false,"score":{"name":"#passive2_ct","objective":"temporary"}}'





# クールタイム完了
execute if score @s passive2_ct matches ..0 run data modify storage actionbar: actionbar.passive2_ct set value '{"text":"✔","color":"green","bold":false,"italic":false}'





# compass (必須)
function te:compass/search_player
# bar2
$function te:game/class/$(id)/bar2 with storage actionbar: actionbar
tag @a remove compass_target
