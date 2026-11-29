scoreboard players add @s iva.esb.entity_lifetime 1
execute at @s run rotate @s facing entity @n[type=!#iva.esb:no_mob,tag=!iva.esb.entity.rustling,distance=..32]
execute if entity @s[nbt={OnGround:1b}] run function iva.esb:api/rotation_motion {scale_x:.18, scale_y:0, scale_z:.18}
execute if entity @s[nbt={OnGround:1b}] run data modify entity @s Motion[1] set value .75
execute if entity @s[nbt={OnGround:1b}] at @s run playsound minecraft:block.resin.fall hostile @a ~ ~ ~ 1 .8
execute if entity @s[nbt={OnGround:1b}] at @s run function iva.esb:entity/copper_golem/attack/shock_wave/run
execute if entity @s[tag=!iva.esb.resin_ball_long] if score @s iva.esb.entity_lifetime matches 120.. run kill
execute if entity @s[tag=iva.esb.resin_ball_long] if score @s iva.esb.entity_lifetime matches 220.. run kill