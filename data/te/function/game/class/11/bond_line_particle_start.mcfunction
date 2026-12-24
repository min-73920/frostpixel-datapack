tp @s ~ ~ ~
execute rotated ~ ~90 run function te:game/class/11/bond_line_particle
execute rotated ~ ~-90 run function te:game/class/11/bond_line_particle
execute rotated ~90 ~ run function te:game/class/11/bond_line_particle
execute rotated ~-90 ~ run function te:game/class/11/bond_line_particle
execute positioned ^ ^ ^01 if entity @a[tag=me,distance=..15] run function te:game/class/11/bond_line_particle_start


