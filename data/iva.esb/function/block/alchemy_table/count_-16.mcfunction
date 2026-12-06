execute as @a[distance=..64,predicate=iva.esb:crafter_id] run item modify entity @s iva.esb:first_craft_result {"type": "minecraft:sequence","functions": ["iva.esb:remove_craft_id","iva.esb:remove_craft_result"]}
item modify block ~ ~ ~ iva.esb:alchemy_table_craft iva.esb:count_-1
item modify block ~ ~ ~ container.13 {"type": "minecraft:set_count","count": -16,"add": true}