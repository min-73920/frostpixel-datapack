# scoreboard players add heal 100 のような形で使う (100倍の値 addで)
# scoretohealthがない時としているので、場合によっては1tick遅れる でもそうしないと壊れるので
execute store result score @s _health run data get entity @s Health 100
scoreboard players operation #heal temporary = @s _health
scoreboard players operation #heal temporary += @s heal
scoreboard players operation @s ScoreToHealth = #heal temporary
scoreboard players set @s heal 0