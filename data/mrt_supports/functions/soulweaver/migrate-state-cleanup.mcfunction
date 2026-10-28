# Remove objectives and tags that duplicated persistent set and power state.
scoreboard objectives remove SW.Selected
scoreboard objectives remove SW.LinkCount
scoreboard objectives remove SW.IndGlow
scoreboard objectives remove SW.IndicatorState
scoreboard objectives remove SW.BuffLevel
scoreboard objectives remove SW.StrandLinks
scoreboard objectives remove SW.GuardianID
scoreboard objectives remove SW.ResonantRayStep
tag @a remove Supports.Soulweaver.Selected
tag @a remove Supports.Soulweaver.Guarded
tag @a remove Supports.Soulweaver.BuffDirty
tag @a remove Supports.Soulweaver.BuffInitialized
tag @a remove Supports.Soulweaver.ResonantBeamTarget
data modify storage mrt_supports:soulweaver state_cleanup_v2 set value 1b
