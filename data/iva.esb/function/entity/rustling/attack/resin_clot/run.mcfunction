summon armor_stand ~ ~ ~ {Invisible:1b,Tags:["iva.esb.entity.resin_clot"],DisabledSlots:16191}
data modify entity @n[type=armor_stand,tag=iva.esb.entity.resin_clot,distance=...1] Rotation set from entity @s Rotation
execute as @n[type=armor_stand,tag=iva.esb.entity.resin_clot,distance=...1] at @s run function iva.esb:api/rotation_motion_random {scale_x:.16, scale_y:0, scale_z:.16, random_bottom:-15, random_top:15}
data modify entity @n[type=armor_stand,tag=iva.esb.entity.resin_clot,distance=...1] Motion[1] set value .16
playsound minecraft:block.resin.fall hostile @a ~ ~ ~ 1 .6