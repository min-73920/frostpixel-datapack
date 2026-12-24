execute store result score #temp temporary run random value 1..6

execute if score #temp temporary matches 1 run give @s bow[rarity=epic,custom_name={"color":"dark_aqua","italic":false,"text":"Matey Coconut Bow"},piercing_weapon={min_reach:2147483647,max_reach:2147483647,dismounts:false},swing_animation={type:whack,duration:5},enchantments={"lc":1,"punch":1},attack_range={min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0},unbreakable={}] 1
execute if score #temp temporary matches 2 run give @s bow[rarity=epic,custom_name={"color":"dark_aqua","italic":false,"text":"Matey Coconut Bow"},piercing_weapon={min_reach:2147483647,max_reach:2147483647,dismounts:false},swing_animation={type:whack,duration:5},enchantments={"lc":1,"power":1},attack_range={min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0},unbreakable={}] 1
execute if score #temp temporary matches 3 run give @s cooked_beef
execute if score #temp temporary matches 4 run give @s iron_sword[minecraft:consumable={nutrition:0,can_always_eat:1b,consume_seconds:2147483647f,saturation:0,animation:block},rarity=epic,custom_name={"color":"gold","italic":false,"text":"Matey Rapier"},enchantments={"smite":3}] 1
execute if score #temp temporary matches 5 run give @s iron_sword[minecraft:consumable={nutrition:0,can_always_eat:1b,consume_seconds:2147483647f,saturation:0,animation:block},rarity=epic,custom_name={"color":"gold","italic":false,"text":"Matey Spicy Sword"},lore=[{"color":"gray","italic":false,"text":"6 uses"}],enchantments={"fire_aspect":1},max_damage=6] 1
execute if score #temp temporary matches 6 run give @s iron_leggings[rarity=epic,custom_name={"color":"gold","italic":false,"text":"Matey Trousers"},enchantments={"protection":1,"depth_strider":2}] 1


