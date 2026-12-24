scoreboard players set $strength player_motion.api.launch 8500
execute as @s[tag=victim] at @s run summon block_display ~ ~ ~ {Tags:[killat0,gol_motion,new]}
execute as @e[tag=gol_motion] at @s run rotate @s facing entity @e[tag=this,limit=1,sort=nearest]
execute as @s[tag=victim] rotated 0 0 at @e[tag=gol_motion,tag=new] run function player_motion:api/launch_looking
kill @e[tag=gol_motion]