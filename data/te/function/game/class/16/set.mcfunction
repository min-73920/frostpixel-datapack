#各クラスごとの初期設定
scoreboard players set @s melee_eph 10
scoreboard players set @s bow_eph 10
scoreboard players set @s eps 3
scoreboard players set @s charge 0
scoreboard players set @s max_rc_energy 100
scoreboard players set @s skill_ct 0

scoreboard players set @s passive_ct 0
scoreboard players set @s passive2_ct 0
scoreboard players set @s passive_count 0

scoreboard players reset @s shovel_rc

# item 配る
item replace entity @s hotbar.0 with minecraft:diamond_shovel[attribute_modifiers=[{id:"787a9194-ebc9-446a-ac59-8be24256866c",type:"attack_damage",amount:4.5,operation:"add_value",slot:"mainhand"}],unbreakable={},enchantment_glint_override=true,tooltip_display={hidden_components:["attribute_modifiers","weapon"]},lore=[{"color":"gray","italic":false,"text":" "},{"color":"gray","italic":false,"text":"When in Main Hand:"},{"color":"dark_green","italic":false,"text":"6.5 Attack Damage"}],enchantments={sharpness:2,efficiency:2},minecraft:consumable={nutrition:0,can_always_eat:1b,consume_seconds:2147483647f,saturation:0,animation:"toot_horn"}] 1
item replace entity @s container.33 with minecraft:iron_sword[minecraft:consumable={nutrition:0,can_always_eat:1b,consume_seconds:2147483647f,saturation:0,animation:block},unbreakable={},enchantment_glint_override=true] 1

item replace entity @s hotbar.1 with bow[piercing_weapon={min_reach:2147483647,max_reach:2147483647,dismounts:false},swing_animation={type:whack,duration:5},enchantments={"lc":1},attack_range={min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0},unbreakable={}]
item replace entity @s armor.head with golden_helmet[unbreakable={},enchantments={protection:1}]
item replace entity @s armor.chest with iron_chestplate[unbreakable={}]
item replace entity @s armor.legs with diamond_leggings[unbreakable={},enchantments={protection:3}]
item replace entity @s armor.feet with iron_boots[unbreakable={}]
item replace entity @s hotbar.4 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},repair_cost=16,max_stack_size=2,potion_contents={custom_color:16711680},custom_name={"color":"red","italic":false,"text":"Instant Health 8❤"}] 2

item replace entity @s hotbar.7 with apple[enchantment_glint_override=true,custom_name={"color":"yellow","italic":false,"text":"Junk Apple"},lore=[{"color":"green","italic":false,"text":"再生効果 II (00:05s)"},{"color":"gray","italic":false,"text":"Molemanのみ効果が発動する。"}],food={nutrition:4,saturation:4,can_always_eat:true},rarity="epic"] 20
item replace entity @s container.34 with pumpkin_pie[custom_name={"color":"yellow","italic":false,"text":"Pumpkin Pie"},lore=[{"color":"yellow","italic":false,"text":"Energy +12"},{"color":"gray","italic":false,"text":"Molemanのみ効果が発動する。"}],food={nutrition:4,saturation:4,can_always_eat:true},rarity="epic"] 45
item replace entity @s container.35 with cookie[custom_name={"color":"yellow","italic":false,"text":"Cookie"},lore=[{"color":"yellow","italic":false,"text":"Energy +3"},{"color":"gray","italic":false,"text":"Molemanのみ効果が発動する。"}],food={nutrition:4,saturation:4,can_always_eat:true},rarity="epic",max_stack_size=99] 99

item replace entity @s hotbar.8 with dirt[max_stack_size=99] 99
item replace entity @s container.9 with dirt[max_stack_size=99] 99
item replace entity @s container.10 with dirt[max_stack_size=99] 99
item replace entity @s container.11 with dirt[max_stack_size=99] 99
item replace entity @s container.12 with dirt[max_stack_size=99] 99
item replace entity @s container.13 with dirt[max_stack_size=99] 99
item replace entity @s container.14 with dirt[max_stack_size=99] 99
item replace entity @s container.15 with dirt[max_stack_size=99] 99
item replace entity @s container.16 with dirt[max_stack_size=99] 99
item replace entity @s container.17 with dirt[max_stack_size=99] 99
item replace entity @s container.18 with cobblestone[max_stack_size=99] 99
item replace entity @s container.19 with cobblestone[max_stack_size=99] 99
item replace entity @s container.20 with cobblestone[max_stack_size=99] 99
item replace entity @s container.21 with cobblestone[max_stack_size=99] 99
item replace entity @s container.22 with cobblestone[max_stack_size=99] 99
item replace entity @s container.23 with cobblestone[max_stack_size=99] 99
item replace entity @s container.24 with cobblestone[max_stack_size=99] 99
item replace entity @s container.25 with cobblestone[max_stack_size=99] 99
item replace entity @s container.26 with cobblestone[max_stack_size=99] 99
