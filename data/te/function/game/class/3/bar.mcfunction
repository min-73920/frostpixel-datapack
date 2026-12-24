# Squidのactionbar

# passive1
execute if score @s passive_ct matches 1.. run scoreboard players operation #temp temporary = @s passive_ct
execute if score @s passive_ct matches 1.. run function te:game/get_tick_conversion_second
execute if score @s passive_ct matches 1.. run scoreboard players operation #passive_ct temporary = #temp temporary
execute if score @s passive_ct matches ..0 run data modify storage actionbar: actionbar.passive_ct set value '{"text":"✖","color":"red","bold":false,"italic":false}'
execute if score @s passive_ct matches 1.. run data modify storage actionbar: actionbar.passive_ct set value '{"text":"85% ","color":"red","bold":true,"italic":false},{"bold":false,"color":"red","italic":false,"score":{"name":"#passive_ct","objective":"temporary"}},{"text":"s","color":"red","bold":true,"italic":false}'


# passive2
execute if score @s passive2_count matches 0 run data modify storage actionbar: actionbar.passive2_count set value '{"bold":false,"color":"gray","italic":false,"score":{"name":"@s","objective":"passive2_count"}},{"text":"/3","color":"green","bold":false,"italic":false}'
execute if score @s passive2_count matches 1 run data modify storage actionbar: actionbar.passive2_count set value '{"bold":false,"color":"gray","italic":false,"score":{"name":"@s","objective":"passive2_count"}},{"text":"/3","color":"green","bold":false,"italic":false}'
execute if score @s passive2_count matches 2 run data modify storage actionbar: actionbar.passive2_count set value '{"text":"✔","color":"green","bold":false,"italic":false}'




# compass (必須)
function te:compass/search_player
# bar2
$function te:game/class/$(id)/bar2 with storage actionbar: actionbar
tag @a remove compass_target
