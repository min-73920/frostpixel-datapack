#各クラスごとの初期設定
scoreboard players set @s melee_eph 6
scoreboard players set @s bow_eph 6
scoreboard players set @s eps 0
scoreboard players set @s charge 0
scoreboard players set @s max_rc_energy 30
scoreboard players set @s skill_ct 0

scoreboard players set @s passive_ct 0
scoreboard players set @s passive2_ct 0
scoreboard players set @s class_temporary_0 0
scoreboard players set @s class_temporary_1 0


# item 配る
item replace entity @s hotbar.0 with minecraft:iron_sword[minecraft:consumable={nutrition:0,can_always_eat:1b,consume_seconds:2147483647f,saturation:0,animation:block},unbreakable={},enchantment_glint_override=true] 1
item replace entity @s hotbar.1 with bow[piercing_weapon={min_reach:2147483647,max_reach:2147483647,dismounts:false},swing_animation={type:whack,duration:5},enchantments={"lc":1},attack_range={min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0},unbreakable={}]
item replace entity @s armor.head with iron_helmet[unbreakable={}]
item replace entity @s armor.chest with iron_chestplate[unbreakable={}]
item replace entity @s armor.legs with iron_leggings[unbreakable={}]
item replace entity @s armor.feet with netherite_boots[unbreakable={},enchantments={feather_falling:2,binding_curse:1},attribute_modifiers=[{id:"41a2a5cf-3bac-41f6-b8e6-a8f4f67cadb1",type:"attack_damage",amount:-0.5,operation:"add_value",slot:"feet"},{id:"c0902d0a-fd3d-420e-9db4-3913c63f44f1",type:"armor",amount:3,operation:"add_value",slot:"feet"},{id:"8a926e38-734a-4d19-aa59-f757f034b873",type:"armor_toughness",amount:2,operation:"add_value",slot:"feet"}]]
item replace entity @s hotbar.4 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},repair_cost=16,max_stack_size=2,potion_contents={custom_color:16711680},custom_name={"color":"red","italic":false,"text":"Instant Health 8❤"}] 2
item replace entity @s container.32 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},max_stack_size=2,potion_contents={custom_color:61183,custom_effects:[{id:"minecraft:speed",amplifier:1,duration:300}]},custom_name={"color":"blue","italic":false,"text":"Speed II"}] 2
item replace entity @s container.7 with potion[potion_contents={custom_effects:[{id:"minecraft:regeneration",amplifier:0,duration:200,show_particles:0b}]},item_model="milk_bucket",rarity="epic",max_stack_size=99,custom_name={"bold":true,"color":"white","italic":false,"text":"Goat Milk"}] 5
