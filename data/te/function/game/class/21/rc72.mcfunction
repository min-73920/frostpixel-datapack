# skill dmg
scoreboard players set @e[tag=new] class_temporary_4 800
scoreboard players operation @s charge -= #72 temporary
execute at @s run playsound minecraft:entity.warden.death master @a ~ ~ ~ 1 2
execute at @s run playsound entity.generic.explode master @a ~ ~ ~ 1 1.5

execute at @s run playsound minecraft:entity.warden.death master @a ~ ~ ~ 1 1.5
execute at @s run playsound entity.generic.explode master @a ~ ~ ~ 1 1.25
#execute at @s run playsound entity.iron_golem.hurt master @a ~ ~ ~ 1 1.25
execute at @s run playsound minecraft:entity.lightning_bolt.thunder master @s ~ ~ ~ 1 2

execute as @e[tag=new] run attribute @s scale base set 3
execute as @e[tag=new] run scoreboard players set @s portalcooldown 16
