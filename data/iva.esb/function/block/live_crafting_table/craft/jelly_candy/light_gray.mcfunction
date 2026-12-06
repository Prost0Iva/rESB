scoreboard players operation #temp iva.esb.block_crafter_id = @s iva.esb.block_crafter_id

execute if items block ~ ~ ~ container.15 jigsaw[custom_data={iva.esb.empty_slot:1b}] run item replace block ~ ~ ~ container.15 with jigsaw[item_model="iva.esb:jelly_candy",custom_model_data={strings:["light_gray"]},item_name={translate:"iva.esb:item.light_gray_jelly_candy"},rarity=common,custom_data={iva.esb.item:"light_gray_jelly_candy",iva.esb.craft_result:1b,iva.esb.crafter_id:0},food={nutrition:1,saturation:0,can_always_eat:1b},consumable={consume_seconds:.6}] 4
execute if items block ~ ~ ~ container.15 *[custom_data~{"iva.esb.craft_result":1b}] store result block ~ ~ ~ Items[{Slot:15b}].components."minecraft:custom_data"."iva.esb.crafter_id" int 1 run scoreboard players get @s iva.esb.block_crafter_id

execute as @a[distance=..64,predicate=iva.esb:player_has_craft_result] run function iva.esb:block/live_crafting_table/item_buffer

execute if entity @a[distance=..64,predicate=iva.esb:crafter_id] run function iva.esb:block/live_crafting_table/count_-1

scoreboard players reset @a[distance=..64] iva.esb.block_crafter_id
