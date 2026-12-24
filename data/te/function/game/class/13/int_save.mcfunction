tag @e remove new
summon chest_minecart 0 0 0 {Tags:["killat0","new","ang_save_inventory","ang_chest"]}
scoreboard players operation @e[tag=new] pet_owner_uid = @s uid
# 同じ場合kill
#execute as @e[tag=ang_chest,tag=!new] if score @s pet_owner_uid = @e[tag=new,limit=1] pet_owner_uid run data merge entity @s {Items:[]}
#execute as @e[tag=ang_chest,tag=!new] if score @s pet_owner_uid = @e[tag=new,limit=1] pet_owner_uid run kill @s
execute as @e[tag=new] run scoreboard players set @s portalcooldown 10
item replace entity @e[tag=new] container.0 from entity @s container.0
item replace entity @e[tag=new] container.1 from entity @s container.1
item replace entity @e[tag=new] container.2 from entity @s container.2
item replace entity @e[tag=new] container.3 from entity @s container.3
item replace entity @e[tag=new] container.4 from entity @s container.4
item replace entity @e[tag=new] container.5 from entity @s container.5
item replace entity @e[tag=new] container.6 from entity @s container.6
item replace entity @e[tag=new] container.7 from entity @s container.7
item replace entity @e[tag=new] container.8 from entity @s container.8

item replace entity @e[tag=new] container.9 from entity @s container.9
item replace entity @e[tag=new] container.10 from entity @s container.10
item replace entity @e[tag=new] container.11 from entity @s container.11
item replace entity @e[tag=new] container.12 from entity @s container.12
item replace entity @e[tag=new] container.13 from entity @s container.13
item replace entity @e[tag=new] container.14 from entity @s container.14
item replace entity @e[tag=new] container.15 from entity @s container.15
item replace entity @e[tag=new] container.16 from entity @s container.16
item replace entity @e[tag=new] container.17 from entity @s container.17
item replace entity @e[tag=new] container.18 from entity @s container.18
item replace entity @e[tag=new] container.19 from entity @s container.19
item replace entity @e[tag=new] container.20 from entity @s container.20
item replace entity @e[tag=new] container.21 from entity @s container.21
item replace entity @e[tag=new] container.22 from entity @s container.22
item replace entity @e[tag=new] container.23 from entity @s container.23
item replace entity @e[tag=new] container.24 from entity @s container.24
item replace entity @e[tag=new] container.25 from entity @s container.25
item replace entity @e[tag=new] container.26 from entity @s container.26

tag @e remove new

summon chest_minecart 0 0 0 {Tags:["killat0","new",ang_chest,"ang_save_inventory2"]}
scoreboard players operation @e[tag=new] pet_owner_uid = @s uid
execute as @e[tag=new] run scoreboard players set @s portalcooldown 10
item replace entity @e[tag=new] container.0 from entity @s container.27
item replace entity @e[tag=new] container.1 from entity @s container.28
item replace entity @e[tag=new] container.2 from entity @s container.29
item replace entity @e[tag=new] container.4 from entity @s container.30
item replace entity @e[tag=new] container.5 from entity @s container.31
item replace entity @e[tag=new] container.6 from entity @s container.32
item replace entity @e[tag=new] container.7 from entity @s container.33
item replace entity @e[tag=new] container.8 from entity @s container.34
item replace entity @e[tag=new] container.9 from entity @s container.35

item replace entity @e[tag=new] container.10 from entity @s weapon.offhand
item replace entity @e[tag=new] container.11 from entity @s armor.feet
item replace entity @e[tag=new] container.12 from entity @s armor.legs
item replace entity @e[tag=new] container.13 from entity @s armor.chest
item replace entity @e[tag=new] container.14 from entity @s armor.head


tag @e remove new
