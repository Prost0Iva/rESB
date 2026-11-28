execute anchored eyes positioned ^-1 ^-.4 ^1.5 run particle minecraft:sweep_attack
execute anchored eyes positioned ^1 ^-.4 ^1.5 run particle minecraft:sweep_attack
execute positioned ^-1 ^-.4 ^1.5 as @e[type=!#iva.esb:no_mob,distance=..1.5] positioned ^1 ^.4 ^-1.5 run damage @s 1 player_attack by @p[distance=..0]
execute positioned ^1 ^-.4 ^1.5 as @e[type=!#iva.esb:no_mob,distance=..1.5] positioned ^-1 ^.4 ^-1.5 run damage @s 1 player_attack by @p[distance=..0]