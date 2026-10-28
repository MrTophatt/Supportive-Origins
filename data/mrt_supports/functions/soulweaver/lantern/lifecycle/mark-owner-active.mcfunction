# Mark the lantern owner as active
function mrt_supports:soulweaver/lantern/lifecycle/cleanup-owned-pair
tag @s add Supports.Soulweaver.LanternOwnerActive
scoreboard players add @s SW.LanternGeneration 1
tag @s add Supports.Soulweaver.LanternForceRespawn
