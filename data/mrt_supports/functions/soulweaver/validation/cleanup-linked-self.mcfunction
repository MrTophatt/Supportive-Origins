scoreboard players operation $CleanupLink Supports.SW.LinkID = @s Supports.SW.LinkID
execute in minecraft:overworld as @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorDestination] if score @s Supports.SW.LinkID = $CleanupLink Supports.SW.LinkID run kill @s
execute in minecraft:the_nether as @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorDestination] if score @s Supports.SW.LinkID = $CleanupLink Supports.SW.LinkID run kill @s
execute in minecraft:the_end as @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorDestination] if score @s Supports.SW.LinkID = $CleanupLink Supports.SW.LinkID run kill @s
function mrt_supports:soulweaver/resonance/clear-link
origin set @s mrt_supports:strands origins:empty
apoli:power revoke @s mrt_supports:soulweaver/given/guarded-soul from mrt_supports:guardian_weaver
scoreboard players reset @s Supports.SW.ID
scoreboard players reset @s Supports.SW.LinkID
scoreboard players reset @s SW.SampleOwner
tag @s remove Supports.Soulweaver.LinkedEntity
tag @s remove Supports.Soulweaver.SelectionCandidate
tag @s remove Supports.Soulweaver.HasValidationStand
tag @s remove Supports.Soulweaver.GuardianSaved
function mrt_supports:soulweaver/buffs/clear
apoli:power revoke @s mrt_supports:soulweaver/given/linked-player from mrt_supports:soulweaver
