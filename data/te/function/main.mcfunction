


# fire
execute as @a if score @s last_fire_attacked_uid matches 1.. if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{flags:{is_on_fire:0b}}} run scoreboard players reset @s last_fire_attacked_uid
execute as @a unless score @s fire_duration matches 20 if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{flags:{is_on_fire:0b}}} run scoreboard players set @s fire_duration 20
execute as @a unless predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:fire_resistance":{}}}} run effect give @s fire_resistance infinite 0 true
execute as @a if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{flags:{is_on_fire:1b}}} run function te:settings/fire/damage

# spiのpoison nameが分かりにくい
execute as @a if score @s poison_duration matches 1.. run function te:settings/poison/damage


execute as @a run function te:settings/attribute/_

#execute as @a[scores={class_id=1..}] run function te:game/class/actionbar

# チャージ上限下限
execute as @a if score @s charge matches 101.. run scoreboard players set @s charge 100
execute as @a if score @s charge matches ..-1 run scoreboard players set @s charge 0

# ダメージ量取得のために今のHPと1tick前のHPを保存する
execute as @a run scoreboard players operation @s prev_hp = @s now_hp
execute as @a store result score @s now_hp run data get entity @s Health 100

# 近接限定 近接は1tick遅いからここに置く
execute as @a[tag=damagedealt.melee] run function te:settings/damage_dealt/_


# ARROW 2
tag @a remove used_bow
execute as @e[type=arrow,tag=!detected] on origin if entity @s[type=player] run tag @s add used_bow
execute as @e[type=arrow,tag=!detected] store success score @s frenzied_flames_arrow on origin if entity @s[type=player] if score @s class_id matches 9 if score @s charge >= @s max_rc_energy2 if score @s passive_count matches 1
execute as @e[type=arrow,tag=!detected] store success score @s temporary on origin if entity @s[type=player] if score @s class_id matches 14 if score @s passive2_count matches 8..
execute as @e[type=arrow,tag=!detected,scores={temporary=1..}] at @s run function te:game/class/14/fire_arrow
execute as @e[type=arrow,tag=!detected,scores={frenzied_flames_arrow=1}] at @s run function te:game/class/9/flame_arrow
execute as @e[type=arrow,tag=!detected] at @s run function te:game/arrow2/new
execute as @a if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:luck":{}}}} run function te:game/arrow2/detect_luck


execute as @e[type=arrow,scores={frenzied_flames_arrow=1}] at @s run function te:game/class/9/flame_arrow_particle
execute as @e[type=arrow,tag=!sunray,tag=!grappling_hook] if data entity @s {inGround:1b} run kill @s



# timer
execute as @a[scores={skill_ct=1..}] run scoreboard players remove @s skill_ct 1
execute as @a[scores={passive_ct=1..}] run scoreboard players remove @s passive_ct 1
execute as @a[scores={passive2_ct=1..}] run scoreboard players remove @s passive2_ct 1
execute as @a[scores={compass_rc_ct=1..}] run scoreboard players remove @s compass_rc_ct 1
execute as @a[scores={gathering_ct=1..}] run scoreboard players remove @s gathering_ct 1
execute as @a[scores={last_attacked_timer=0..}] run scoreboard players remove @s last_attacked_timer 1
execute as @a[scores={melee_eph_ct=1}] run scoreboard players reset @s last_melee_hit_uid
execute as @a[scores={dialog_open_timer=0..}] run scoreboard players remove @s dialog_open_timer 1
execute as @a[scores={melee_eph_ct=0..}] run scoreboard players remove @s melee_eph_ct 1
execute as @a[scores={hunter_pig_ct=0..}] run scoreboard players remove @s hunter_pig_ct 1
execute as @a[scores={food_timer=0..}] run scoreboard players remove @s food_timer 1

execute as @a[scores={assist_timer1=0..}] run scoreboard players remove @s assist_timer1 1
execute as @a[scores={assist_timer2=0..}] run scoreboard players remove @s assist_timer2 1
execute as @a[scores={assist_timer3=0..}] run scoreboard players remove @s assist_timer3 1
execute as @a[scores={assist_timer4=0..}] run scoreboard players remove @s assist_timer4 1
execute as @a[scores={assist_timer5=0..}] run scoreboard players remove @s assist_timer5 1
execute as @a[scores={assist_timer6=0..}] run scoreboard players remove @s assist_timer6 1
execute as @a[scores={assist_timer7=0..}] run scoreboard players remove @s assist_timer7 1
execute as @a[scores={assist_timer8=0..}] run scoreboard players remove @s assist_timer8 1
execute as @a[scores={assist_timer9=0..}] run scoreboard players remove @s assist_timer9 1
execute as @a[scores={assist_timer10=0..}] run scoreboard players remove @s assist_timer10 1

