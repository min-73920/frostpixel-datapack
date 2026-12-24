$summon command_block_minecart 0 101 0 {Tags:[tnt_cbm],Command:"function te:explode/1 {uid:$(uid)}"}
$execute at @s positioned ~ ~1000 ~ summon tnt run function te:explode/2 {power:$(power)}
$summon command_block_minecart 0 101 0 {Tags:[tnt_cbm],Command:"function te:explode/3 {uid:$(uid)}"}
$summon command_block_minecart 0 101 0 {Tags:[tnt_cbm],Command:"function te:explode/4 {uid:$(uid)}"}
