say reload!
scoreboard objectives add temporary dummy
scoreboard objectives add attribute.reach dummy
scoreboard objectives add attribute.prev_reach dummy
# base set
execute as @a unless score @s attribute.reach matches -1000000.. run scoreboard players set @s attribute.reach 100

scoreboard objectives add CCdeath deathCount {"text":"死亡数","color":"red","italic":false}
scoreboard objectives add CCdamagedealt minecraft.custom:minecraft.damage_dealt {"text":"与ダメージ","color":"dark_red","italic":false}
scoreboard objectives add CChp health {"text":"❤","color":"red","italic":false}
scoreboard objectives setdisplay below_name CChp
execute as @a unless score @s CCdeath matches -1000000.. run scoreboard players set @s CCdeath 0

scoreboard objectives add hpdisplay_randomnum dummy
scoreboard players set #1000 temporary 1000
scoreboard players set #1500 temporary 1500
scoreboard players set #600 temporary 600

scoreboard players set #100 temporary 100
scoreboard players set #20 temporary 20
scoreboard players set #40 temporary 40
scoreboard players set #60 temporary 60
scoreboard players set #600 temporary 600
scoreboard players set #80 temporary 80
scoreboard players set #0 temporary 0
scoreboard players set #200 temporary 200
scoreboard players set #1200 temporary 1200
scoreboard players set #12 temporary 12
scoreboard players set #35 temporary 35
scoreboard players set #350 temporary 350
scoreboard players set #300 temporary 300
scoreboard players set #99 temporary 99
scoreboard players set #30 temporary 30

scoreboard players set #72 temporary 72
scoreboard players set #48 temporary 48
scoreboard players set #30 temporary 30


scoreboard players set #2 temporary 2
scoreboard players set #3 temporary 3
scoreboard players set #4 temporary 4
scoreboard players set #6 temporary 6
scoreboard players set #8 temporary 8
scoreboard players set #245 temporary 245
scoreboard players set #25 temporary 25
scoreboard players set #5 temporary 5
scoreboard players set #4 temporary 4
scoreboard players set #15 temporary 15
scoreboard players set #18 temporary 18
scoreboard players set #10 temporary 10
scoreboard players set #2 temporary 2
scoreboard players set #10000 temporary 10000
scoreboard players set #149 temporary 149
scoreboard players set #150 temporary 150
scoreboard players set #1 temporary 1
scoreboard players set #-1 temporary -1
scoreboard players set #50 temporary 50
scoreboard players set #900 temporary 900
scoreboard objectives add portalcooldown dummy
scoreboard players set #700 temporary 700


team add nocollision
team modify nocollision collisionRule never



## MW ==================================================================================
setworldspawn -624 149 83
difficulty easy
gamerule immediate_respawn true
execute as @a run attribute @s minecraft:attack_knockback base set 0.25

scoreboard objectives add class_id dummy
scoreboard objectives add skill_ct dummy
scoreboard objectives add charge dummy
scoreboard objectives add melee_eph dummy
scoreboard objectives add bow_eph dummy
scoreboard objectives add eps dummy
scoreboard objectives add max_rc_energy dummy
scoreboard objectives add prev_charge dummy
scoreboard objectives add passive_ct dummy
scoreboard objectives add passive2_ct dummy

team add yellow
team add blue
team add red
team add green

team modify yellow color yellow
team modify blue color blue
team modify red color red
team modify green color green

team modify yellow collisionRule never
team modify blue collisionRule never 
team modify red collisionRule never 
team modify green collisionRule never 

team modify yellow friendlyFire false
team modify blue friendlyFire false 
team modify red friendlyFire false 
team modify green friendlyFire false 

scoreboard objectives add uid dummy
scoreboard objectives add last_attacked_uid dummy
function te:game/player/uid

scoreboard objectives add _health dummy
scoreboard objectives add _damage dummy
scoreboard objectives add _absorptionamount dummy
scoreboard objectives add heal dummy
execute as @a run attribute @s max_health base set 44
execute as @a run attribute @s attack_speed base set 1024
scoreboard objectives add last_attacked_timer dummy
scoreboard objectives add last_attacked_uid_save dummy
scoreboard objectives add arrow_owner_uid dummy
scoreboard objectives add scoreboard dummy
scoreboard objectives modify scoreboard displayname {"text": "MEGA WALLS","color": "green",bold:true}

