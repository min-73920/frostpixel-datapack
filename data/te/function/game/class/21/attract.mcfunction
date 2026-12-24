scoreboard players set $strength player_motion.api.launch 8500
execute as @s[tag=victim] at @s run summon block_display ~ ~ ~ {Tags:[killat0,sq_motion,new]}
execute as @e[tag=sq_motion] at @s run rotate @s facing entity @a[tag=attacker,limit=1,sort=nearest]
execute as @s[tag=victim] rotated 0 0 at @e[tag=sq_motion,tag=new] run function player_motion:api/launch_looking
kill @e[tag=sq_motion]


