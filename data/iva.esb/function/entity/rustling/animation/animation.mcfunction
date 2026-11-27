scoreboard players operation #temp iva.esb.entity_id = @s iva.esb.entity_id
execute at @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] run tp @s ~ ~.5 ~ ~ 0

execute if entity @s[tag=!iva.esb.animation_playing,tag=!iva.esb.without_resin_ball] if entity @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id,predicate=!iva.esb:entity_speed_0] run data modify entity @s item.components."minecraft:custom_model_data" set value {strings:["walk"]}
execute if entity @s[tag=!iva.esb.animation_playing,tag=!iva.esb.without_resin_ball] if entity @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id,predicate=iva.esb:entity_speed_0] run data modify entity @s item.components."minecraft:custom_model_data" set value {}
execute if entity @s[tag=iva.esb.without_resin_ball] at @s unless entity @e[distance=..64,type=armor_stand,tag=iva.esb.entity.resin_ball] run tag @s remove iva.esb.without_resin_ball
execute if entity @s[tag=!iva.esb.animation_playing,tag=iva.esb.without_resin_ball] if entity @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id,predicate=!iva.esb:entity_speed_0] run data modify entity @s item.components."minecraft:custom_model_data" set value {strings:["without_walk"]}
execute if entity @s[tag=!iva.esb.animation_playing,tag=iva.esb.without_resin_ball] if entity @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id,predicate=iva.esb:entity_speed_0] run data modify entity @s item.components."minecraft:custom_model_data" set value {strings:["without"]}

execute unless entity @e[limit=1,distance=..64,type=piglin_brute,tag=iva.esb.entity.rustling,predicate=iva.esb:entity_id] run function iva.esb:entity/rustling/animation/death
execute if entity @s[tag=iva.esb.animation_bite] run function iva.esb:entity/rustling/animation/bite
execute if entity @s[tag=iva.esb.animation_shock_wave] run function iva.esb:entity/rustling/animation/shock_wave
execute if entity @s[tag=iva.esb.animation_drop_ball] run function iva.esb:entity/rustling/animation/drop_ball
execute if entity @s[tag=iva.esb.animation_shoot] run function iva.esb:entity/rustling/animation/shoot
execute if entity @s[tag=iva.esb.animation_jump] run function iva.esb:entity/rustling/animation/jump
execute if entity @s[tag=iva.esb.animation_shoot_long] run function iva.esb:entity/rustling/animation/shoot_long