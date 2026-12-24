$particle dust{color:[0.000,1.000,1.000],scale:1.2} ^ ^ ^$(range) 0 0 0 0 1 normal
tp @s ~ ~ ~ ~10 ~
$execute unless entity @s[y_rotation=0..9] at @s run function te:game/class/1/splash_particle2 {range:$(range)}