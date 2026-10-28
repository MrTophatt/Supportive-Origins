execute as @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorCurrent,sort=nearest,limit=1] run tag @s add Supports.Soulweaver.IndicatorKeep
execute if entity @e[type=minecraft:marker,tag=Supports.Soulweaver.IndicatorKeep] run scoreboard players set $IndicatorExists SW.Indicator 1
execute if score $IndicatorExists SW.Indicator matches 1 run tag @a[tag=Supports.Soulweaver.IndicatorMemberCurrent,limit=1] add Supports.Soulweaver.IndicatorExists
