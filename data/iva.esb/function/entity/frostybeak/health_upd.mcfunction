execute store result score @s iva.esb.entity_health run data get entity @s Health
execute if entity @s[tag=!iva.esb.entity_boss_phase2] if score @s iva.esb.entity_health matches ..50 at @s run particle snowflake ~ ~ ~ .8 .8 .8 .01 60
execute if entity @s[tag=!iva.esb.entity_boss_phase2] if score @s iva.esb.entity_health matches ..50 at @s run playsound minecraft:entity.skeleton.converted_to_stray hostile @a ~ ~ ~ 1 .6
execute if entity @s[tag=!iva.esb.entity_boss_phase2] if score @s iva.esb.entity_health matches ..50 run tag @s add iva.esb.entity_boss_phase2