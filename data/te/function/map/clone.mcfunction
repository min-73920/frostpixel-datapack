tellraw @a {"color":"gray","italic":false,"text":"11,257,064ブロックを設置します。"}
# map
clone -461 56 -456 -789 159 -128 -788 1 -89
# 待機所
clone -677 160 -344 -575 186 -242 -675 144 24
tellraw @a {"color":"gray","italic":false,"text":"設置が終了しました。"}
execute as @a at @s run playsound entity.player.levelup master @s ~ ~ ~ 1 2