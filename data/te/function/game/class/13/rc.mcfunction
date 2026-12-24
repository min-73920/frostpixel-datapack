
# エネルギー消費
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy
scoreboard players set @s skill_ct 127



tag @e remove me1
tag @e remove halo_target
tag @e remove halo_target2

tag @s add me1
execute store result storage temp: temp int 1 run scoreboard players get @s uid
function te:game/class/13/skill with storage temp: temp

# haloを配る me1, halo_target, そして最もhpの低いangelでない10m以内の味方
scoreboard players set #min_hp temporary 100000
scoreboard players set #min_uid temporary -1
$execute at @s as @a[team=$(team),distance=..11] unless score @s angel_skill_timer matches 1.. unless score @s class_id matches 13 if entity @s[tag=!me1,tag=!halo_target] run function te:game/class/13/hp_check
execute as @a if score @s uid = #min_uid temporary run tag @s add halo_target2

execute as @a[tag=halo_target] run scoreboard players set @s angel_skill_timer 126
execute as @a[tag=halo_target2] run scoreboard players set @s angel_skill_timer 126
execute as @a[tag=me1] run scoreboard players set @s angel_skill_timer 126

execute if entity @a[tag=halo_target] run tellraw @s [{"selector":"@a[tag=halo_target]"},{"color":"gray","text":"に対して、"},{"color":"gold","text":"Divine Intervention "},{"color":"gray","text":"の効果を与えました。"}]
execute if entity @a[tag=halo_target2] run tellraw @s [{"selector":"@a[tag=halo_target2]"},{"color":"gray","text":"に対して、"},{"color":"gold","text":"Divine Intervention "},{"color":"gray","text":"の効果を与えました。"}]
execute if entity @a[tag=me1] run tellraw @s [{"selector":"@a[tag=me1]"},{"color":"gray","text":"に対して、"},{"color":"gold","text":"Divine Intervention "},{"color":"gray","text":"の効果を与えました。"}]


tag @e remove me1
tag @e remove halo_target
tag @e remove halo_target2
