scoreboard players operation #temp iva.esb.block_crafter_id = @s iva.esb.block_crafter_id

execute if items block ~ ~ ~ container.15 jigsaw[custom_data={iva.esb.empty_slot:1b}] run item replace block ~ ~ ~ container.15 with copper_chestplate[item_model="iva.esb:copper_chestplate",item_name={translate:"iva.esb:item.copper_chestplate"},rarity=uncommon,custom_data={iva.esb.item:"copper_chestplate",iva.esb.craft_result:1b,iva.esb.crafter_id:0},tooltip_style="iva.esb:uncommon",attribute_modifiers=[{type:armor,id:"iva.esb:item.copper_chestplate",amount:4,operation:add_value,slot:chest}],equippable={asset_id:"iva.esb:copper",slot:chest,equip_sound:{sound_id:"minecraft:item.armor.equip_copper"}}]
execute if items block ~ ~ ~ container.15 *[custom_data~{"iva.esb.craft_result":1b}] store result block ~ ~ ~ Items[{Slot:15b}].components."minecraft:custom_data"."iva.esb.crafter_id" int 1 run scoreboard players get @s iva.esb.block_crafter_id

execute as @a[distance=..64,predicate=iva.esb:player_has_craft_result] run function iva.esb:block/live_crafting_table/item_buffer

execute if entity @a[distance=..64,predicate=iva.esb:crafter_id] run function iva.esb:block/live_crafting_table/count_-1

scoreboard players reset @a[distance=..64] iva.esb.block_crafter_id
