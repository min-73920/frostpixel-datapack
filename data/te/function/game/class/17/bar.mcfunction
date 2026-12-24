# arcのactionbar


# passive2
execute if score @s passive2_count matches 0..3 run data modify storage actionbar: actionbar.passive2_count set value '{"bold":false,"color":"gray","italic":false,"score":{"name":"@s","objective":"passive2_count"}},{"text":"/5","color":"green","bold":false,"italic":false}'
execute if score @s passive2_count matches 4 run data modify storage actionbar: actionbar.passive2_count set value '{"text":"✔","color":"green","bold":false,"italic":false}'




# compass (必須)
function te:compass/search_player
# bar2
$function te:game/class/$(id)/bar2 with storage actionbar: actionbar
tag @a remove compass_target
