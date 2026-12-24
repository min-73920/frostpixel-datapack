# eagles eye
# classがハンターでスキル中の最大チャージで撃たれた矢な場合homing
execute as @e[type=arrow] if data entity @s {crit:1b} store success score @s hunter_arrow on origin if entity @s[scores={class_id=4}] if score @s skill_ct matches 1..
execute as @e[type=arrow,scores={hunter_arrow=1}] at @s run function te:game/class/4/hunter_arrow

# energy変更
execute if score @s skill_ct matches 1.. unless score @s bow_eph matches 0 run scoreboard players set @s bow_eph 0
execute if score @s skill_ct matches 1.. unless score @s melee_eph matches 2 run scoreboard players set @s melee_eph 2
execute if score @s skill_ct matches 1.. unless score @s bow_eph matches 0 run scoreboard players set @s bow_eph 0
execute if score @s skill_ct matches 1.. unless score @s melee_eph matches 2 run scoreboard players set @s melee_eph 2
execute if score @s skill_ct matches 1.. unless score @s eps matches 0 run scoreboard players set @s eps 0

execute if score @s skill_ct matches 0 unless score @s bow_eph matches 8 run scoreboard players set @s bow_eph 8
execute if score @s skill_ct matches 0 unless score @s melee_eph matches 4 run scoreboard players set @s melee_eph 4
execute if score @s skill_ct matches 0 unless score @s bow_eph matches 8 run scoreboard players set @s bow_eph 8
execute if score @s skill_ct matches 0 unless score @s melee_eph matches 4 run scoreboard players set @s melee_eph 4
execute if score @s skill_ct matches 0 unless score @s eps matches 1 run scoreboard players set @s eps 1
execute if score @s skill_ct matches 1 run scoreboard players set @s eps_start_count 0

execute if score @s skill_ct matches 1.. at @s anchored eyes positioned ^ ^ ^0.5 positioned ~ ~-0.45 ~ run particle dust{color:[0.882,0.290,1.000],scale:1} ~ ~ ~ 0 0 0 0 1 normal
execute if score @s skill_ct matches 1 run tellraw @s {"color":"green","italic":false,"text":"Eagles Eye の継続時間が終了しました。"}

# animal companion
execute as @e[tag=hunter_companion_sheep] if score @s portalcooldown matches 30 run data merge entity @s {Color:14b}
execute as @e[tag=hunter_companion_sheep] if score @s portalcooldown matches 1 run function te:game/class/4/sheep

# pig
execute as @s[scores={carrot_rc=1..}] if items entity @s weapon.mainhand carrot_on_a_stick at @s run function te:game/class/4/hunter_pig
execute as @s[scores={hunter_pig_ct=1201}] run ride @s dismount
execute as @e[tag=hunter_pig] run scoreboard players set @s temporary 0
execute as @e[tag=hunter_pig] store success score @s temporary on passengers if entity @s[type=player]
execute as @s[scores={hunter_pig_ct=1201..}] run function te:game/class/4/pig_dismount
execute as @e[tag=hunter_pig] if score @s temporary matches 0 run scoreboard players set @s portalcooldown 0


execute store result score #nofall temporary run attribute @s fall_damage_multiplier get
execute if score #nofall temporary matches 0 if score @s hunter_pig_ct matches ..1200 run attribute @s fall_damage_multiplier base set 1


# ride
function te:game/class/4/riding

# passive2
execute unless score @s passive2_ct matches 201.. at @s run function te:game/class/4/passive2
execute if score @s passive2_ct matches 300 if score @s passive2_count matches 3 run scoreboard players remove @s attack_damage_percent 75

execute as @a[scores={gapple=1..}] run function te:game/class/4/gap