#scoreboard players set §c[R]§fPlayers: scoreboard 1
#scoreboard players display numberformat §c[R]§fPlayers: scoreboard fixed {"text": "1        ","color": "red"}


scoreboard players display name _0 scoreboard [{"color":"white","italic":false,"text":"Game End: "},{"color":"green","italic":false,"text":"--:--"}]
scoreboard players display numberformat _0 scoreboard fixed {"text": "    ","color": "red"}
scoreboard players display name _00 scoreboard {"text": " ","color":"dark_gray"}
scoreboard players display numberformat _00 scoreboard fixed {"text": "    ","color": "red"}

scoreboard players display name _1 scoreboard [{"color":"red","italic":false,"text":"[R]"},{"color":"white","italic":false,"text":" Players: "},{"color":"red","italic":false,"text":"残り人数 (ダメージ量)"}]
scoreboard players display name _2 scoreboard [{"color":"blue","italic":false,"text":"[B]"},{"color":"white","italic":false,"text":" Players: "},{"color":"blue","italic":false,"text":"残り人数 (ダメージ量)"}]
scoreboard players display name _3 scoreboard [{"color":"green","italic":false,"text":"[G]"},{"color":"white","italic":false,"text":" Players: "},{"color":"green","italic":false,"text":"残り人数 (ダメージ量)"}]
scoreboard players display name _4 scoreboard [{"color":"yellow","italic":false,"text":"[Y]"},{"color":"white","italic":false,"text":" Players: "},{"color":"yellow","italic":false,"text":"残り人数 (ダメージ量)"}]
scoreboard players display numberformat _1 scoreboard fixed {"text": "","color": "red"}
scoreboard players display numberformat _2 scoreboard fixed {"text": "","color": "blue"}
scoreboard players display numberformat _3 scoreboard fixed {"text": "","color": "green"}
scoreboard players display numberformat _4 scoreboard fixed {"text": "","color": "yellow"}


scoreboard players display name _ scoreboard {"text": " ","color":"dark_gray"}
scoreboard players display numberformat _ scoreboard fixed {"text": " ","color": "red"}
scoreboard players display name __ scoreboard {"text": " ","color":"dark_gray"}
scoreboard players display numberformat __ scoreboard fixed {"text": " ","color": "red"}

scoreboard objectives setdisplay sidebar scoreboard
scoreboard objectives add finalkills dummy
scoreboard objectives add hp dummy
scoreboard objectives setdisplay list hp
scoreboard objectives add compass_rc_ct dummy
scoreboard objectives add compass_target_team dummy
execute as @a unless score @s compass_target_team matches 1.. run scoreboard players set @s compass_target_team 0
scoreboard objectives add passive_count dummy
scoreboard players set @a passive_count 0
scoreboard objectives add passive2_count dummy
scoreboard players set @a passive2_count 0

scoreboard objectives add attack_damage_percent dummy
scoreboard objectives add prev_attack_damage_percent dummy
execute as @a unless score @s attack_damage_percent matches 1.. run scoreboard players set @s attack_damage_percent 0

scoreboard objectives add last_melee_hit_uid dummy
scoreboard objectives add melee_eph_ct dummy


scoreboard players set @a charge 0
scoreboard players set @a skill_ct 0
scoreboard players set @a passive_ct 0
scoreboard players set @a passive2_ct 0
tag @a remove hbr_strength
tag @a remove dre_strength
scoreboard players set @a attack_damage_percent 0
scoreboard objectives add hunter_pig_ct dummy
scoreboard objectives add hunter_arrow dummy
scoreboard objectives add eps_start_count dummy
scoreboard players set @a eps_start_count 0
scoreboard objectives add pet_owner_uid dummy
kill @e[tag=companion]
kill @e[type=zombie]
scoreboard objectives add carrot_rc minecraft.used:carrot_on_a_stick
scoreboard players reset @s carrot_rc
scoreboard objectives add horse_speed dummy
scoreboard players set @a horse_speed 1500
execute as @a run attribute @s minecraft:fall_damage_multiplier base set 1
scoreboard objectives add gapple minecraft.used:minecraft.golden_apple
scoreboard objectives add food food

