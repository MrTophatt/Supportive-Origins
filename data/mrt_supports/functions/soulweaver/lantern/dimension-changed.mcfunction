# Bump the generation on the player so recovery never depends on the unloaded old lantern.
advancement revoke @s only mrt_supports:dimension_changed

execute if entity @s[tag=Supports.Soulweaver.Owner] run scoreboard players add @s SW.IndGen 1
execute if entity @s[tag=Supports.Soulweaver.Owner] run function mrt_supports:soulweaver/selection/cleanup-owner

execute if entity @s[tag=Supports.Soulweaver.Owner] run function mrt_supports:soulweaver/lantern/lifecycle/cleanup-owned-pair
execute if entity @s[tag=Supports.Soulweaver.Owner] run scoreboard players add @s SW.LanternGeneration 1
execute if entity @s[tag=Supports.Soulweaver.Owner] run tag @s add Supports.Soulweaver.LanternOwnerActive
execute if entity @s[tag=Supports.Soulweaver.Owner] run tag @s add Supports.Soulweaver.LanternForceRespawn
