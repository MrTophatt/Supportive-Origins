# Move the owner's reusable sampler to this command_along_ray sample.
execute as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run tp @s ~ ~ ~
execute as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID store result score $RayX SW.ax run data get entity @s Pos[0] 100
execute as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID store result score $RayY SW.ay run data get entity @s Pos[1] 100
execute as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID store result score $RayZ SW.az run data get entity @s Pos[2] 100

# Find the indicator marker closest to this sample, within the 0.1-block tolerance.
scoreboard players set $SampleBest SW.Distance 2147483647
scoreboard players set $IndicatorSampleLink Supports.SW.LinkID 0
execute as @e[type=minecraft:marker,tag=Supports.Soulweaver.Indicator,tag=Supports.Soulweaver.IndicatorRayCandidate,distance=..0.1] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run function mrt_supports:soulweaver/selection/indicator/score-sample

# Keep the closest marker-to-ray match seen across all samples.
execute if score $SampleBest SW.Distance matches ..100 if score $SampleBest SW.Distance < $Best SW.Distance run function mrt_supports:soulweaver/selection/indicator/accept-sample
