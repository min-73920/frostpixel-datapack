scoreboard players operation #tempdmg temporary = @s _health
scoreboard players operation #tempdmg temporary -= #100 temporary
scoreboard players operation #tempdmg temporary *= #-1 temporary
scoreboard players operation @s save_small_damage += #tempdmg temporary