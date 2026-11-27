execute store result score @s iva.esb.entity_health run data get entity @s Health
execute if score @s iva.esb.entity_health matches ..99 run tag @s add iva.esb.entity_boss_phase2
execute if score @s iva.esb.entity_health matches ..99 run scoreboard players set @s iva.esb.effect.conductivity 20
execute if entity @s[tag=iva.esb.entity.copper_golem_thunder] run scoreboard players set @s iva.esb.effect.conductivity 20