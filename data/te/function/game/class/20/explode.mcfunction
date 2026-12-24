tag @s add used

tag @e remove victim

$execute at @s as @a[distance=..6,team=!$(team)] run tag @s add victim
$execute at @s as @a[distance=..6,scores={uid=$(uid)}] run tag @s add victim

# kb
execute as @a[tag=victim] run function te:game/class/20/kb

tag @e remove victim
execute at @s run playsound entity.generic.explode master @a ~ ~ ~ 1 0
kill @s
