# Remove known temporary selector helpers; block displays have no tags or scores and are cleaned through their sets.
kill @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.IndicatorRaySample]
kill @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.DistanceTracker]
kill @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.IndicatorCarrier]
kill @e[type=minecraft:marker,tag=Supports.Soulweaver.CurrentIndicatorRaySource]
kill @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorMoveTarget]
execute in minecraft:overworld run kill @e[type=minecraft:marker,tag=Supports.Soulweaver.SelectionSampler]
execute in minecraft:the_nether run kill @e[type=minecraft:marker,tag=Supports.Soulweaver.SelectionSampler]
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=Supports.Soulweaver.SelectionSampler]
execute in minecraft:overworld run kill @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorDestination]
execute in minecraft:the_nether run kill @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorDestination]
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorDestination]
execute in minecraft:overworld run kill @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler]
execute in minecraft:the_nether run kill @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler]
execute in minecraft:the_end run kill @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionSampler]
execute in minecraft:overworld run kill @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionRayDebug]
execute in minecraft:the_nether run kill @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionRayDebug]
execute in minecraft:the_end run kill @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.SelectionRayDebug]
execute in minecraft:overworld run tag @a[tag=Supports.Soulweaver.IndicatorEligible] remove Supports.Soulweaver.IndicatorEligible
execute in minecraft:the_nether run tag @a[tag=Supports.Soulweaver.IndicatorEligible] remove Supports.Soulweaver.IndicatorEligible
execute in minecraft:the_end run tag @a[tag=Supports.Soulweaver.IndicatorEligible] remove Supports.Soulweaver.IndicatorEligible
execute in minecraft:overworld as @a[tag=Supports.Soulweaver.SelectionCandidate] run function mrt_supports:soulweaver/selection/close/clear-candidate-state
execute in minecraft:the_nether as @a[tag=Supports.Soulweaver.SelectionCandidate] run function mrt_supports:soulweaver/selection/close/clear-candidate-state
execute in minecraft:the_end as @a[tag=Supports.Soulweaver.SelectionCandidate] run function mrt_supports:soulweaver/selection/close/clear-candidate-state
