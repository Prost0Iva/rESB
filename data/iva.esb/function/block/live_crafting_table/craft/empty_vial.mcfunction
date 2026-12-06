scoreboard players operation #temp iva.esb.block_crafter_id = @s iva.esb.block_crafter_id

execute if items block ~ ~ ~ container.15 jigsaw[custom_data={iva.esb.empty_slot:1b}] run item replace block ~ ~ ~ container.15 with jigsaw[minecraft:item_model="iva.esb:empty_vial",minecraft:max_stack_size=96,minecraft:custom_data={iva.esb.item:"empty_vial",iva.esb.vial:{empty_vial:1},"iva.esb.craft_result":true,iva.esb.crafter_id:0},minecraft:rarity=common,minecraft:item_name={translate:"iva.esb:item.empty_vial"}] 4
execute if items block ~ ~ ~ container.15 *[custom_data~{"iva.esb.craft_result":1b}] store result block ~ ~ ~ Items[{Slot:15b}].components."minecraft:custom_data"."iva.esb.crafter_id" int 1 run scoreboard players get @s iva.esb.block_crafter_id

execute as @a[distance=..64,predicate=iva.esb:player_has_craft_result] run function iva.esb:block/live_crafting_table/item_buffer
#execute as @p[distance=..64,predicate=iva.esb:player_has_craft_result] run item replace entity @n[type=item_display,tag=iva.esb.block.live_crafting_table,distance=..1] contents from entity @s {"type": "minecraft:filtered","slot_source": "iva.esb:player","item_filter": {"predicates": {"minecraft:custom_data": {"iva.esb.craft_result": true}}}}
#execute as @p[distance=..64,predicate=iva.esb:player_has_craft_result] run execute store result score @s iva.esb.block_crafter_id run data get entity @n[type=item_display,tag=iva.esb.block.live_crafting_table,distance=..1] item.components."minecraft:custom_data"."iva.esb.crafter_id"
#execute as @p[distance=..64,predicate=iva.esb:player_has_craft_result] run item replace entity @n[type=item_display,tag=iva.esb.block.live_crafting_table,distance=..1] contents with glow_item_frame[item_model="iva.esb:block/live_crafting_table"]
#execute as @a[distance=..64,predicate=iva.esb:player_has_craft_result] store result score @s iva.esb.block_crafter_id run data get entity @s Inventory[{components:{"minecraft:custom_data":{iva.esb.craft_result:1b}}}].components."minecraft:custom_data"."iva.esb.crafter_id"

execute if entity @a[distance=..64,predicate=iva.esb:crafter_id] run function iva.esb:block/live_crafting_table/count_-1

scoreboard players reset @a[distance=..64] iva.esb.block_crafter_id

#execute if entity @a[distance=..64,predicate=iva.esb:player_has_craft_result] run function iva.esb:block/live_crafting_table/count_-1

#execute as @a[distance=..64,predicate=iva.esb:player_has_craft_result,predicate=!iva.esb:player_has_craft_result_no_quick] run give @s jigsaw[minecraft:item_model="iva.esb:empty_vial",minecraft:max_stack_size=96,minecraft:custom_data={iva.esb.item:"empty_vial",iva.esb.vial:{empty_vial:1},"iva.esb.craft_result":false},minecraft:rarity=common,minecraft:item_name={translate:"iva.esb:item.empty_vial"}] 4
#execute if predicate iva.esb:craft/live_crafting_table/empty_vial if entity @a[distance=..64,predicate=iva.esb:player_has_craft_result,predicate=!iva.esb:player_has_craft_result_no_quick] run function iva.esb:block/live_crafting_table/craft/empty_vial

#execute as @a[distance=..64,predicate=iva.esb:player_has_craft_result,predicate=iva.esb:player_has_craft_result_no_quick] run item modify entity @s iva.esb:player iva.esb:remove_craft_result