scoreboard players add $RayIndex SW.Distance 1

# command_along_ray keeps the Weaver as @s and places the command at this sample.
execute as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run tp @s ~ ~ ~
execute as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID store result score $RayX SW.ax run data get entity @s Pos[0] 100
execute as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID store result score $RayY SW.ay run data get entity @s Pos[1] 100
execute as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID store result score $RayZ SW.az run data get entity @s Pos[2] 100

scoreboard players set $SampleBest SW.Distance 2147483647
execute as @a[tag=Supports.Soulweaver.SelectionSampleClosest] if score @s SW.SampleOwner = $Selecting Supports.SW.ID run tag @s remove Supports.Soulweaver.SelectionSampleClosest
execute as @a[tag=Supports.Soulweaver.SelectionCandidate,distance=..4] if score @s SW.SampleOwner = $Selecting Supports.SW.ID run function mrt_supports:soulweaver/selection/close/score-sample
function mrt_supports:soulweaver/selection/close/accept-sample
