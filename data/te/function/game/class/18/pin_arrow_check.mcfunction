tag @e remove ren_detect

$execute as @e[tag=ren_pin] if score @s pet_owner_uid matches $(uid) if score @s ren_arrow_hit_uid matches $(enemy_uid) run tag @s add ren_detect
scoreboard players set #count temporary 0
execute store result score #count temporary if entity @e[tag=ren_pin,tag=ren_detect]
tellraw @s [{"selector":"@a[tag=arrow_victim]"},{"color":"gray","italic":false,"text":" には矢が "},{"color":"green","italic":false,"score":{"name":"#count","objective":"temporary"}},{"color":"gray","italic":false,"text":" 個刺さっています。"}]



tag @e remove ren_detect

