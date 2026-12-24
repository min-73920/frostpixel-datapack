$execute unless score #max_hp temporary matches ..99 run tellraw @a[tag=this] [{"selector":"@s"},{"color":"gray","italic":false,"text":"に対して "},{"color":"green","text":"$(result) HP"},{"color":"gray","italic":false,"text":"の回復と、"},{"color":"yellow","text":"$(result2) チャージ"},{"color":"gray","italic":false,"text":"の回復を与えました。"}]

$execute if score #max_hp temporary matches ..99 run tellraw @a[tag=this] [{"selector":"@s"},{"color":"gray","italic":false,"text":"に対して "},{"color":"green","text":"0$(result) HP"},{"color":"gray","italic":false,"text":"の回復と、"},{"color":"yellow","text":"$(result2) チャージ"},{"color":"gray","italic":false,"text":"の回復を与えました。"}]


$execute unless score #max_hp temporary matches ..99 run tellraw @s [{"selector":"@a[tag=this]"},{"color":"gray","italic":false,"text":"の"},{"color":"red","bold":true,"text":"Spirit Bond"},{"color":"gray","italic":false,"text":"により "},{"color":"green","text":"$(result) HP"},{"color":"gray","italic":false,"text":"の回復と、"},{"color":"yellow","text":"$(result2) チャージ"},{"color":"gray","italic":false,"text":"の回復を受けました。"}]

$execute if score #max_hp temporary matches ..99 run tellraw @s [{"selector":"@a[tag=this]"},{"color":"gray","italic":false,"text":"の"},{"color":"red","bold":true,"text":"Spirit Bond"},{"color":"gray","italic":false,"text":"により "},{"color":"green","text":"0$(result) HP"},{"color":"gray","italic":false,"text":"の回復と、"},{"color":"yellow","text":"$(result2) チャージ"},{"color":"gray","italic":false,"text":"の回復を受けました。"}]
