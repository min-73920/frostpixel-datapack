scoreboard players set $strength player_motion.api.launch -9000
execute as @s[tag=victim] at @s run summon block_display ~ ~1 ~ {Tags:[killat0,sq_motion,new]}
execute as @e[tag=sq_motion] at @s run rotate @s facing entity @e[tag=this,limit=1,sort=nearest]
execute as @s[tag=victim] at @e[tag=sq_motion,tag=new] run function player_motion:api/launch_looking
kill @e[tag=sq_motion]


