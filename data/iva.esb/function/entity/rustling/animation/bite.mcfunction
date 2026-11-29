scoreboard players add @s iva.esb.entity_animation 1
execute if score @s iva.esb.entity_animation matches 1 run tag @s add iva.esb.animation_playing
execute if score @s iva.esb.entity_animation matches 1 run tag @s add iva.esb.animation_bite
execute if score @s iva.esb.entity_animation matches 1 if entity @s[tag=!iva.esb.without_resin_ball] run data modify entity @s item.components."minecraft:custom_model_data" set value {strings:["bite"]}
execute if score @s iva.esb.entity_animation matches 1 if entity @s[tag=iva.esb.without_resin_ball] run data modify entity @s item.components."minecraft:custom_model_data" set value {strings:["without_bite"]}
execute if score @s iva.esb.entity_animation matches 1 store result entity @s item.components."minecraft:potion_contents".custom_color int 1 run scoreboard players operation #gametime iva.esb.entity_animation %= #25 iva.esb.const

execute if score @s iva.esb.entity_animation matches 1 run effect give @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] slowness 1 20 true
execute if score @s iva.esb.entity_animation matches 1 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id,tag=iva.esb.entity_boss_phase3] run function iva.esb:api/rotation_motion {scale_x:.12, scale_y:0, scale_z:.12}
execute if score @s iva.esb.entity_animation matches 1 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id,tag=iva.esb.entity_boss_phase3] run data modify entity @s Motion[1] set value .12
execute if score @s iva.esb.entity_animation matches 9 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id,tag=iva.esb.entity_boss_phase3] run function iva.esb:api/rotation_motion {scale_x:.12, scale_y:0, scale_z:.12}
execute if score @s iva.esb.entity_animation matches 9 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id,tag=iva.esb.entity_boss_phase3] run data modify entity @s Motion[1] set value .12
execute if score @s iva.esb.entity_animation matches 8 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s run playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1 1.2
execute if score @s iva.esb.entity_animation matches 8 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s positioned ^-.6 ^.6 ^2 run particle minecraft:sweep_attack
execute if score @s iva.esb.entity_animation matches 8 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s positioned ^-.6 ^.6 ^2 as @e[type=!#iva.esb:no_mob,tag=!iva.esb.entity.rustling_day,distance=..1] run damage @s 10 minecraft:mob_attack
execute if score @s iva.esb.entity_animation matches 15 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s run playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1 1.2
execute if score @s iva.esb.entity_animation matches 15 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s positioned ^.6 ^.6 ^2 run particle minecraft:sweep_attack
execute if score @s iva.esb.entity_animation matches 15 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] at @s positioned ^.6 ^.6 ^2 as @e[type=!#iva.esb:no_mob,tag=!iva.esb.entity.rustling_day,distance=..1] run damage @s 10 minecraft:mob_attack

execute if score @s iva.esb.entity_animation matches 19.. run tag @s remove iva.esb.animation_playing
execute if score @s iva.esb.entity_animation matches 19.. run tag @s remove iva.esb.animation_bite
execute if score @s iva.esb.entity_animation matches 19.. run scoreboard players reset @s iva.esb.entity_animation