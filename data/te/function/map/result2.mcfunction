$title @a subtitle [{"text":"$(win)チーム","color":"$(win)",bold:false},{"text":"が","color":"gray",bold:false},{"text":"勝利","color":"gold",bold:false},{"text":"しました。","color":"gray",bold:false}]

$execute as @a[team=!$(win)] run title @s title {"text":"負け","color":"red"}
$execute as @a[team=$(win)] run title @s title {"text":"勝利","color":"gold"}

$tellraw @a [{"text":"$(win)チーム","color":"$(win)",bold:false},{"text":"が","color":"gray",bold:false},{"text":"勝利","color":"gold",bold:false},{"text":"しました。","color":"gray",bold:false}]
$execute as @a[team=$(win)] at @s run playsound entity.player.levelup master @s ~ ~ ~ 1 1

