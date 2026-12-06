scoreboard players operation #temp iva.esb.block_crafter_id = @s iva.esb.block_crafter_id

execute if items block ~ ~ ~ container.15 jigsaw[custom_data={iva.esb.empty_slot:1b}] run item replace block ~ ~ ~ container.15 with glow_item_frame[cooking_fuel={burn_time:300,speed_multiplier:"minecraft:cooking/speed_default"},custom_data={"iva.esb.block":"live_spruce_trapdoor","iva.esb.craft_result":true,iva.esb.crafter_id:0},item_name={"translate":"iva.esb:block.live_spruce_trapdoor"},item_model="iva.esb:block/live_spruce",custom_model_data={"strings": ["trapdoor_bottom"]},entity_data={"id":"glow_item_frame", "Invisible":true, "Silent":true, "Tags":["iva.esb.block.live_spruce_trapdoor_placer"]},lore=[{translate:"iva.esb:block.alt_placement",color:gray,italic:false}]] 2
execute if items block ~ ~ ~ container.15 *[custom_data~{"iva.esb.craft_result":1b}] store result block ~ ~ ~ Items[{Slot:15b}].components."minecraft:custom_data"."iva.esb.crafter_id" int 1 run scoreboard players get @s iva.esb.block_crafter_id

execute as @a[distance=..64,predicate=iva.esb:player_has_craft_result] run function iva.esb:block/live_crafting_table/item_buffer

execute if entity @a[distance=..64,predicate=iva.esb:crafter_id] run function iva.esb:block/live_crafting_table/count_-1

scoreboard players reset @a[distance=..64] iva.esb.block_crafter_id
