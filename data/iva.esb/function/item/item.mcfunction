#injector
execute as @a[predicate=iva.esb:check_item/injector_mainhand] run function iva.esb:item/injector_api/api
execute as @a[scores={iva.esb.injector_attack_reset=1..}] run scoreboard players remove @s iva.esb.injector_attack_reset 1

#copper
execute as @e[type=!#iva.esb:no_mob,predicate=iva.esb:check_item/copper/has_copper] run function iva.esb:item/charged_copper/charged_copper
execute as @e[type=#arrows,tag=iva.esb.entity.copper_arrow] at @s run particle electric_spark
execute as @e[type=!#iva.esb:no_mob,predicate=iva.esb:arrow_effect_check/copper_arrow_hit_entity] run function iva.esb:item/charged_copper/copper_arrow_effect

#ice crystal items
execute as @a at @s if predicate iva.esb:check_item/ice_diver_head anchored eyes positioned ^ ^ ^ unless predicate iva.esb:is_water run function iva.esb:item/ice_diver/ice_diver
execute as @a at @s anchored eyes positioned ^ ^ ^ if score @s iva.esb.fishing_rod_use matches 1.. run function iva.esb:item/frozen_catcher/frozen_catcher

#pale bow
execute as @e[type=#arrows,tag=iva.esb.entity.resin_arrow] at @s run particle dust{color:[0.980, 0.555, 0.00],scale:3}

#giant eyeblossom
#give @p leather_helmet[lore=[{"text":""},{translate:"item.modifiers.head",color:"gray","italic":false},{color:blue,"italic":false,translate:"attribute.modifier.plus.0",with:["2",{translate:"attribute.name.armor"}]},{color:blue,"italic":false,translate:"attribute.modifier.plus.0",with:["200",{translate:"attribute.name.max_magic_potential"}]}],tooltip_display={hidden_components:["minecraft:attribute_modifiers"]},attribute_modifiers=[{"type":"armor","id":"iva.esb:item.giant_eyeblossom","amount":2,"operation":"add_value","slot":"head"}],equippable={slot:head,equip_sound:{sound_id:"minecraft:item.armor.equip_leather"}},repairable={items:"open_eyeblossom"},max_damage=330,item_model="iva.esb:giant_eyeblossom",item_name={translate:"iva.esb:item.giant_eyeblossom"},rarity=uncommon,custom_data={iva.esb.item:"giant_eyeblossom"},tooltip_style="iva.esb:uncommon"]
execute as @a[predicate=iva.esb:check_item/giant_eyeblossom_head] if predicate iva.esb:is_night at @s anchored eyes positioned ^ ^.4 ^ run particle trial_spawner_detection ~ ~ ~ .2 0 .2 .01 1

#giant eyeblossom
#give @p leather_helmet[attribute_modifiers=[{"type":"armor","id":"iva.esb:item.rustling_mask","amount":4,"operation":"add_value","slot":"head"},{"type":"armor_toughness","id":"iva.esb:item.rustling_mask","amount":3,"operation":"add_value","slot":"head"}],equippable={slot:head,equip_sound:{sound_id:"minecraft:item.armor.equip_leather"}},repairable={items:"closed_eyeblossom"},max_damage=495,item_model="iva.esb:rustling_mask",item_name={translate:"iva.esb:item.rustling_mask"},rarity=uncommon,custom_data={iva.esb.item:"rustling_mask"},tooltip_style="iva.esb:uncommon"]
execute as @a[predicate=iva.esb:check_item/rustling_mask_head] run function iva.esb:item/rustling_mask/rustling_mask

#other
execute as @a if score @s iva.esb.fishing_rod_use matches 1.. run scoreboard players reset @s iva.esb.fishing_rod_use
execute as @e[type=#arrows,tag=!iva.esb.arrow_checked] run function iva.esb:item/arrow_check