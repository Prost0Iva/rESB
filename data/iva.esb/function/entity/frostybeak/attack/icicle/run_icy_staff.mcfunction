execute unless score #player_cast_icy_staff iva.esb.raycast matches 0.. run scoreboard players set #player_cast_icy_staff iva.esb.raycast 10
execute if score #player_cast_icy_staff iva.esb.raycast matches 1.. run tag @s add iva.esb.player_cast_icy_staff

#particle block_marker{block_state:{id:barrier}}
execute positioned ~-.5 ~-.5 ~-.5 if entity @e[type=!#iva.esb:no_mob,tag=!iva.esb.player_cast_icy_staff,dx=0] positioned ~.5 ~5.5 ~.5 run function iva.esb:entity/frostybeak/attack/icicle/icy_staff_icicle
execute positioned ~-.5 ~-.5 ~-.5 if entity @e[type=!#iva.esb:no_mob,tag=!iva.esb.player_cast_icy_staff,dx=0] positioned ~.5 ~.5 ~.5 run scoreboard players set #player_cast_icy_staff iva.esb.raycast -1

execute if score #player_cast_icy_staff iva.esb.raycast matches 0 positioned ~ ~5 ~ run function iva.esb:entity/frostybeak/attack/icicle/icy_staff_icicle

execute if score #player_cast_icy_staff iva.esb.raycast matches ..0 run tag @s remove iva.esb.player_cast_icy_staff
execute if score #player_cast_icy_staff iva.esb.raycast matches 0.. run scoreboard players remove #player_cast_icy_staff iva.esb.raycast 1
execute if score #player_cast_icy_staff iva.esb.raycast matches 0.. positioned ^ ^ ^1 run function iva.esb:entity/frostybeak/attack/icicle/run_icy_staff