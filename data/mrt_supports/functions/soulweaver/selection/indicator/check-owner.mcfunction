scoreboard players set $IndicatorOwner Supports.SW.ID -2147483648
scoreboard players operation $IndicatorOwner Supports.SW.ID = @s Supports.SW.ID
scoreboard players set $IndicatorGeneration SW.Indicator -2147483648
scoreboard players operation $IndicatorGeneration SW.Indicator = @s SW.IndGen
scoreboard players set $IndicatorOwnerValid SW.Indicator 0

execute as @a[tag=Supports.Soulweaver.Owner] if score @s Supports.SW.ID = $IndicatorOwner Supports.SW.ID if score @s SW.IndGen = $IndicatorGeneration SW.Indicator run scoreboard players set $IndicatorOwnerValid SW.Indicator 1

execute unless score $IndicatorOwnerValid SW.Indicator matches 1 run function mrt_supports:soulweaver/selection/cleanup-orphan-indicator-display
execute unless score $IndicatorOwnerValid SW.Indicator matches 1 run kill @s
