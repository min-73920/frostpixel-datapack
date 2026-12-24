$kill @e[tag=spi_dist_target,scores={pet_owner_uid=$(uid)}]

tag @e remove new
summon block_display ~ ~ ~ {Tags:["spi_dist_target",new,"killat0"]}
execute as @e[tag=new] run scoreboard players set @s portalcooldown 200
scoreboard players operation @e[tag=new] pet_owner_uid = @s uid

tag @e remove new
