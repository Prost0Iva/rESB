execute unless score @s iva.esb.block_crafter_id matches -2147483648..2147483647 run scoreboard players add #total_id iva.esb.block_crafter_id 1
execute unless score @s iva.esb.block_crafter_id matches -2147483648..2147483647 run scoreboard players operation @s iva.esb.block_crafter_id = #total_id iva.esb.block_crafter_id

execute unless block ~ ~ ~ barrel run function iva.esb:block/live_crafting_table/destroy
execute if block ~ ~-1 ~ hopper run setblock ~ ~-1 ~ air destroy
execute positioned ~.5 ~ ~.5 run function iva.esb:block/live_crafting_table/slots
execute positioned ~.5 ~ ~.5 if block ~ ~ ~ barrel[open=true] run function iva.esb:block/live_crafting_table/craft_list

#give @p glow_item_frame[item_name={translate:"iva.esb:block.live_crafting_table"},item_model="iva.esb:block/live_crafting_table",custom_data={iva.esb.block:"live_crafting_table"},entity_data={id:"glow_item_frame",Invisible:true,Silent:true,Tags:[iva.esb.block.live_crafting_table_placer]}]