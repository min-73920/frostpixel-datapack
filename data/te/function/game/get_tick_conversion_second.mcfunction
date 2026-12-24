# temp temporary scoreに入れた値を秒数に変換する そして残り秒数は切り上げ (残り30tickの時 2秒と表示する, 5tickの時 1秒と表示する)
scoreboard players add #temp temporary 20
scoreboard players operation #temp temporary /= #20 temporary
