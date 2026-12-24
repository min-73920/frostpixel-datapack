# angのactionbar

# passive1
execute if score @s passive_count matches 0 run data modify storage actionbar: actionbar.passive_count set value '{"text":"✔","color":"green","bold":false,"italic":false}'
execute if score @s passive_count matches 1 run data modify storage actionbar: actionbar.passive_count set value '{"selector":"@a[tag=mee]"},{"text":" (","color":"white"},{"color":"green","entity":"@a[tag=mee]","nbt":"Health"},{"text":"❤","color":"red"},{"text":")","color":"white"}'
execute store result storage actionbar: actionbar.ang_uid int 1 run scoreboard players get @s uid
tag @e remove me1
tag @s add me1
tag @e remove ang_attacked
execute as @a if score @s uid = @a[tag=me1,limit=1] ang_attacked_uid run tag @s add ang_attacked



# passive2
execute if score @s passive2_ct matches 1.. run scoreboard players operation #temp temporary = @s passive2_ct
execute if score @s passive2_ct matches 1.. run function te:game/get_tick_conversion_second
execute if score @s passive2_ct matches 1.. run scoreboard players operation #passive2_ct temporary = #temp temporary
# クールタイム中
execute if score @s passive2_ct matches 1.. run data modify storage actionbar: actionbar.passive2_count set value '{"bold":true,"color":"red","italic":false,"score":{"name":"#passive2_ct","objective":"temporary"}},{"bold":true,"color":"red","italic":false,"text":"s"}'

# クールタイム完了

execute if score @s passive2_ct matches ..0 if score @s passive2_count matches ..2 run data modify storage actionbar: actionbar.passive2_count set value '{"bold":false,"color":"gray","italic":false,"score":{"name":"@s","objective":"passive2_count"}},{"text":"/4","color":"green","bold":false,"italic":false},{"text":" (","color":"white"},{"selector":"@a[tag=ang_attacked,limit=1]"},{"text":")","color":"white"}'
execute if score @s passive2_ct matches ..0 if score @s passive2_count matches 3.. run data modify storage actionbar: actionbar.passive2_count set value '{"text":"✔","color":"green","bold":false,"italic":false},{"text":" (","color":"white"},{"selector":"@a[tag=ang_attacked,limit=1]"},{"text":")","color":"white"}'

# gathering
execute if score @s passive3_count matches 0 run data modify storage actionbar: actionbar.gathering_count set value '{"bold":false,"color":"gray","italic":false,"score":{"name":"@s","objective":"passive2_count"}},{"text":"/2","color":"green","bold":false,"italic":false}'
execute if score @s passive3_count matches 1 run data modify storage actionbar: actionbar.gathering_count set value '{"text":"✔","color":"green","bold":false,"italic":false}'




# compass (必須)
function te:compass/search_player
# bar2
$function te:game/class/$(id)/bar2 with storage actionbar: actionbar
tag @a remove compass_target
tag @e remove me1
tag @e remove ang_attacked
