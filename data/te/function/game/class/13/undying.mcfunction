effect clear @s resistance
scoreboard players set @s divine_intervention_time 0
attribute @s max_health base set 44
attribute @s knockback_resistance base reset
attribute @s fall_damage_multiplier base reset
scoreboard players add @s heal 1200

execute at @s run playsound minecraft:ui.toast.challenge_complete master @a ~ ~ ~ 1 2
tellraw @s [{"bold":true,"color":"gold","italic":false,"text":"Divine Intervention"},{"color":"gray","text":" の効果により復活しました。"}]



