$execute if entity @a[scores={halo_owner_uid=$(uid)}] run return 0
$execute as @a[tag=!me,team=$(team),distance=..1] unless score @s class_id matches 13 unless score @s halo_owner_uid matches 1.. run tellraw @a[tag=me] [{"color":"gray","selector":"@s"},{"color":"gray","text":"に"},{"color":"gold","text":"Halo"},{"color":"gray","text":" を渡しました。"}]
$execute as @a[tag=!me,team=$(team),distance=..1] unless score @s class_id matches 13 unless score @s halo_owner_uid matches 1.. run scoreboard players set @s halo_timer 600


$execute as @a[tag=!me,team=$(team),distance=..1] unless score @s class_id matches 13 unless score @s halo_owner_uid matches 1.. run scoreboard players operation @s halo_owner_uid = @a[tag=me,limit=1] uid
$execute as @a[tag=!me,team=$(team),distance=..1] unless score @s class_id matches 13 unless score @s halo_owner_uid matches 1.. as @a[tag=me] run tag @s add gave_halo













