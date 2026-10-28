execute as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run data merge entity @s {Invisible:1b}
execute as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run tp @s ~ ~ ~
