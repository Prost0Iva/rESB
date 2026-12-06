function iva.esb:world/world
execute as @e[tag=iva.esb.boss] run function iva.esb:entity/bossbar

schedule function iva.esb:slow_tick 10t replace