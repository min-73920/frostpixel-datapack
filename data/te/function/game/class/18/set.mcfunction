#各クラスごとの初期設定
scoreboard players set @s melee_eph 13
scoreboard players set @s bow_eph 17
scoreboard players set @s eps 0
scoreboard players set @s charge 0
scoreboard players set @s max_rc_energy 100
scoreboard players set @s max_rc_energy2 60
scoreboard players set @s skill_ct 0

scoreboard players set @s passive_ct 0
scoreboard players set @s passive2_ct 100
scoreboard players set @s passive_count 0


# item 配る
item replace entity @s hotbar.0 with minecraft:iron_sword[attribute_modifiers=[{id:"787a9194-ebc9-446a-ac59-8be24256866c",type:"attack_damage",amount:5.25,operation:"add_value",slot:"mainhand"}],minecraft:consumable={nutrition:0,can_always_eat:1b,consume_seconds:2147483647f,saturation:0,animation:block},unbreakable={},enchantment_glint_override=true,tooltip_display={hidden_components:["attribute_modifiers","weapon"]},lore=[{"color":"gray","italic":false,"text":" "},{"color":"gray","italic":false,"text":"When in Main Hand:"},{"color":"dark_green","italic":false,"text":"7.25 Attack Damage"}],enchantments={sharpness:1}] 1
item replace entity @s hotbar.1 with bow[piercing_weapon={min_reach:2147483647,max_reach:2147483647,dismounts:false},swing_animation={type:whack,duration:5},enchantments={"lc":1,power:1},attack_range={min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0},unbreakable={}]
item replace entity @s armor.head with iron_helmet[unbreakable={}]
item replace entity @s armor.chest with iron_chestplate[unbreakable={}]
item replace entity @s armor.legs with iron_leggings[unbreakable={}]
item replace entity @s armor.feet with diamond_boots[unbreakable={},enchantments={projectile_protection:1,protection:2,feather_falling:2}]
item replace entity @s hotbar.4 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},repair_cost=16,max_stack_size=2,potion_contents={custom_color:16711680},custom_name={"color":"red","italic":false,"text":"Instant Health 8❤"}] 2
item replace entity @s container.32 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},max_stack_size=2,potion_contents={custom_color:61183,custom_effects:[{id:"minecraft:speed",amplifier:1,duration:300}]},custom_name={"color":"blue","italic":false,"text":"Speed II"}] 2
item replace entity @s container.33 with arrow[max_stack_size=99] 99
item replace entity @s container.34 with arrow[max_stack_size=99] 99
item replace entity @s hotbar.7 with splash_potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},max_stack_size=99,potion_contents={custom_color:10481390,custom_effects:[{id:"minecraft:regeneration",amplifier:1,duration:120},{id:"minecraft:speed",amplifier:1,duration:240}]},custom_name={"color":"aqua","italic":false,"text":"speed II, Regeneration II"},rarity="epic"] 6
