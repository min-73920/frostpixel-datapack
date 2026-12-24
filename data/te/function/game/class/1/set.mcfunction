#各クラスごとの初期設定
scoreboard players set @s melee_eph 10
scoreboard players set @s bow_eph 10
scoreboard players set @s eps 0
scoreboard players set @s charge 0
scoreboard players set @s max_rc_energy 100
scoreboard players set @s skill_ct 40

scoreboard players set @s passive_ct 0
scoreboard players set @s passive2_ct 0


# item 配る
item replace entity @s hotbar.0 with minecraft:iron_sword[minecraft:consumable={nutrition:0,can_always_eat:1b,consume_seconds:2147483647f,saturation:0,animation:block},unbreakable={},enchantment_glint_override=true] 1
item replace entity @s hotbar.1 with bow[piercing_weapon={min_reach:2147483647,max_reach:2147483647,dismounts:false},swing_animation={type:whack,duration:5},enchantments={"lc":1},attack_range={min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0},unbreakable={}]
item replace entity @s armor.head with iron_helmet[unbreakable={}]
item replace entity @s armor.chest with iron_chestplate[unbreakable={}]
item replace entity @s armor.legs with iron_leggings[unbreakable={}]
item replace entity @s armor.feet with diamond_boots[unbreakable={},enchantments={protection:3,depth_strider:2}]
item replace entity @s hotbar.4 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},repair_cost=12,max_stack_size=3,potion_contents={custom_color:16711680},custom_name={"color":"red","italic":false,"text":"Instant Health 6❤"}] 3
item replace entity @s container.32 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},max_stack_size=2,potion_contents={custom_color:61183,custom_effects:[{id:"minecraft:speed",amplifier:1,duration:300}]},custom_name={"color":"blue","italic":false,"text":"Speed II"}] 1
item replace entity @s hotbar.7 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},max_stack_size=99,potion_contents={custom_color:255,custom_effects:[{id:"minecraft:absorption",amplifier:1,duration:1200}]},custom_name={"color":"gold","italic":false,"text":"Absorption II"},rarity="epic"] 9 
