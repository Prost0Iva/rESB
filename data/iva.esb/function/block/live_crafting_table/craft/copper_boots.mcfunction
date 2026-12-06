scoreboard players operation #temp iva.esb.block_crafter_id = @s iva.esb.block_crafter_id

execute if items block ~ ~ ~ container.15 jigsaw[custom_data={iva.esb.empty_slot:1b}] run item replace block ~ ~ ~ container.15 with copper_boots[item_model="iva.esb:copper_boots",item_name={translate:"iva.esb:item.copper_boots"},rarity=uncommon,custom_data={iva.esb.item:"copper_boots",iva.esb.craft_result:1b,iva.esb.crafter_id:0},tooltip_style="iva.esb:uncommon",attribute_modifiers=[{type:armor,id:"iva.esb:item.copper_boots",amount:1,operation:add_value,slot:feet}],equippable={asset_id:"iva.esb:copper",slot:feet,equip_sound:{sound_id:"minecraft:item.armor.equip_copper"}}]
execute if items block ~ ~ ~ container.15 *[custom_data~{"iva.esb.craft_result":1b}] store result block ~ ~ ~ Items[{Slot:15b}].components."minecraft:custom_data"."iva.esb.crafter_id" int 1 run scoreboard players get @s iva.esb.block_crafter_id

execute as @a[distance=..64,predicate=iva.esb:player_has_craft_result] run function iva.esb:block/live_crafting_table/item_buffer

execute if entity @a[distance=..64,predicate=iva.esb:crafter_id] run function iva.esb:block/live_crafting_table/count_-1

scoreboard players reset @a[distance=..64] iva.esb.block_crafter_id
