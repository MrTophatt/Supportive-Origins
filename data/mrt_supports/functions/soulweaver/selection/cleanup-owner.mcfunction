scoreboard players operation $Selecting Supports.SW.ID = @s Supports.SW.ID
scoreboard players operation $IndicatorOwner Supports.SW.ID = @s Supports.SW.ID
function mrt_supports:soulweaver/selection/close/clear-candidates
execute as @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorMoveTarget] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run function mrt_supports:soulweaver/selection/cleanup-orphan-indicator-display
execute as @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorMoveTarget] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run kill @s
execute in minecraft:overworld as @e[type=minecraft:marker,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run kill @s
execute in minecraft:the_nether as @e[type=minecraft:marker,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run kill @s
execute in minecraft:the_end as @e[type=minecraft:marker,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run kill @s
execute in minecraft:overworld as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run kill @s
execute in minecraft:the_nether as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run kill @s
execute in minecraft:the_end as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run kill @s
execute in minecraft:overworld as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionRayDebug] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run kill @s
execute in minecraft:the_nether as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionRayDebug] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run kill @s
execute in minecraft:the_end as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionRayDebug] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run kill @s
execute as @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorRayCandidate] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run tag @s remove Supports.Soulweaver.IndicatorRayCandidate
execute in minecraft:overworld as @a[tag=Supports.Soulweaver.FarSelectionWinner] if score @s SW.SampleOwner = $Selecting Supports.SW.ID run tag @s remove Supports.Soulweaver.FarSelectionWinner
execute in minecraft:the_nether as @a[tag=Supports.Soulweaver.FarSelectionWinner] if score @s SW.SampleOwner = $Selecting Supports.SW.ID run tag @s remove Supports.Soulweaver.FarSelectionWinner
execute in minecraft:the_end as @a[tag=Supports.Soulweaver.FarSelectionWinner] if score @s SW.SampleOwner = $Selecting Supports.SW.ID run tag @s remove Supports.Soulweaver.FarSelectionWinner
tag @s remove Supports.Soulweaver.IndicatorRayHit
tag @s remove Supports.Soulweaver.IndicatorPending
tag @s remove Supports.Soulweaver.SelectionHasTarget
function mrt_supports:soulweaver/selection/close/reset-scratch
execute in minecraft:overworld as @e[type=minecraft:marker,tag=Supports.Soulweaver.Indicator] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run function mrt_supports:soulweaver/selection/cleanup-orphan-indicator-display
execute in minecraft:overworld as @e[type=minecraft:marker,tag=Supports.Soulweaver.Indicator] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run kill @s
execute in minecraft:the_nether as @e[type=minecraft:marker,tag=Supports.Soulweaver.Indicator] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run function mrt_supports:soulweaver/selection/cleanup-orphan-indicator-display
execute in minecraft:the_nether as @e[type=minecraft:marker,tag=Supports.Soulweaver.Indicator] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run kill @s
execute in minecraft:the_end as @e[type=minecraft:marker,tag=Supports.Soulweaver.Indicator] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run function mrt_supports:soulweaver/selection/cleanup-orphan-indicator-display
execute in minecraft:the_end as @e[type=minecraft:marker,tag=Supports.Soulweaver.Indicator] if score @s Supports.SW.ID = $Selecting Supports.SW.ID run kill @s
execute in minecraft:overworld as @e[tag=Supports.Soulweaver.IndicatorEligible] run tag @s remove Supports.Soulweaver.IndicatorEligible
execute in minecraft:the_nether as @e[tag=Supports.Soulweaver.IndicatorEligible] run tag @s remove Supports.Soulweaver.IndicatorEligible
execute in minecraft:the_end as @e[tag=Supports.Soulweaver.IndicatorEligible] run tag @s remove Supports.Soulweaver.IndicatorEligible
