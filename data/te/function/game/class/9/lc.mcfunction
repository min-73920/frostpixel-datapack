# RC ただ実行するだけ
# 条件
# エネルギー消費
execute if entity @s[tag=!dragon_skill2] run return 0
tag @s remove dragon_skill2
#execute if score @s charge >= @s max_rc_energy2 run scoreboard players operation @s charge -= @s max_rc_energy2

scoreboard players add @s passive_count 1
execute if score @s passive_count matches 2.. run scoreboard players set @s passive_count 0
execute if score @s passive_count matches 1 at @s run playsound block.note_block.pling master @s ~ ~ ~ 1 1.2
execute if score @s passive_count matches 0 at @s run playsound block.note_block.pling master @s ~ ~ ~ 1 0.75


execute if score @s passive_count matches 1 run tellraw @s [{"color":"gray","italic":false,"text":"Hellfireを "},{"bold":true,"color":"green","italic":false,"text":"ON "},{"bold":false,"color":"gray","italic":false,"text":"にしました。"}]
execute if score @s passive_count matches 0 run tellraw @s [{"color":"gray","italic":false,"text":"Hellfireを "},{"bold":true,"color":"dark_red","italic":false,"text":"OFF "},{"bold":false,"color":"gray","italic":false,"text":"にしました。"}]
