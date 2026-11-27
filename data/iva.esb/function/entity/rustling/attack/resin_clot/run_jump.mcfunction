summon armor_stand ~ ~ ~ {Invisible:1b,Tags:["iva.esb.entity.resin_clot"],DisabledSlots:16191}
execute as @n[type=armor_stand,tag=iva.esb.entity.resin_clot,distance=...1] store result entity @s Motion[0] float .01 run random value -60..60
execute as @n[type=armor_stand,tag=iva.esb.entity.resin_clot,distance=...1] store result entity @s Motion[1] float .01 run random value 40..60
execute as @n[type=armor_stand,tag=iva.esb.entity.resin_clot,distance=...1] store result entity @s Motion[2] float .01 run random value -60..60