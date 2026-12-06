scoreboard players operation #temp iva.esb.block_crafter_id = @s iva.esb.block_crafter_id

execute if items block ~ ~ ~ container.15 jigsaw[custom_data={iva.esb.empty_slot:1b}] run item replace block ~ ~ ~ container.15 with turtle_helmet[item_model="iva.esb:ice_diver",item_name={translate:"iva.esb:item.ice_diver"},rarity=uncommon,custom_data={iva.esb.item:"ice_diver",iva.esb.craft_result:1b,iva.esb.crafter_id:0},tooltip_style="iva.esb:uncommon",max_damage=411,attribute_modifiers=[{type:armor,id:"iva.esb:item.ice_diver",amount:3,operation:add_value,slot:head},{"type":"armor_toughness","id":"iva.esb:item.ice_diver","amount":2,"operation":"add_value","slot":"head"}],equippable={asset_id:"iva.esb:ice_diver",slot:head,equip_sound:{sound_id:"minecraft:item.armor.equip_turtle"}},repairable={items:blue_ice}]
execute if items block ~ ~ ~ container.15 *[custom_data~{"iva.esb.craft_result":1b}] store result block ~ ~ ~ Items[{Slot:15b}].components."minecraft:custom_data"."iva.esb.crafter_id" int 1 run scoreboard players get @s iva.esb.block_crafter_id

execute as @a[distance=..64,predicate=iva.esb:player_has_craft_result] run function iva.esb:block/live_crafting_table/item_buffer

execute if entity @a[distance=..64,predicate=iva.esb:crafter_id] run function iva.esb:block/live_crafting_table/count_-1

scoreboard players reset @a[distance=..64] iva.esb.block_crafter_id
