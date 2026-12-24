scoreboard players set #temppp temporary 0
$execute store success score #temppp temporary anchored eyes positioned ^ ^ ^1.5 as @e[type=arrow,distance=..0.35] store result score @s class_temporary_1 on origin if entity @s[team=!$(team)]
execute if score #temppp temporary matches 1 run function te:game/class/19/gathering_2
$execute store success score #temppp temporary positioned ~ ~-1 ~ anchored eyes positioned ^ ^ ^1.5 as @e[type=arrow,distance=..0.35] store result score @s class_temporary_1 on origin if entity @s[team=!$(team)]
execute if score #temppp temporary matches 1 run function te:game/class/19/gathering_2
