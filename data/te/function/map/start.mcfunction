scoreboard players set #worldborder temporary 0
worldborder set 10000000

gamerule pvp false
gamerule keep_inventory false
execute as @a run function te:game/class/item_reset

execute as @a run attribute @s minecraft:attack_knockback base set 0.2



reload
# ゲーム開始
kill @e[tag=game_timer]
kill @e[type=item]
scoreboard players set @a finalkills 0
gamemode survival
summon block_display -624 170 73 {Tags:["killat0","game_timer"]}
scoreboard players set @e[tag=game_timer] portalcooldown 18401

scoreboard players set @a damage_dealt 0
scoreboard players set @a melee_damage_dealt 0
scoreboard players set @a bow_damage_dealt 0
scoreboard players set @a skill_damage_dealt 0

effect give @a instant_health 1 200
effect give @a saturation 1 200

execute as @a if entity @s[team=red] run gamemode survival @s
execute as @a if entity @s[team=blue] run gamemode survival @s
execute as @a if entity @s[team=green] run gamemode survival @s
execute as @a if entity @s[team=yellow] run gamemode survival @s


effect clear @a
effect give @a night_vision infinite 0 true
function te:map/heal
