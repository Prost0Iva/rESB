execute store result score @s iva.esb.entity_health run data get entity @s Health
execute if entity @s[tag=iva.esb.entity.rustling_night] if score @s iva.esb.entity_health matches ..100 run tag @s add iva.esb.entity_boss_phase2
execute if entity @s[tag=iva.esb.entity.rustling_day] if score @s iva.esb.entity_health matches ..225 run tag @s add iva.esb.entity_boss_phase2
execute if entity @s[tag=iva.esb.entity.rustling_day] if score @s iva.esb.entity_health matches ..100 run tag @s add iva.esb.entity_boss_phase3
execute if entity @s[tag=iva.esb.entity.rustling_day,tag=iva.esb.entity_boss_phase3] run effect give @s minecraft:speed 1 0