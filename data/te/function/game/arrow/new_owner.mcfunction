#summon armor_stand ~ ~200 ~ {Tags:[killat0,arrow_owner,new],Invisible:1b,Marker:1b,Small:1b}
# block displayだとできないらしい 正しく作ってもon attackerで検知できなかった なのでアマスタにする
#effect give @e[tag=arrow_owner] resistance infinite 4
#tp @n[tag=arrow_owner,tag=new] ~ ~-200 ~
#execute as @e[tag=arrow_owner] run scoreboard players set @s portalcooldown 3
#data modify entity @s Owner set from entity @n[tag=arrow_owner,tag=new] UUID
#scoreboard players operation @n[tag=arrow_owner,tag=new] arrow_owner_uid = @s arrow_owner_uid
#$team join $(team) @n[tag=arrow_owner,tag=new]
#$team join $(team) @s
#execute as @e[team=red,type=arrow] run say aaa
#tag @e[tag=arrow_owner] remove new
