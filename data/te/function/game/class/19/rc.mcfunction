# RC ただ実行するだけ
# 条件
# エネルギー消費
execute if score @s charge >= @s max_rc_energy run scoreboard players operation @s charge -= @s max_rc_energy

# tagつける
# 回復

# 演出
execute at @s run playsound entity.wither.ambient master @a ~ ~ ~ 1 2
scoreboard players set @s skill_ct 200
effect give @s speed 10 0 true
effect give @s resistance 10 0 true
effect give @s invisibility 10 0 true
scoreboard players set @s eps_start_count 0

item replace entity @s enderchest.1 from entity @s armor.head
item replace entity @s enderchest.2 from entity @s armor.feet
item replace entity @s enderchest.3 from entity @s armor.chest
item replace entity @s enderchest.4 from entity @s armor.legs


item modify entity @s armor.head te:air_head
item modify entity @s armor.feet te:air_feet
item modify entity @s armor.chest te:air_chest
item modify entity @s armor.legs te:air_legs

item modify entity @s armor.head te:set_binding_curse
item modify entity @s armor.feet te:set_binding_curse
item modify entity @s armor.chest te:set_binding_curse
item modify entity @s armor.legs te:set_binding_curse
