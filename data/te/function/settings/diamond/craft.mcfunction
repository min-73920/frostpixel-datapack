# dialog連続で開いちゃうから一度しか開かないようにdialog open timer 実行時1回だけカウントが2増える 毎tick1減っていて見ている間は1増えるので+-0
advancement revoke @s only te:consume_diamond
scoreboard players add @s dialog_open_timer 1
execute if score @s dialog_open_timer matches 1.. run return 0
scoreboard players add @s dialog_open_timer 1
execute store result score @s has_diamond run clear @s diamond 0
dialog show @s te:diamond_recipe
