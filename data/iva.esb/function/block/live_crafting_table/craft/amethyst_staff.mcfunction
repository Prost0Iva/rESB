scoreboard players operation #temp iva.esb.block_crafter_id = @s iva.esb.block_crafter_id

execute if items block ~ ~ ~ container.15 jigsaw[custom_data={iva.esb.empty_slot:1b}] run item replace block ~ ~ ~ container.15 with minecraft:chain_command_block[custom_data={iva.esb.craft_result:1b,iva.esb.crafter_id:0,iva.esb.usable_item:true,iva.esb.item:"amethyst_staff",iva.esb.magic_attack_speed:25,iva.esb.magic_potential_cost:800},item_model="iva.esb:amethyst_staff",item_name={translate:"iva.esb:item.amethyst_staff"},max_damage=142,repairable={items:"amethyst_shard"},rarity=common,!max_stack_size,damage=0,lore=[{"text":""},{translate:"item.modifiers.magic_potential",color:"gray","italic":false},{color:dark_green,"italic":false,translate:"attribute.modifier.equals.0",with:[" 4",{translate:"attribute.name.magic_damage"}]},{color:dark_green,"italic":false,translate:"attribute.modifier.equals.0",with:[" 1.25",{translate:"attribute.name.magic_speed"}]},{color:dark_green,"italic":false,translate:"attribute.modifier.equals.0",with:[" 80",{translate:"attribute.name.magic_cost"}]}],kinetic_weapon={delay_ticks:5,damage_conditions:{max_duration_ticks:2000000000,min_speed:2000000000},knockback_conditions:{max_duration_ticks:2000000000,min_speed:2000000000},dismount_conditions:{max_duration_ticks:2000000000,min_speed:2000000000},sound:"block.amethyst_block.chime",damage_multiplier:0.0}]
execute if items block ~ ~ ~ container.15 *[custom_data~{"iva.esb.craft_result":1b}] store result block ~ ~ ~ Items[{Slot:15b}].components."minecraft:custom_data"."iva.esb.crafter_id" int 1 run scoreboard players get @s iva.esb.block_crafter_id

execute as @a[distance=..64,predicate=iva.esb:player_has_craft_result] run function iva.esb:block/live_crafting_table/item_buffer

execute if entity @a[distance=..64,predicate=iva.esb:crafter_id] run function iva.esb:block/live_crafting_table/count_-1

scoreboard players reset @a[distance=..64] iva.esb.block_crafter_id
