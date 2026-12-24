#各クラスごとの初期設定
scoreboard players set @s melee_eph 10
scoreboard players set @s bow_eph 10
scoreboard players set @s eps 0
scoreboard players set @s charge 0
scoreboard players set @s max_rc_energy 100
scoreboard players set @s skill_ct 0

scoreboard players set @s passive_ct 0
scoreboard players set @s passive2_ct 0


# item 配る
item replace entity @s hotbar.0 with minecraft:iron_sword[minecraft:consumable={nutrition:0,can_always_eat:1b,consume_seconds:2147483647f,saturation:0,animation:block},unbreakable={},enchantment_glint_override=true] 1
item replace entity @s hotbar.1 with bow[piercing_weapon={min_reach:2147483647,max_reach:2147483647,dismounts:false},swing_animation={type:whack,duration:5},enchantments={"lc":1},attack_range={min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0},unbreakable={}]
item replace entity @s armor.head with iron_helmet[unbreakable={}]
item replace entity @s armor.chest with diamond_chestplate[unbreakable={},enchantments={protection:2}]
item replace entity @s armor.legs with iron_leggings[unbreakable={}]
item replace entity @s armor.feet with diamond_boots[unbreakable={},enchantments={protection:2}]
item replace entity @s hotbar.4 with potion[potion_contents={custom_color:16753617,custom_effects:[{id:"minecraft:regeneration",amplifier:2,duration:240,show_particles:0b,show_icon:1b,ambient:1b}]},custom_name={"color":"#FFA3D1","text":"Regeneration III (00:12)"}] 2
item replace entity @s hotbar.4 with potion[potion_contents={custom_color:16753617,custom_effects:[{id:"minecraft:regeneration",amplifier:2,duration:240,show_particles:0b,show_icon:1b,ambient:1b}]},custom_name={"italic":false,"color":"#FFA3D1","text":"Regeneration III (00:12)"},max_stack_size=2,enchantment_glint_override=true] 2
item replace entity @s container.32 with splash_potion[potion_contents={custom_color:4408650,custom_effects:[{id:"minecraft:slowness",amplifier:0,duration:140},{id:"minecraft:weakness",amplifier:3,duration:140}]},custom_name={"italic":false,"color":"#858585","text":"Slowness I, Weakness IV (00:07)"},tooltip_display={hide_tooltip:false},max_stack_size=2,enchantment_glint_override=true] 2



item replace entity @s hotbar.8 with oak_planks[max_stack_size=99] 99
item replace entity @s hotbar.7 with oak_planks[max_stack_size=99] 99

item replace entity @s container.9 with oak_planks[max_stack_size=99] 99
item replace entity @s container.10 with oak_planks[max_stack_size=99] 99
item replace entity @s container.11 with oak_planks[max_stack_size=99] 99
item replace entity @s container.12 with oak_planks[max_stack_size=99] 99
item replace entity @s container.13 with oak_planks[max_stack_size=99] 99
item replace entity @s container.14 with oak_planks[max_stack_size=99] 99
item replace entity @s container.15 with oak_planks[max_stack_size=99] 99
item replace entity @s container.16 with oak_planks[max_stack_size=99] 99
item replace entity @s container.17 with oak_planks[max_stack_size=99] 99
item replace entity @s container.18 with oak_planks[max_stack_size=99] 99
item replace entity @s container.19 with oak_planks[max_stack_size=99] 99
item replace entity @s container.20 with oak_planks[max_stack_size=99] 99
item replace entity @s container.21 with oak_planks[max_stack_size=99] 99
item replace entity @s container.22 with oak_planks[max_stack_size=99] 99
item replace entity @s container.23 with oak_planks[max_stack_size=99] 99
item replace entity @s container.24 with oak_planks[max_stack_size=99] 99
item replace entity @s container.25 with oak_planks[max_stack_size=99] 99
item replace entity @s container.26 with oak_planks[max_stack_size=99] 99

