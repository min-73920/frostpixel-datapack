execute if entity @s[team=green] run data modify storage temp: temp.team set value green
execute if entity @s[team=yellow] run data modify storage temp: temp.team set value yellow
execute if entity @s[team=blue] run data modify storage temp: temp.team set value blue
execute if entity @s[team=red] run data modify storage temp: temp.team set value red

$function te:game/class/$(id)/rc with storage temp: temp
tag @e remove if_target
