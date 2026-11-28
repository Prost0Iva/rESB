execute store result score @s iva.esb.entity_max_health run attribute @s minecraft:max_health get
execute store result score @s iva.esb.entity_health run data get entity @s Health
execute store result score @s iva.esb.entity_health_prcnt run compute default integer {type:"minecraft:div",left:{type:"minecraft:mul",inputs:[{type:"minecraft:score",target:"this",score:"iva.esb.entity_health"},100]},right:{type:"minecraft:score",target:"this",score:"iva.esb.entity_max_health"}}
execute if entity @s[tag=!iva.esb.rustling_mask_rage] if score @s iva.esb.entity_health_prcnt matches ..25 run effect give @s speed 15 0
execute if entity @s[tag=!iva.esb.rustling_mask_rage] if score @s iva.esb.entity_health_prcnt matches ..25 run effect give @s strength 15 0
execute if score @s iva.esb.entity_health_prcnt matches ..25 run tag @s add iva.esb.rustling_mask_rage
execute if score @s iva.esb.entity_health_prcnt matches 26.. run tag @s remove iva.esb.rustling_mask_rage