scoreboard objectives add food_timer dummy
scoreboard objectives add rotation1 dummy

forceload add 0 0
scoreboard objectives add tnt_uid dummy
scoreboard objectives add steak minecraft.used:minecraft.cooked_beef
scoreboard objectives add add_food dummy
scoreboard objectives add add_fire dummy
execute as @a run item replace entity @s saddle with saddle[equippable={slot:"saddle",equip_sound:"intentionally_empty"}] 1

scoreboard objectives add wer_skill_hit_enemy_uid_1 dummy
scoreboard objectives add wer_skill_hit_enemy_uid_2 dummy
scoreboard objectives add wer_skill_hit_enemy_uid_3 dummy

scoreboard objectives remove wer_damage_dealt
scoreboard objectives add wer_damage_dealt dummy
#scoreboard objectives add damage_dealt_absorbed minecraft.custom:minecraft.damage_dealt_absorbed なんだこれ　壊れてるけど MOJANG!!!!!!!

scoreboard objectives add dread_yaw dummy
scoreboard objectives add dread_pitch dummy

scoreboard objectives add max_rc_energy2 dummy
scoreboard objectives add last_fire_attacked_uid dummy
scoreboard objectives add frenzied_flames_timer dummy
scoreboard players set @a frenzied_flames_timer 20
scoreboard objectives add frenzied_flames_arrow dummy
scoreboard objectives add has_diamond dummy

scoreboard objectives add save_hit_uid1 dummy
scoreboard objectives add save_hit_uid2 dummy
scoreboard objectives add save_hit_uid3 dummy
scoreboard objectives add save_hit_uid4 dummy
scoreboard objectives add save_hit_uid5 dummy
scoreboard objectives add save_hit_uid6 dummy
scoreboard objectives add save_hit_uid7 dummy
scoreboard objectives add save_hit_uid8 dummy
scoreboard objectives add save_hit_uid9 dummy
scoreboard objectives add save_hit_uid10 dummy

scoreboard objectives add passive3_count dummy
scoreboard objectives add save_small_damage dummy

scoreboard objectives add dialog_open_timer dummy
scoreboard players set @a dialog_open_timer -1

scoreboard objectives add fire_duration dummy
scoreboard objectives add poison_duration dummy

scoreboard objectives add phx_restime dummy

scoreboard objectives add class_temporary_0 dummy
scoreboard objectives add class_temporary_1 dummy
scoreboard objectives add class_temporary_2 dummy
scoreboard objectives add class_temporary_3 dummy
scoreboard objectives add class_temporary_4 dummy

scoreboard objectives add phx_sunray_timer dummy
scoreboard objectives add range dummy


scoreboard objectives add phx_arrow_motion0 dummy
scoreboard objectives add phx_arrow_motion1 dummy
scoreboard objectives add phx_arrow_motion2 dummy
scoreboard objectives add phx_arrow_life dummy

scoreboard objectives add cow_milk minecraft.used:minecraft.magma_cream
scoreboard players set @a cow_milk 0


scoreboard objectives add now_hp dummy
scoreboard objectives add prev_hp dummy
scoreboard objectives add damage_dealt dummy
scoreboard objectives add melee_damage_dealt dummy
scoreboard objectives add bow_damage_dealt dummy
scoreboard objectives add skill_damage_dealt dummy

scoreboard players set @a damage_dealt 0
scoreboard players set @a melee_damage_dealt 0
scoreboard players set @a bow_damage_dealt 0
scoreboard players set @a skill_damage_dealt 0

scoreboard objectives add iron_ore minecraft.mined:minecraft.iron_ore
scoreboard objectives add coal_ore minecraft.mined:minecraft.coal_ore

