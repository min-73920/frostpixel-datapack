#各クラスごとの初期設定
scoreboard players set @s melee_eph 4
scoreboard players set @s bow_eph 8
scoreboard players set @s eps 1
scoreboard players set @s charge 0
scoreboard players set @s max_rc_energy 100
scoreboard players set @s skill_ct 0

scoreboard players set @s passive_ct 80
scoreboard players set @s passive2_ct 400
scoreboard players set @s hunter_pig_ct 0


# item 配る
item replace entity @s hotbar.0 with minecraft:iron_sword[attribute_modifiers=[{id:"787a9194-ebc9-446a-ac59-8be24256866c",type:"attack_damage",amount:5.25,operation:"add_value",slot:"mainhand"}],minecraft:consumable={nutrition:0,can_always_eat:1b,consume_seconds:2147483647f,saturation:0,animation:block},unbreakable={},enchantment_glint_override=true,tooltip_display={hidden_components:["attribute_modifiers","weapon"]},lore=[{"color":"gray","italic":false,"text":" "},{"color":"gray","italic":false,"text":"When in Main Hand:"},{"color":"dark_green","italic":false,"text":"7.25 Attack Damage"}],enchantments={sharpness:1}] 1
item replace entity @s hotbar.1 with bow[piercing_weapon={min_reach:2147483647,max_reach:2147483647,dismounts:false},swing_animation={type:whack,duration:5},enchantments={"lc":1,power:1,infinity:1},attack_range={min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0},unbreakable={}]
item replace entity @s armor.head with diamond_helmet[unbreakable={},enchantments={protection:2,projectile_protection:2}]
item replace entity @s armor.chest with iron_chestplate[unbreakable={}]
item replace entity @s armor.legs with iron_leggings[unbreakable={}]
item replace entity @s armor.feet with iron_boots[unbreakable={},enchantments={protection:2}]
item replace entity @s hotbar.4 with golden_apple[rarity="epic"] 15
item replace entity @s hotbar.7 with carrot_on_a_stick
