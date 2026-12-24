scoreboard players set #compass temporary 0
tag @s add me
$execute at @s facing entity @p[team=$(team),gamemode=survival,tag=!me] feet run function te:compass/search_player3 {team:$(team)}

$execute at @s run tag @p[team=$(team),gamemode=survival,tag=!me] add compass_target

# compassの針をtracking playerに向かせる
$execute at @s store result storage compass: compass.x int 1 run data get entity @p[team=$(team),gamemode=survival,tag=!me] Pos[0]
$execute at @s store result storage compass: compass.y int 1 run data get entity @p[team=$(team),gamemode=survival,tag=!me] Pos[1]
$execute at @s store result storage compass: compass.z int 1 run data get entity @p[team=$(team),gamemode=survival,tag=!me] Pos[2]
scoreboard players set #compass_needle temporary 0
data modify storage compass: compass.loop set value 0

execute if score #_timer temporary matches 1 run function te:compass/needle with storage compass: compass
scoreboard players set #temp_hp temporary 0
$execute at @s store result score #temp_hp temporary as @p[team=$(team),gamemode=survival,tag=!me] run data get entity @s Health

$execute at @s as @p[team=$(team),gamemode=survival,tag=!me] run function te:game/class/get_class_name

# 保存
$execute at @s run data modify storage actionbar: actionbar.compass set value '{"bold":false,"color":"gray","italic":false,"text":"| "},{"bold":true,"color":"white","italic":false,"text":"Tracking: "},{"bold":true,"color":"$(team)","italic":false,"text":"$(team)"},{"bold":true,"color":"white","italic":false,"text":" - "},{"bold":true,"color":"$(team)","italic":false,"selector":"@p[tag=compass_target]"},{"bold":true,"color":"white","italic":false,"text":" "},{"bold":true,"color":"$(team)","italic":false,"score":{"name":"#compass","objective":"temporary"}},{"bold":true,"color":"$(team)","italic":false,"text":"m"},{"bold":false,"color":"gray","italic":false,"text":" ["},{"bold":true,"color":"green","italic":false,"score":{"name":"#temp_hp","objective":"temporary"}},{"bold":false,"color":"red","italic":false,"text":"❤"},{"bold":false,"color":"gray","italic":false,"text":"]"},{bold:false,"color":"gold","italic":false,"text":" "},{bold:false,"bold":true,"nbt":"temp.class","storage":"temp:"}'

tag @s remove me