execute as @a unless score @s assist_timer1 matches 0.. run scoreboard players reset @s save_assisted_uid1
execute as @a unless score @s assist_timer2 matches 0.. run scoreboard players reset @s save_assisted_uid2
execute as @a unless score @s assist_timer3 matches 0.. run scoreboard players reset @s save_assisted_uid3
execute as @a unless score @s assist_timer4 matches 0.. run scoreboard players reset @s save_assisted_uid4
execute as @a unless score @s assist_timer5 matches 0.. run scoreboard players reset @s save_assisted_uid5
execute as @a unless score @s assist_timer6 matches 0.. run scoreboard players reset @s save_assisted_uid6
execute as @a unless score @s assist_timer7 matches 0.. run scoreboard players reset @s save_assisted_uid7
execute as @a unless score @s assist_timer8 matches 0.. run scoreboard players reset @s save_assisted_uid8
execute as @a unless score @s assist_timer9 matches 0.. run scoreboard players reset @s save_assisted_uid9
execute as @a unless score @s assist_timer10 matches 0.. run scoreboard players reset @s save_assisted_uid10

execute as @a unless score @s assist_timer1 matches 0.. run scoreboard players reset @s assist_timer1
execute as @a unless score @s assist_timer2 matches 0.. run scoreboard players reset @s assist_timer2
execute as @a unless score @s assist_timer3 matches 0.. run scoreboard players reset @s assist_timer3
execute as @a unless score @s assist_timer4 matches 0.. run scoreboard players reset @s assist_timer4
execute as @a unless score @s assist_timer5 matches 0.. run scoreboard players reset @s assist_timer5
execute as @a unless score @s assist_timer6 matches 0.. run scoreboard players reset @s assist_timer6
execute as @a unless score @s assist_timer7 matches 0.. run scoreboard players reset @s assist_timer7
execute as @a unless score @s assist_timer8 matches 0.. run scoreboard players reset @s assist_timer8
execute as @a unless score @s assist_timer9 matches 0.. run scoreboard players reset @s assist_timer9
execute as @a unless score @s assist_timer10 matches 0.. run scoreboard players reset @s assist_timer10


execute as @a[scores={last_attacked_timer=0}] run scoreboard players reset @s last_attacked_uid_save
execute as @a[scores={last_attacked_uid=1..}] run scoreboard players operation @s last_attacked_uid_save = @s last_attacked_uid

execute as @a[scores={halo_timer=0..}] run scoreboard players remove @s halo_timer 1
execute as @a[scores={angel_skill_timer=1..}] at @s run function te:game/class/13/skill_timer
execute as @a[scores={angel_skill_timer=0..}] run scoreboard players remove @s angel_skill_timer 1
execute as @a[scores={divine_intervention_time=0..}] run scoreboard players remove @s divine_intervention_time 1



scoreboard players remove #_timer temporary 1
execute unless score #_timer temporary matches 1.. run scoreboard players set #_timer temporary 20
execute if score #_timer temporary matches 20 as @a[scores={eps_start_count=2..}] if score @s eps matches 1.. unless score @s class_id matches 4 run scoreboard players operation @s charge += @s eps
# hunterの場合epsを無理やり0.75にする
execute if score #_timer temporary matches 20 as @a[scores={eps_start_count=2..}] if score @s eps matches 1.. if score @s class_id matches 4 if predicate {condition:"minecraft:random_chance",chance:0.75} run scoreboard players operation @s charge += @s eps

# 15秒記録を保存する
execute as @a if score @s last_attacked_uid matches 1.. run scoreboard players set @s last_attacked_timer 300



execute if entity @e[type=experience_orb] run kill @e[type=experience_orb]
execute as @a unless score @s charge = @s prev_charge run function te:game/xp

# respawn point set 動くので赤い波線は気にしないで
execute as @a at @s run spawnpoint @s ~ ~ ~ ~ ~


# sunray arrow 通常のmotionを再現する しないと矢がプレイヤーの無敵時間に当たった時に跳ね返る謎仕様に阻まれる
execute as @e[tag=sunray] run function te:game/class/11/sunray_arrow_motion
execute as @e[tag=grappling_hook] run function te:game/class/11/sunray_arrow_motion



# absorption
execute as @a if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:absorption":{}}}} run function te:game/absorption/_
execute as @a if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:unluck":{}}}} store result score @s _absorptionamount run data get entity @s AbsorptionAmount
execute as @a[scores={_absorptionamount=1..}] unless predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:unluck":{}}}} run function te:game/absorption/remove

execute as @e[tag=killat0] unless score @s portalcooldown matches 1.. run tp @s ~ ~-2000 ~
execute as @e[tag=killat0] unless score @s portalcooldown matches 1.. if entity @s[tag=phx_chest] run data merge entity @s {Items:[]}
execute as @e[tag=killat0] unless score @s portalcooldown matches 1.. run kill @s

