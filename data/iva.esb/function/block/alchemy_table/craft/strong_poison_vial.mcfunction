scoreboard players operation #temp iva.esb.block_crafter_id = @s iva.esb.block_crafter_id

execute if items block ~ ~ ~ container.16 jigsaw[custom_data={iva.esb.empty_slot:1b}] run item replace block ~ ~ ~ container.16 with jigsaw[minecraft:item_model="iva.esb:vial",minecraft:potion_contents={custom_color:6061382},minecraft:max_stack_size=96,minecraft:custom_data={iva.esb.item:"strong_poison_vial",iva.esb.vial:{strong_poison:1},"iva.esb.craft_result":true,iva.esb.crafter_id:0},minecraft:rarity=common,minecraft:item_name={translate:"iva.esb:item.strong_poison_vial"},lore=[{translate:"iva.esb:vial.low_poison",italic:false,color:red},{translate:"iva.esb:vial.low_weakness",italic:false,color:red},{translate:"iva.esb:vial.low_slowness",italic:false,color:red},{translate:"item.modifiers.injector",italic:false,color:gray},{color:dark_green,italic:false,translate:"attribute.modifier.equals.0",with:[" 2",{translate:"attribute.name.alchemy_damage"}]}],minecraft:tooltip_display={hidden_components:["minecraft:potion_contents"]}] 16
execute if items block ~ ~ ~ container.16 *[custom_data~{"iva.esb.craft_result":1b}] store result block ~ ~ ~ Items[{Slot:16b}].components."minecraft:custom_data"."iva.esb.crafter_id" int 1 run scoreboard players get @s iva.esb.block_crafter_id

execute as @a[distance=..64,predicate=iva.esb:player_has_craft_result] run function iva.esb:block/alchemy_table/item_buffer

execute if entity @a[distance=..64,predicate=iva.esb:crafter_id] run function iva.esb:block/alchemy_table/count_-16

scoreboard players reset @a[distance=..64] iva.esb.block_crafter_id
