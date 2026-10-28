# Keep the reusable owner sampler hidden until this tick finds a valid player.
function mrt_supports:soulweaver/selection/close/reset-scratch
scoreboard players set $RayIndex SW.Distance 0
scoreboard players set $WinnerFound SW.Distance 0
scoreboard players set $SampleBest SW.Distance 2147483647
scoreboard players set $Best SW.Distance 2147483647
execute as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run data merge entity @s {Invisible:1b}
