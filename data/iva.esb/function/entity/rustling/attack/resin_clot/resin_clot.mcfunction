scoreboard players add @s iva.esb.entity_lifetime 1
execute at @s run particle dust{color:[0.980, 0.555, 0.00],scale:3} ~ ~ ~ .1 0 .1 0 2
execute at @s run effect give @e[distance=..1.5,type=!#iva.esb:no_mob,tag=!iva.esb.entity.rustling] poison 15 1
execute at @s as @e[distance=..1.5,type=!#iva.esb:no_mob,tag=!iva.esb.entity.rustling] run damage @s 4 iva.esb:magic_physical
execute if score @s iva.esb.entity_lifetime matches 150.. run kill