$execute unless entity @a[team=$(team),distance=..10,gamemode=survival,tag=!me] run scoreboard players add #compass temporary 10
$execute unless entity @a[team=$(team),distance=..10,gamemode=survival,tag=!me] positioned ^ ^ ^10 run function te:compass/search_player3 {team:$(team)}
$execute if entity @a[team=$(team),distance=..0,gamemode=survival,tag=!me] run scoreboard players remove #compass temporary 1
$execute if entity @a[team=$(team),distance=..1,gamemode=survival,tag=!me] run scoreboard players remove #compass temporary 1
$execute if entity @a[team=$(team),distance=..2,gamemode=survival,tag=!me] run scoreboard players remove #compass temporary 1
$execute if entity @a[team=$(team),distance=..3,gamemode=survival,tag=!me] run scoreboard players remove #compass temporary 1
$execute if entity @a[team=$(team),distance=..4,gamemode=survival,tag=!me] run scoreboard players remove #compass temporary 1
$execute if entity @a[team=$(team),distance=..5,gamemode=survival,tag=!me] run scoreboard players remove #compass temporary 1
$execute if entity @a[team=$(team),distance=..6,gamemode=survival,tag=!me] run scoreboard players remove #compass temporary 1
$execute if entity @a[team=$(team),distance=..7,gamemode=survival,tag=!me] run scoreboard players remove #compass temporary 1
$execute if entity @a[team=$(team),distance=..8,gamemode=survival,tag=!me] run scoreboard players remove #compass temporary 1
$execute if entity @a[team=$(team),distance=..9,gamemode=survival,tag=!me] run scoreboard players remove #compass temporary 1
$execute if entity @a[team=$(team),distance=..10,gamemode=survival,tag=!me] run scoreboard players add #compass temporary 10