scoreboard objectives add gathering_ct dummy
scoreboard objectives add prev_damage dummy

scoreboard objectives add weakness_detect dummy
scoreboard objectives add prev_weakness_detect dummy

scoreboard objectives add mine_dirt minecraft.mined:minecraft.dirt
scoreboard objectives add mine_gravel minecraft.mined:minecraft.gravel
scoreboard objectives add mine_sand minecraft.mined:minecraft.sand
scoreboard objectives add mine_grass_block minecraft.mined:minecraft.grass_block
scoreboard objectives add mine_dirt_path minecraft.mined:minecraft.dirt_path
scoreboard objectives add mine_farmland minecraft.mined:minecraft.farmland
scoreboard objectives add mine_clay minecraft.mined:minecraft.clay
scoreboard objectives add mine_snow minecraft.mined:minecraft.snow
scoreboard objectives add mine_snow_block minecraft.mined:minecraft.snow_block
scoreboard objectives add mine_coarse_dirt minecraft.mined:minecraft.coarse_dirt

scoreboard objectives add cookie minecraft.used:minecraft.cookie
scoreboard objectives add apple minecraft.used:minecraft.apple
scoreboard objectives add pumpkin_pie minecraft.used:minecraft.pumpkin_pie


execute as @a if score @s cookie matches 1.. run scoreboard players set @s cookie 0
execute as @a if score @s pumpkin_pie matches 1.. run scoreboard players set @s pumpkin_pie 0
execute as @a if score @s apple matches 1.. run scoreboard players set @s apple 0


execute as @a run scoreboard players set @s mine_dirt 0
execute as @a run scoreboard players set @s mine_gravel 0
execute as @a run scoreboard players set @s mine_sand 0
execute as @a run scoreboard players set @s mine_grass_block 0
execute as @a run scoreboard players set @s mine_dirt_path 0
execute as @a run scoreboard players set @s mine_farmland 0
execute as @a run scoreboard players set @s mine_clay 0
execute as @a run scoreboard players set @s mine_snow 0
execute as @a run scoreboard players set @s mine_coarse_dirt 0


scoreboard objectives add skill_aura dummy
execute unless score @s skill_aura matches 1.. run scoreboard players set @s skill_aura 1

scoreboard objectives add aura_h dummy
scoreboard objectives add aura_r dummy
scoreboard objectives add aura_g dummy
scoreboard objectives add aura_b dummy
scoreboard objectives add aura_t dummy

scoreboard players set #60 temporary 60
scoreboard players set #1000 temporary 1000



scoreboard objectives add assist_timer1 dummy
scoreboard objectives add assist_timer2 dummy
scoreboard objectives add assist_timer3 dummy
scoreboard objectives add assist_timer4 dummy
scoreboard objectives add assist_timer5 dummy
scoreboard objectives add assist_timer6 dummy
scoreboard objectives add assist_timer7 dummy
scoreboard objectives add assist_timer8 dummy
scoreboard objectives add assist_timer9 dummy
scoreboard objectives add assist_timer10 dummy
scoreboard objectives add save_assisted_uid1 dummy
scoreboard objectives add save_assisted_uid2 dummy
scoreboard objectives add save_assisted_uid3 dummy
scoreboard objectives add save_assisted_uid4 dummy
scoreboard objectives add save_assisted_uid5 dummy
scoreboard objectives add save_assisted_uid6 dummy
scoreboard objectives add save_assisted_uid7 dummy
scoreboard objectives add save_assisted_uid8 dummy
scoreboard objectives add save_assisted_uid9 dummy
scoreboard objectives add save_assisted_uid10 dummy


scoreboard objectives add ang_attacked_uid dummy
scoreboard objectives add halo_owner_uid dummy
scoreboard players reset @a halo_owner_uid

scoreboard objectives add halo_timer dummy
scoreboard objectives add angel_skill_timer dummy

scoreboard objectives add divine_intervention_time dummy
scoreboard objectives add divine_intervention_count dummy

scoreboard objectives add ren_arrow_hit_uid dummy
kill @e[tag=ren_pin]

scoreboard objectives add parrot_target_uid dummy
