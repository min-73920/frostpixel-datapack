execute positioned 0.0 0.0 0.0 run summon minecraft:block_display ^ ^ ^-0.5 {Tags:["digg_motion","killat0"]}
execute run data modify entity @s Motion set from entity @e[tag=digg_motion,limit=1] Pos
kill @e[tag=digg_motion]
