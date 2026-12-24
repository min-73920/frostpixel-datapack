#各クラスごとの初期設定
scoreboard players set @s melee_eph 10
scoreboard players set @s bow_eph 10
scoreboard players set @s eps 2
scoreboard players set @s charge 0
scoreboard players set @s max_rc_energy 100
scoreboard players set @s skill_ct 0

scoreboard players set @s passive_ct 200
scoreboard players set @s passive2_ct 240
scoreboard players set @s passive_count 0
scoreboard players set @s passive3_count 0
scoreboard players set @s class_temporary_0 0

# item 配る
item replace entity @s hotbar.0 with minecraft:diamond_sword[attribute_modifiers=[{id:"787a9194-ebc9-446a-ac59-8be24256866c",type:"attack_damage",amount:6.25,operation:"add_value",slot:"mainhand"}],minecraft:consumable={nutrition:0,can_always_eat:1b,consume_seconds:2147483647f,saturation:0,animation:block},unbreakable={},enchantment_glint_override=true,tooltip_display={hidden_components:["attribute_modifiers","weapon"]},lore=[{"color":"gray","italic":false,"text":" "},{"color":"gray","italic":false,"text":"When in Main Hand:"},{"color":"dark_green","italic":false,"text":"8.25 Attack Damage"}],enchantments={sharpness:1}] 1
item replace entity @s hotbar.1 with bow[piercing_weapon={min_reach:2147483647,max_reach:2147483647,dismounts:false},swing_animation={type:whack,duration:5},enchantments={"lc":1},attack_range={min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0},unbreakable={}]
item replace entity @s armor.head with iron_helmet[unbreakable={}]
item replace entity @s armor.chest with iron_chestplate[unbreakable={}]
item replace entity @s armor.legs with iron_leggings[unbreakable={}]
item replace entity @s armor.feet with iron_boots[unbreakable={},enchantment_glint_override=true,enchantments={feather_falling:2,projectile_protection:2}]
item replace entity @s hotbar.4 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},max_stack_size=5,custom_name={"color":"red","italic":false,"text":"Assassin Potion"},potion_contents={custom_color:4522241,custom_effects:[{id:"minecraft:regeneration",amplifier:2,duration:120,show_particles:0b},{id:"minecraft:speed",amplifier:1,duration:120,show_particles:0b}]}] 5



item replace entity @s enderchest.1 with air
item replace entity @s enderchest.2 with air
item replace entity @s enderchest.3 with air
item replace entity @s enderchest.4 with air