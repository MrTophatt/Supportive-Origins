scoreboard players set $IndicatorExists SW.Indicator 0

execute in minecraft:overworld run tag @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorCurrent] remove Supports.Soulweaver.IndicatorCurrent
execute in minecraft:the_nether run tag @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorCurrent] remove Supports.Soulweaver.IndicatorCurrent
execute in minecraft:the_end run tag @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorCurrent] remove Supports.Soulweaver.IndicatorCurrent
execute in minecraft:overworld run tag @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorKeep] remove Supports.Soulweaver.IndicatorKeep
execute in minecraft:the_nether run tag @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorKeep] remove Supports.Soulweaver.IndicatorKeep
execute in minecraft:the_end run tag @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorKeep] remove Supports.Soulweaver.IndicatorKeep
