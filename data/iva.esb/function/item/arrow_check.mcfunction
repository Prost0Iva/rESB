tag @s add iva.esb.arrow_checked
execute if data entity @s weapon.components."minecraft:custom_data"."iva.esb.bow_damage" run data modify entity @s damage set from entity @s weapon.components."minecraft:custom_data"."iva.esb.bow_damage"

#copper
execute if data entity @s weapon.components."minecraft:custom_data"."iva.esb.bow_copper_arrows" run tag @s add iva.esb.entity.copper_arrow
execute if predicate iva.esb:arrow_effect_check/copper_arrow run tag @s add iva.esb.entity.copper_arrow

#pale bow
#give @p bow[repairable={items:"pale_oak_log"},max_damage=1248,item_model="iva.esb:pale_bow",item_name={translate:"iva.esb:item.pale_bow"},rarity=uncommon,custom_data={iva.esb.item:"pale_bow","iva.esb.bow_damage": 2.6, "iva.esb.bow_resin_arrows":1b},tooltip_style="iva.esb:uncommon",lore=[{"text":""},{translate:"item.modifiers.hand",color:"gray","italic":false},{color:dark_green,"italic":false,translate:"attribute.modifier.equals.0",with:[" 2.6",{translate:"attribute.name.arrow_damage_multiplier"}]}]]
execute if data entity @s weapon.components."minecraft:custom_data"."iva.esb.bow_resin_arrows" run tag @s add iva.esb.entity.resin_arrow