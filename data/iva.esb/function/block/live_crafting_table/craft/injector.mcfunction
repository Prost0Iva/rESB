scoreboard players operation #temp iva.esb.block_crafter_id = @s iva.esb.block_crafter_id

execute if items block ~ ~ ~ container.15 jigsaw[custom_data={iva.esb.empty_slot:1b}] run item replace block ~ ~ ~ container.15 with light_gray_bundle[minecraft:item_model="iva.esb:injector",minecraft:custom_model_data={strings:[""]},minecraft:custom_data={iva.esb.item:"injector",iva.esb.injector:1b,"iva.esb.craft_result":true,iva.esb.crafter_id:0},minecraft:item_name={translate:"iva.esb:item.injector"},minecraft:tooltip_display={hidden_components:["minecraft:bundle_contents","minecraft:attribute_modifiers"]},lore=[{translate:"iva.esb:injector_tooltip",color:gray,italic:false},{text:""},{translate:"item.modifiers.mainhand",italic:false,color:gray},{color:dark_green,italic:false,translate:"attribute.modifier.equals.0",with:[" 0",{translate:"attribute.name.needle_damage"}]},{color:dark_green,italic:false,translate:"attribute.modifier.equals.0",with:[" 1",{translate:"attribute.name.attack_speed"}]}],minecraft:attribute_modifiers=[{type:attack_speed,id:"iva.esb:injector_attack_speed",amount:-3,operation:add_value,slot:mainhand},{type:attack_damage,id:"iva.esb:needle_damage",amount:0,operation:add_value,slot:mainhand}]]
execute if items block ~ ~ ~ container.15 *[custom_data~{"iva.esb.craft_result":1b}] store result block ~ ~ ~ Items[{Slot:15b}].components."minecraft:custom_data"."iva.esb.crafter_id" int 1 run scoreboard players get @s iva.esb.block_crafter_id

execute as @a[distance=..64,predicate=iva.esb:player_has_craft_result] run function iva.esb:block/live_crafting_table/item_buffer

execute if entity @a[distance=..64,predicate=iva.esb:crafter_id] run function iva.esb:block/live_crafting_table/count_-1

scoreboard players reset @a[distance=..64] iva.esb.block_crafter_id
