scoreboard players add @s iva.esb.entity_animation 1
execute if score @s iva.esb.entity_animation matches 1 run tag @s add iva.esb.animation_playing
execute if score @s iva.esb.entity_animation matches 1 run tag @s add iva.esb.animation_jump
execute if score @s iva.esb.entity_animation matches 1 run data modify entity @s item.components."minecraft:custom_model_data" set value {strings:["jump"]}
execute if score @s iva.esb.entity_animation matches 1 store result entity @s item.components."minecraft:potion_contents".custom_color int 1 run scoreboard players operation #gametime iva.esb.entity_animation %= #38 iva.esb.const

execute if score @s iva.esb.entity_animation matches 1 run effect give @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] slowness 1 20 true
execute if score @s iva.esb.entity_animation matches 13 at @s run playsound minecraft:entity.slime.squish hostile @a ~ ~ ~ 1 1.5
execute if score @s iva.esb.entity_animation matches 13 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] run function iva.esb:api/rotation_motion {scale_x:.18, scale_y:0, scale_z:.18}
execute if score @s iva.esb.entity_animation matches 13 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] run data modify entity @s Motion[1] set value .7
execute if score @s iva.esb.entity_animation matches 33 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id,tag=iva.esb.entity_boss_phase2] at @s run function iva.esb:entity/rustling/attack/resin_clot/run_jump
execute if score @s iva.esb.entity_animation matches 34 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id,tag=iva.esb.entity_boss_phase2] at @s run function iva.esb:entity/rustling/attack/resin_clot/run_jump
execute if score @s iva.esb.entity_animation matches 35 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id,tag=iva.esb.entity_boss_phase2] at @s run function iva.esb:entity/rustling/attack/resin_clot/run_jump
execute if score @s iva.esb.entity_animation matches 36 as @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id,tag=iva.esb.entity_boss_phase2] at @s run function iva.esb:entity/rustling/attack/resin_clot/run_jump
execute if score @s iva.esb.entity_animation matches 35 at @s run playsound minecraft:entity.slime.squish hostile @a ~ ~ ~ 1 .6
execute if score @s iva.esb.entity_animation matches 35 at @s run function iva.esb:entity/copper_golem/attack/shock_wave/run

execute if score @s iva.esb.entity_animation matches 37.. run tag @s remove iva.esb.animation_playing
execute if score @s iva.esb.entity_animation matches 37.. run tag @s remove iva.esb.animation_jump
execute if score @s iva.esb.entity_animation matches 37.. run scoreboard players reset @s iva.esb.entity_animation