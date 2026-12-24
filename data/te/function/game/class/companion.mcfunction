data remove storage temp: temp
execute store result storage temp: temp.uid int 1 run scoreboard players get @s pet_owner_uid
function te:game/class/companion2 with storage temp: temp
