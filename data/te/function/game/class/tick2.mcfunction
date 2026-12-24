$execute as @s[scores={class_id=$(id)}] run function te:game/class/$(id)/timer
$execute as @s[scores={class_id=$(id)}] run function te:game/class/$(id)/bar {id:$(id)}
