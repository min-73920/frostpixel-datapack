#各クラスごとの初期設定
scoreboard players set @s melee_eph 12
scoreboard players set @s bow_eph 12
scoreboard players set @s eps 0
scoreboard players set @s charge 0
scoreboard players set @s max_rc_energy 100
scoreboard players set @s skill_ct 0

scoreboard players set @s passive_ct 400
scoreboard players set @s passive2_ct 700
scoreboard players set @s passive2_count 1


# item 配る
item replace entity @s hotbar.0 with minecraft:iron_sword[custom_name={"color":"gold","italic":false,"text":"Cutlass"},minecraft:consumable={nutrition:0,can_always_eat:1b,consume_seconds:2147483647f,saturation:0,animation:block},unbreakable={},enchantment_glint_override=true] 1
item replace entity @s hotbar.1 with bow[piercing_weapon={min_reach:2147483647,max_reach:2147483647,dismounts:false},swing_animation={type:whack,duration:5},enchantments={"lc":1},attack_range={min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0},unbreakable={}]
item replace entity @s armor.head with diamond_helmet[unbreakable={},enchantments={protection:1}]
item replace entity @s armor.chest with iron_chestplate[unbreakable={}]
item replace entity @s armor.legs with iron_leggings[unbreakable={}]
item replace entity @s armor.feet with diamond_boots[unbreakable={},enchantments={protection:1}]
item replace entity @s hotbar.4 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},repair_cost=12,max_stack_size=3,potion_contents={custom_color:16711680},custom_name={"color":"red","italic":false,"text":"Instant Health 6❤"}] 3
item replace entity @s hotbar.4 with potion[enchantment_glint_override=true,unbreakable={},custom_data={potion:1},max_stack_size=2,custom_name={"color":"red","italic":false,"text":"Rum"},potion_contents={custom_color:16288716,custom_effects:[{id:"minecraft:regeneration",amplifier:2,duration:180,show_particles:0b},{id:"minecraft:absorption",amplifier:0,duration:180,show_particles:0b}]}] 2
item replace entity @s container.26 with air

function te:game/class/20/give_item
function te:game/class/20/give_item
function te:game/class/20/give_item
function te:game/class/20/give_item
function te:game/class/20/give_item
