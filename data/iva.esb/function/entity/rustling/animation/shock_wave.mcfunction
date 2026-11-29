scoreboard players add @s iva.esb.entity_animation 1
execute if score @s iva.esb.entity_animation matches 1 run tag @s add iva.esb.animation_playing
execute if score @s iva.esb.entity_animation matches 1 run tag @s add iva.esb.animation_shock_wave
execute if score @s iva.esb.entity_animation matches 1 run data modify entity @s item.components."minecraft:custom_model_data" set value {strings:["shock_wave"]}
execute if score @s iva.esb.entity_animation matches 1 store result entity @s item.components."minecraft:potion_contents".custom_color int 1 run scoreboard players operation #gametime iva.esb.entity_animation %= #30 iva.esb.const

execute if score @s iva.esb.entity_animation matches 1 run effect give @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] slowness 1 20 true
execute if score @s iva.esb.entity_animation matches 1 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id,tag=iva.esb.entity_boss_phase2] run function iva.esb:api/rotation_motion {scale_x:.18, scale_y:0, scale_z:.18}
execute if score @s iva.esb.entity_animation matches 1 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id,tag=iva.esb.entity_boss_phase2] run data modify entity @s Motion[1] set value .7
execute if score @s iva.esb.entity_animation matches 23 at @s positioned ^ ^ ^1.5 run playsound minecraft:block.resin.fall hostile @a ~ ~ ~ 1 .8
execute if score @s iva.esb.entity_animation matches 23 at @s positioned ^ ^ ^1.5 run function iva.esb:entity/copper_golem/attack/shock_wave/run

execute if score @s iva.esb.entity_animation matches 29.. run tag @s remove iva.esb.animation_playing
execute if score @s iva.esb.entity_animation matches 29.. run tag @s remove iva.esb.animation_shock_wave
execute if score @s iva.esb.entity_animation matches 29.. run scoreboard players reset @s iva.esb.entity_animation