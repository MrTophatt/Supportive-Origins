# Keep the reusable sampler hidden after every selection pass.
execute as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run data merge entity @s {Invisible:1b}
function mrt_supports:soulweaver/selection/close/reset-scratch
