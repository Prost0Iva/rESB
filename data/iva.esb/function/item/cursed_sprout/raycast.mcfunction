execute unless score #cursed_sprout_check iva.esb.raycast matches 0.. run scoreboard players set #cursed_sprout_check iva.esb.raycast 5
execute if score #cursed_sprout_check iva.esb.raycast matches 1.. run tag @s add iva.esb.cursed_sprout_check

#particle block_marker{block_state:{id:barrier}}
execute if block ~ ~ ~ creaking_heart run clear @s jigsaw[custom_data~{iva.esb.item:"cursed_sprout"}] 1
execute if block ~ ~ ~ creaking_heart run function iva.esb:entity/rustling/summon
execute if block ~ ~ ~ creaking_heart run scoreboard players set #cursed_sprout_check iva.esb.raycast -1
execute if block ~ ~ ~ creaking_heart run setblock ~ ~ ~ air destroy

execute if score #cursed_sprout_check iva.esb.raycast matches ..0 run tag @s remove iva.esb.cursed_sprout_check
execute if score #cursed_sprout_check iva.esb.raycast matches 0.. run scoreboard players remove #cursed_sprout_check iva.esb.raycast 1
execute if score #cursed_sprout_check iva.esb.raycast matches 0.. positioned ^ ^ ^1 run function iva.esb:item/cursed_sprout/raycast