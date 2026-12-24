# uid と同じamplifierのluck effectの矢にする
$data merge entity @s {item:{components:{"minecraft:potion_contents":{custom_effects:[{amplifier: $(uid), duration: 20, show_icon: 0b, id:"minecraft:luck", show_particles: 0b}]}},count:1, id:"minecraft:tipped_arrow"}}

# 火が付いた矢の場合はhero of the village
scoreboard players set #temp_fire temporary 0
execute store result score #temp_fire temporary run data get entity @s Fire
$execute if score #temp_fire temporary matches 1.. run data merge entity @s {item:{components:{"minecraft:potion_contents":{custom_effects:[{amplifier: $(uid), duration: 20, show_icon: 0b, id:"minecraft:luck", show_particles: 0b},{id:"minecraft:hero_of_the_village",amplifier: 0,duration: 20,show_particles: 0b,show_icon: 0b}]}},count:1, id:"minecraft:tipped_arrow"}}
