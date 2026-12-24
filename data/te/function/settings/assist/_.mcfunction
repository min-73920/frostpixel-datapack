# dragonのfireなどで１つの玉が同じ相手に複数ヒットするのを強引に防ぐ 10人まで対応
# 使い方は victim = victim, this = 玉entity自身 class/9/damage　に使用例

# victim uid を一時保存
scoreboard players reset #temp_uid temporary
scoreboard players operation #temp_uid temporary = @s uid

# 既ヒット判定（1～10）
execute if score @e[tag=this,limit=1] save_assisted_uid1 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer1 300
execute if score @e[tag=this,limit=1] save_assisted_uid2 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer2 300
execute if score @e[tag=this,limit=1] save_assisted_uid3 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer3 300
execute if score @e[tag=this,limit=1] save_assisted_uid4 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer4 300
execute if score @e[tag=this,limit=1] save_assisted_uid5 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer5 300
execute if score @e[tag=this,limit=1] save_assisted_uid6 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer6 300
execute if score @e[tag=this,limit=1] save_assisted_uid7 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer7 300
execute if score @e[tag=this,limit=1] save_assisted_uid8 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer8 300
execute if score @e[tag=this,limit=1] save_assisted_uid9 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer9 300
execute if score @e[tag=this,limit=1] save_assisted_uid10 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer10 300


execute if score @e[tag=this,limit=1] save_assisted_uid1 = #temp_uid temporary run return 0
execute if score @e[tag=this,limit=1] save_assisted_uid2 = #temp_uid temporary run return 0
execute if score @e[tag=this,limit=1] save_assisted_uid3 = #temp_uid temporary run return 0
execute if score @e[tag=this,limit=1] save_assisted_uid4 = #temp_uid temporary run return 0
execute if score @e[tag=this,limit=1] save_assisted_uid5 = #temp_uid temporary run return 0
execute if score @e[tag=this,limit=1] save_assisted_uid6 = #temp_uid temporary run return 0
execute if score @e[tag=this,limit=1] save_assisted_uid7 = #temp_uid temporary run return 0
execute if score @e[tag=this,limit=1] save_assisted_uid8 = #temp_uid temporary run return 0
execute if score @e[tag=this,limit=1] save_assisted_uid9 = #temp_uid temporary run return 0
execute if score @e[tag=this,limit=1] save_assisted_uid10 = #temp_uid temporary run return 0



### slot 1～9 が埋まっていて、slot10 が空いている場合
execute if score @e[tag=this,limit=1] save_assisted_uid1 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid2 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid3 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid4 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid5 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid6 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid7 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid8 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid9 matches -100.. \
unless score @e[tag=this,limit=1] save_assisted_uid10 matches -100.. \
run scoreboard players operation @e[tag=this,limit=1] save_assisted_uid10 = @s uid

### slot 1～8 が埋まっていて、slot9 が空いている場合
execute if score @e[tag=this,limit=1] save_assisted_uid1 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid2 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid3 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid4 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid5 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid6 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid7 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid8 matches -100.. \
unless score @e[tag=this,limit=1] save_assisted_uid9 matches -100.. \
run scoreboard players operation @e[tag=this,limit=1] save_assisted_uid9 = @s uid

### slot 1～7 が埋まっていて、slot8 が空いている場合
execute if score @e[tag=this,limit=1] save_assisted_uid1 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid2 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid3 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid4 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid5 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid6 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid7 matches -100.. \
unless score @e[tag=this,limit=1] save_assisted_uid8 matches -100.. \
run scoreboard players operation @e[tag=this,limit=1] save_assisted_uid8 = @s uid

### slot 1～6 が埋まっていて、slot7 が空いている場合
execute if score @e[tag=this,limit=1] save_assisted_uid1 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid2 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid3 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid4 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid5 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid6 matches -100.. \
unless score @e[tag=this,limit=1] save_assisted_uid7 matches -100.. \
run scoreboard players operation @e[tag=this,limit=1] save_assisted_uid7 = @s uid

### slot 1～5 が埋まっていて、slot6 が空いている場合
execute if score @e[tag=this,limit=1] save_assisted_uid1 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid2 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid3 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid4 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid5 matches -100.. \
unless score @e[tag=this,limit=1] save_assisted_uid6 matches -100.. \
run scoreboard players operation @e[tag=this,limit=1] save_assisted_uid6 = @s uid

### slot 1～4 が埋まっていて、slot5 が空いている場合
execute if score @e[tag=this,limit=1] save_assisted_uid1 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid2 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid3 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid4 matches -100.. \
unless score @e[tag=this,limit=1] save_assisted_uid5 matches -100.. \
run scoreboard players operation @e[tag=this,limit=1] save_assisted_uid5 = @s uid

### slot 1～3 が埋まっていて、slot4 が空いている場合
execute if score @e[tag=this,limit=1] save_assisted_uid1 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid2 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid3 matches -100.. \
unless score @e[tag=this,limit=1] save_assisted_uid4 matches -100.. \
run scoreboard players operation @e[tag=this,limit=1] save_assisted_uid4 = @s uid

### slot 1,2 が埋まっていて、slot3 が空いている場合
execute if score @e[tag=this,limit=1] save_assisted_uid1 matches -100.. \
if score @e[tag=this,limit=1] save_assisted_uid2 matches -100.. \
unless score @e[tag=this,limit=1] save_assisted_uid3 matches -100.. \
run scoreboard players operation @e[tag=this,limit=1] save_assisted_uid3 = @s uid

### slot 1 が埋まっていて、slot2 が空いている場合
execute if score @e[tag=this,limit=1] save_assisted_uid1 matches -100.. \
unless score @e[tag=this,limit=1] save_assisted_uid2 matches -100.. \
run scoreboard players operation @e[tag=this,limit=1] save_assisted_uid2 = @s uid

### slot1 が空いている場合
execute unless score @e[tag=this,limit=1] save_assisted_uid1 matches -100.. \
run scoreboard players operation @e[tag=this,limit=1] save_assisted_uid1 = @s uid


# 既ヒット判定（1～10）
execute if score @e[tag=this,limit=1] save_assisted_uid1 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer1 300
execute if score @e[tag=this,limit=1] save_assisted_uid2 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer2 300
execute if score @e[tag=this,limit=1] save_assisted_uid3 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer3 300
execute if score @e[tag=this,limit=1] save_assisted_uid4 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer4 300
execute if score @e[tag=this,limit=1] save_assisted_uid5 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer5 300
execute if score @e[tag=this,limit=1] save_assisted_uid6 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer6 300
execute if score @e[tag=this,limit=1] save_assisted_uid7 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer7 300
execute if score @e[tag=this,limit=1] save_assisted_uid8 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer8 300
execute if score @e[tag=this,limit=1] save_assisted_uid9 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer9 300
execute if score @e[tag=this,limit=1] save_assisted_uid10 = #temp_uid temporary run scoreboard players set @e[tag=this,limit=1] assist_timer10 300
