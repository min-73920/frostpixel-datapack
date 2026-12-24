
#$execute at @s as @e[tag=gol_iron,scores={pet_owner_uid=$(uid)}] run tag @s add new

#execute as @e[tag=new] run data merge entity @s {transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-9f,0f],scale:[1f,1f,1f]}}

#tag @e remove new