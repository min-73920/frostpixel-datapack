tag @e remove mee
$execute as @a if score @s halo_owner_uid matches $(ang_uid) run tag @s add mee

$title @s actionbar [{"text":"HALO ","color":"gold","bold":true,"italic":false},$(passive_count),{"text":" RETRIBUTION","color":"gold"},{"text":" ","color":"aqua"},$(passive2_count),{"text":" GATHERING","color":"gold"},{"text":" ","color":"aqua"},$(gathering_count),{"text":" ","color":"aqua"},$(compass)]
tag @e remove mee
