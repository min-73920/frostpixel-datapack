#各クラスごとの初期設定
scoreboard players set @s melee_eph 12
scoreboard players set @s bow_eph 12
scoreboard players set @s eps 0
scoreboard players set @s charge 0
scoreboard players set @s max_rc_energy 100
scoreboard players set @s skill_ct 0

scoreboard players set @s passive_ct 0
scoreboard players set @s passive2_ct 200
scoreboard players set @s passive_count 0
scoreboard players reset @s carrot_rc
scoreboard players set @s passive3_count 0

# item 配る
item replace entity @s hotbar.0 with minecraft:iron_sword[minecraft:consumable={nutrition:0,can_always_eat:1b,consume_seconds:2147483647f,saturation:0,animation:block},unbreakable={},enchantment_glint_override=true] 1
item replace entity @s hotbar.1 with bow[piercing_weapon={min_reach:2147483647,max_reach:2147483647,dismounts:false},swing_animation={type:whack,duration:5},enchantments={"lc":1},attack_range={min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0},unbreakable={}]
item replace entity @s armor.head with golden_helmet[unbreakable={},enchantments={protection:2}]
item replace entity @s armor.chest with iron_chestplate[unbreakable={}]
item replace entity @s armor.legs with diamond_leggings[unbreakable={},enchantments={protection:2,projectile_protection:2}]
item replace entity @s armor.feet with iron_boots[unbreakable={}]
item replace entity @s hotbar.4 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},repair_cost=16,max_stack_size=2,potion_contents={custom_color:16711680},custom_name={"color":"red","italic":false,"text":"Instant Health 8❤"}] 2
item replace entity @s container.32 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},max_stack_size=2,potion_contents={custom_color:61183,custom_effects:[{id:"minecraft:speed",amplifier:1,duration:300}]},custom_name={"color":"blue","italic":false,"text":"Speed II"}] 2

item replace entity @s hotbar.7 with carrot_on_a_stick[item_model="minecraft:light_weighted_pressure_plate",custom_name={"bold":false,"color":"gold","italic":false,"text":"Halo"},lore=[{"color":"gray","italic":false,"text":"味方を右クリックすることでhaloを渡す。"}],enchantment_glint_override=true] 1



