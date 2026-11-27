scoreboard players add @s iva.esb.entity_animation 1
execute if score @s iva.esb.entity_animation matches 1 run tag @s add iva.esb.animation_playing
execute if score @s iva.esb.entity_animation matches 1 run tag @s add iva.esb.animation_shoot_long
execute if score @s iva.esb.entity_animation matches 1 run data modify entity @s item.components."minecraft:custom_model_data" set value {strings:["shoot_2"]}
execute if score @s iva.esb.entity_animation matches 1 store result entity @s item.components."minecraft:potion_contents".custom_color int 1 run scoreboard players operation #gametime iva.esb.entity_animation %= #45 iva.esb.const

execute if score @s iva.esb.entity_animation matches 1 run effect give @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] slowness 1 20 true
execute if score @s iva.esb.entity_animation matches 15 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] run rotate @s ~ 40
execute if score @s iva.esb.entity_animation matches 15 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s anchored eyes positioned ^ ^ ^1 run function iva.esb:entity/rustling/attack/resin_clot/run_long

execute if score @s iva.esb.entity_animation matches 18 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] run rotate @s ~ 30
execute if score @s iva.esb.entity_animation matches 18 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s anchored eyes positioned ^ ^ ^1 run function iva.esb:entity/rustling/attack/resin_clot/run_long

execute if score @s iva.esb.entity_animation matches 22 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] run rotate @s ~ 20
execute if score @s iva.esb.entity_animation matches 22 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s anchored eyes positioned ^ ^ ^1 run function iva.esb:entity/rustling/attack/resin_clot/run_long

execute if score @s iva.esb.entity_animation matches 25 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] run rotate @s ~ 10
execute if score @s iva.esb.entity_animation matches 25 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s anchored eyes positioned ^ ^ ^1 run function iva.esb:entity/rustling/attack/resin_clot/run_long

execute if score @s iva.esb.entity_animation matches 28 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] run rotate @s ~ 0
execute if score @s iva.esb.entity_animation matches 28 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s anchored eyes positioned ^ ^ ^1 run function iva.esb:entity/rustling/attack/resin_clot/run_long

execute if score @s iva.esb.entity_animation matches 31 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] run rotate @s ~ -10
execute if score @s iva.esb.entity_animation matches 31 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s anchored eyes positioned ^ ^ ^1 run function iva.esb:entity/rustling/attack/resin_clot/run_long

execute if score @s iva.esb.entity_animation matches 33 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] run rotate @s ~ -20
execute if score @s iva.esb.entity_animation matches 33 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s anchored eyes positioned ^ ^ ^1 run function iva.esb:entity/rustling/attack/resin_clot/run_long

execute if score @s iva.esb.entity_animation matches 36 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] run rotate @s ~ -30
execute if score @s iva.esb.entity_animation matches 36 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s anchored eyes positioned ^ ^ ^1 run function iva.esb:entity/rustling/attack/resin_clot/run_long

execute if score @s iva.esb.entity_animation matches 39 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] run rotate @s ~ -40
execute if score @s iva.esb.entity_animation matches 39 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s anchored eyes positioned ^ ^ ^1 run function iva.esb:entity/rustling/attack/resin_clot/run_long

execute if score @s iva.esb.entity_animation matches 44.. run tag @s remove iva.esb.animation_playing
execute if score @s iva.esb.entity_animation matches 44.. run tag @s remove iva.esb.animation_shoot_long
execute if score @s iva.esb.entity_animation matches 44.. run scoreboard players reset @s iva.esb.entity_animation