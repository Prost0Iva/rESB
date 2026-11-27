execute at @s run function iva.esb:entity/rustling/attack/attack_choose
execute at @s run function iva.esb:entity/rustling/health_upd
#execute at @s run function iva.esb:entity/rustling/sounds

execute at @s unless entity @a[distance=..64] run tp ~ ~-1000 ~
#give @p bee_spawn_egg[item_name={translate:"iva.esb:item.rustling_spawn_egg"},item_model="iva.esb:rustling_spawn_egg",entity_data={id:marker,Tags:[iva.esb.entity.rustling_spawner]}]