execute as @a[tag=Supports.Soulweaver.IndicatorOwnerCurrent,limit=1] run scoreboard players add @s SW.IndGen 0
scoreboard players operation @s Supports.SW.ID = $IndicatorOwner Supports.SW.ID
scoreboard players operation @s Supports.SW.LinkID = $IndicatorLink Supports.SW.LinkID
scoreboard players operation @s SW.Indicator = $IndicatorSlot SW.Indicator
scoreboard players operation @s SW.IndGen = @a[tag=Supports.Soulweaver.IndicatorOwnerCurrent,limit=1] SW.IndGen
tag @s add Supports.Soulweaver.Indicator
tag @s add Supports.Soulweaver.IndicatorKeep
