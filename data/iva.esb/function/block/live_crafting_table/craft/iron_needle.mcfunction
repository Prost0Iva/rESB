scoreboard players operation #temp iva.esb.block_crafter_id = @s iva.esb.block_crafter_id

execute if items block ~ ~ ~ container.15 jigsaw[custom_data={iva.esb.empty_slot:1b}] run item replace block ~ ~ ~ container.15 with jigsaw[minecraft:item_model="iva.esb:iron_needle",minecraft:max_stack_size=2,minecraft:custom_data={iva.esb.item:"iron_needle",iva.esb.needle:{damage:2.0,durability:48},"iva.esb.craft_result":true,iva.esb.crafter_id:0},minecraft:rarity=common,minecraft:item_name={translate:"iva.esb:item.iron_needle"},lore=[{text:""},{translate:"item.modifiers.injector",italic:false,color:gray},{color:dark_green,italic:false,translate:"attribute.modifier.equals.0",with:[" 2",{translate:"attribute.name.needle_damage"}]},{color:white,italic:false,translate:"iva.esb:injector_needle_durability",with:["48"]}]]
execute if items block ~ ~ ~ container.15 *[custom_data~{"iva.esb.craft_result":1b}] store result block ~ ~ ~ Items[{Slot:15b}].components."minecraft:custom_data"."iva.esb.crafter_id" int 1 run scoreboard players get @s iva.esb.block_crafter_id

execute as @a[distance=..64,predicate=iva.esb:player_has_craft_result] run function iva.esb:block/live_crafting_table/item_buffer

execute if entity @a[distance=..64,predicate=iva.esb:crafter_id] run function iva.esb:block/live_crafting_table/count_-1

scoreboard players reset @a[distance=..64] iva.esb.block_crafter_id
