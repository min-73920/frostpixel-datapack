# Squidのactionbar

# passive1
execute if score @s passive_count matches 0..4 run data modify storage actionbar: actionbar.passive_count set value '{"bold":false,"color":"gray","italic":false,"score":{"name":"@s","objective":"passive_count"}},{"text":"/6","color":"green","bold":false,"italic":false}'
execute if score @s passive_count matches 5 run data modify storage actionbar: actionbar.passive_count set value '{"text":"✔","color":"green","bold":false,"italic":false}'


# passive2
execute if score @s passive2_count matches 0..4 run data modify storage actionbar: actionbar.passive2_count set value '{"bold":false,"color":"gray","italic":false,"score":{"name":"@s","objective":"passive2_count"}},{"text":"/6","color":"green","bold":false,"italic":false}'
execute if score @s passive2_count matches 5 run data modify storage actionbar: actionbar.passive2_count set value '{"text":"✔","color":"green","bold":false,"italic":false}'
execute if score @s passive2_ct matches 1.. run data modify storage actionbar: actionbar.passive2_ct set value '{"bold":false,"color":"red","italic":false,"score":{"name":"#passive2_ct","objective":"temporary"}},{"text":"s","color":"red","bold":true,"italic":false}'



# compass (必須)
function te:compass/search_player
# bar2
$function te:game/class/$(id)/bar2 with storage actionbar: actionbar
tag @a remove compass_target
