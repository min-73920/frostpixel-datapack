tag @e remove me
tag @e remove new
tag @s add me
summon block_display 0 0 0 {Tags:[new,"killat0",ren_pin]}

execute as @e[tag=new] run scoreboard players set @s portalcooldown 3600
execute as @e[tag=new] run scoreboard players operation @s ren_arrow_hit_uid = @a[tag=arrow_victim,limit=1] uid
execute as @e[tag=new] run scoreboard players operation @s pet_owner_uid = @a[tag=me,limit=1] uid



execute as @a[tag=arrow_victim] store result storage temp: temp.enemy_uid int 1 run scoreboard players get @s uid
execute as @a[tag=me] store result storage temp: temp.uid int 1 run scoreboard players get @s uid
function te:game/class/18/pin_arrow_check with storage temp: temp






tag @e remove me
tag @e remove new