$execute positioned ~-0.5 ~-0.5 ~-0.5 as @a[team=!$(team),gamemode=survival,dx=0] run tag @s add victim
$execute positioned ~-0.5 ~-0.5 ~-0.5 as @a[team=!$(team),gamemode=survival,dx=0] run return 0



$execute if entity @s[distance=..24] positioned ^ ^ ^1.0 run function te:game/class/10/tp {team:$(team)}