execute as @e[tag=killat0] if score @s portalcooldown matches 1.. run scoreboard players remove @s portalcooldown 1

# class
execute as @e[tag=sq_splash] at @s run function te:game/class/1/splash_particle
execute as @a[scores={class_id=1..}] run function te:game/class/tick

# companion
execute as @e[tag=companion] at @s run function te:game/class/companion

# HP
execute as @a run scoreboard players operation @s hp = @s CChp


# glass bottle
clear @a glass_bottle
clear @a bucket

# 死亡ログ自作 final kill関連のため
execute as @a[scores={CCdeath=1..}] run function te:game/death


# ARROW 　https://bugs.mojang.com/browse/MC/issues/MC-46956   　　onoremojang
#execute as @e[type=arrow,tag=detected] on origin if entity @s[tag=arrow_owner] run scoreboard players set @s portalcooldown 10
#execute as @e[type=arrow,tag=!detected] at @s run function te:game/arrow/new

# sword blocking
execute as @a[tag=!sword_blocking] run function te:game/sword_blocking/return
tag @a remove sword_blocking

# ゲームタイマー
execute as @e[tag=game_timer] run function te:map/tick

# chargeがあるとき緑のparticle ここまとめて負荷軽くできる
execute as @a run function te:game/skill_aura/skillaura


# strength 見た目
execute as @a if score @s attack_damage_percent matches 1.. at @s run function te:settings/attribute/str_particle
execute as @a if score @s attack_damage_percent matches ..-1 at @s run function te:settings/attribute/weak_particle

# weakness
execute as @a unless score @s weakness_detect matches 100 unless predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:weakness":{}}}} run scoreboard players set @s weakness_detect -100
execute as @a if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:weakness":{}}}} store result score @s weakness_detect run data get entity @s active_effects[{id:"minecraft:weakness"}].amplifier
execute as @a unless score @s weakness_detect = @s prev_weakness_detect run function te:settings/weakness/_
execute as @a run scoreboard players operation @s prev_weakness_detect = @s weakness_detect
execute as @a if score @s weakness_detect matches 1.. at @s run function te:settings/attribute/weak_particle



# gol
execute if entity @a[scores={class_id=5}] as @e[tag=gol_skill] if score @s portalcooldown matches 2..6 run function te:game/class/5/skill_damage
execute if entity @a[scores={class_id=5}] as @e[tag=gol_skill] if score @s portalcooldown matches 1 run function te:game/class/5/skill_damage

# skill
execute if entity @a[scores={class_id=8}] as @e[tag=dread_skull] at @s run function te:game/class/8/dread_skull
execute if entity @a[scores={class_id=9}] as @e[tag=dragon_fire] at @s run function te:game/class/9/fire_tick
execute if entity @a[scores={class_id=14}] as @e[tag=blaze_fb] at @s run function te:game/class/14/blaze_fb
execute if entity @a[scores={class_id=20}] as @e[tag=cannon] at @s run function te:game/class/20/cannon
execute if entity @a[scores={class_id=21}] as @e[tag=rush] at @s run function te:game/class/21/rush

# shaman tornado
execute as @e[tag=sha_tornado] at @s run function te:game/class/15/tornado_particle


# food saddle
execute as @a unless items entity @s saddle * run item replace entity @s saddle with saddle[equippable={slot:"saddle",equip_sound:"intentionally_empty"}] 1


# milk
execute as @a[scores={cow_milk=1..}] run function te:game/class/12/passive2

# ang
execute as @a if score @s divine_intervention_time matches 1.. run function te:game/class/13/int_start
execute as @a if score @s angel_skill_timer matches 1.. run function te:game/class/13/int_save



execute as @a if score @s food matches 18.. unless score @s food_timer matches 1.. run function te:settings/food/_



# ダメージ処理
# スキルダメージ限定 これはlast_attacked_uid更新と同じタイミングだからここに置く 位置は下の方じゃないとだめ スキルのtickとかが上にあるから
execute as @a[scores={last_attacked_uid=1..}] run function te:settings/damage_dealt/__
execute as @a run scoreboard players operation @s prev_damage = @s _damage
execute as @a[scores={last_attacked_uid=1..}] run scoreboard players reset @s last_attacked_uid


execute as @a[scores={_damage=1..}] run function te:damage
execute as @a[scores={CCdeath=1..},tag=ren_skill_dmg] run tag @s add renegade_skill_kill
tag @a[tag=ren_skill_dmg] remove ren_skill_dmg


# 安全のため1tick後らせる
execute as @a[scores={heal=1..}] unless score @s ScoreToHealth matches 1.. run function te:heal

