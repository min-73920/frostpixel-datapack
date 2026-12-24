#各クラスごとの初期設定
scoreboard players set @s melee_eph 12
scoreboard players set @s bow_eph 8
scoreboard players set @s eps 1
scoreboard players set @s charge 0
scoreboard players set @s max_rc_energy 100
scoreboard players set @s max_rc_energy2 20
scoreboard players set @s skill_ct 51

scoreboard players set @s passive_ct 0
scoreboard players set @s passive2_ct 0
scoreboard players set @s passive_count 0
scoreboard players set @s frenzied_flames_timer 20
scoreboard players set @s passive2_count 0
scoreboard players set @s eps_start_count 0

# item 配る
item replace entity @s hotbar.0 with minecraft:golden_sword[attribute_modifiers=[{id:"787a9194-ebc9-446a-ac59-8be24256866c",type:"attack_damage",amount:4.5,operation:"add_value",slot:"mainhand"}],enchantments={sharpness:2,fire_aspect:1},minecraft:consumable={nutrition:0,can_always_eat:1b,consume_seconds:2147483647f,saturation:0,animation:block},unbreakable={},enchantment_glint_override=true,tooltip_display={hidden_components:["attribute_modifiers","weapon"]},lore=[{"color":"gray","italic":false,"text":" "},{"color":"gray","italic":false,"text":"When in Main Hand:"},{"color":"dark_green","italic":false,"text":"6.5 Attack Damage"}]] 1
item replace entity @s hotbar.1 with bow[piercing_weapon={min_reach:2147483647,max_reach:2147483647,dismounts:false},swing_animation={type:whack,duration:5},enchantments={"lc":1,power:2},attack_range={min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0},unbreakable={}]
item replace entity @s armor.head with diamond_helmet[unbreakable={},enchantments={protection:1}]
item replace entity @s armor.chest with iron_chestplate[unbreakable={}]
item replace entity @s armor.legs with iron_leggings[unbreakable={}]
item replace entity @s armor.feet with golden_boots[unbreakable={},enchantments={protection:3,feather_falling:2,fire_protection:2}]
item replace entity @s hotbar.4 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},repair_cost=16,max_stack_size=2,potion_contents={custom_color:16711680},custom_name={"color":"red","italic":false,"text":"Instant Health 8❤"}] 2
item replace entity @s container.32 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},max_stack_size=2,potion_contents={custom_color:61183,custom_effects:[{id:"minecraft:speed",amplifier:1,duration:300}]},custom_name={"color":"blue","italic":false,"text":"Speed II"}] 2


