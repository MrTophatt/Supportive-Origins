# Remove this owner's carriers and their displays in loaded chunks.
# The carrier holds the owner ID; the block display is identified through riding.
function mrt_supports:soulweaver/ensure-id
scoreboard players operation $LanternOwner Supports.SW.ID = @s Supports.SW.ID

execute in minecraft:overworld as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.LanternCarrier] if score @s Supports.SW.ID = $LanternOwner Supports.SW.ID on passengers run kill @s
execute in minecraft:overworld as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.LanternCarrier] if score @s Supports.SW.ID = $LanternOwner Supports.SW.ID run kill @s
execute in minecraft:overworld as @e[type=minecraft:block_display,tag=Supports.Soulweaver.LanternDisplay] at @s unless entity @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.LanternCarrier,distance=..2] run kill @s

execute in minecraft:the_nether as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.LanternCarrier] if score @s Supports.SW.ID = $LanternOwner Supports.SW.ID on passengers run kill @s
execute in minecraft:the_nether as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.LanternCarrier] if score @s Supports.SW.ID = $LanternOwner Supports.SW.ID run kill @s
execute in minecraft:the_nether as @e[type=minecraft:block_display,tag=Supports.Soulweaver.LanternDisplay] at @s unless entity @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.LanternCarrier,distance=..2] run kill @s

execute in minecraft:the_end as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.LanternCarrier] if score @s Supports.SW.ID = $LanternOwner Supports.SW.ID on passengers run kill @s
execute in minecraft:the_end as @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.LanternCarrier] if score @s Supports.SW.ID = $LanternOwner Supports.SW.ID run kill @s
execute in minecraft:the_end as @e[type=minecraft:block_display,tag=Supports.Soulweaver.LanternDisplay] at @s unless entity @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.LanternCarrier,distance=..2] run kill @s
