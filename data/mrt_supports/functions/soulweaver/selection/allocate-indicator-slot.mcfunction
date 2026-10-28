# Reuse each member's old slot when it is still unique for this owner.
scoreboard players set $IndicatorAssigned SW.Indicator 0

execute if score @s SW.Indicator matches 0 if score $IndicatorSlot0 SW.Indicator matches 0 run scoreboard players set $IndicatorAssigned SW.Indicator 1
execute if score $IndicatorAssigned SW.Indicator matches 1 if score @s SW.Indicator matches 0 if score $IndicatorSlot0 SW.Indicator matches 0 run scoreboard players set $IndicatorSlot0 SW.Indicator 1

execute if score $IndicatorAssigned SW.Indicator matches 0 if score @s SW.Indicator matches 1 if score $IndicatorSlot1 SW.Indicator matches 0 run scoreboard players set $IndicatorAssigned SW.Indicator 1
execute if score $IndicatorAssigned SW.Indicator matches 1 if score @s SW.Indicator matches 1 if score $IndicatorSlot1 SW.Indicator matches 0 run scoreboard players set $IndicatorSlot1 SW.Indicator 1

execute if score $IndicatorAssigned SW.Indicator matches 0 if score @s SW.Indicator matches 2 if score $IndicatorSlot2 SW.Indicator matches 0 run scoreboard players set $IndicatorAssigned SW.Indicator 1
execute if score $IndicatorAssigned SW.Indicator matches 1 if score @s SW.Indicator matches 2 if score $IndicatorSlot2 SW.Indicator matches 0 run scoreboard players set $IndicatorSlot2 SW.Indicator 1

execute if score $IndicatorAssigned SW.Indicator matches 0 if score @s SW.Indicator matches 3 if score $IndicatorSlot3 SW.Indicator matches 0 run scoreboard players set $IndicatorAssigned SW.Indicator 1
execute if score $IndicatorAssigned SW.Indicator matches 1 if score @s SW.Indicator matches 3 if score $IndicatorSlot3 SW.Indicator matches 0 run scoreboard players set $IndicatorSlot3 SW.Indicator 1

execute if score $IndicatorAssigned SW.Indicator matches 0 if score @s SW.Indicator matches 4 if score $IndicatorSlot4 SW.Indicator matches 0 run scoreboard players set $IndicatorAssigned SW.Indicator 1
execute if score $IndicatorAssigned SW.Indicator matches 1 if score @s SW.Indicator matches 4 if score $IndicatorSlot4 SW.Indicator matches 0 run scoreboard players set $IndicatorSlot4 SW.Indicator 1

# Duplicate or stale slots fall back to the first slot not reserved above.
execute if score $IndicatorAssigned SW.Indicator matches 0 if score $IndicatorSlot0 SW.Indicator matches 0 run scoreboard players set @s SW.Indicator 0
execute if score $IndicatorAssigned SW.Indicator matches 0 if score @s SW.Indicator matches 0 if score $IndicatorSlot0 SW.Indicator matches 0 run scoreboard players set $IndicatorSlot0 SW.Indicator 1
execute if score $IndicatorAssigned SW.Indicator matches 0 if score @s SW.Indicator matches 0 if score $IndicatorSlot0 SW.Indicator matches 1 run scoreboard players set $IndicatorAssigned SW.Indicator 1

execute if score $IndicatorAssigned SW.Indicator matches 0 if score $IndicatorSlot1 SW.Indicator matches 0 run scoreboard players set @s SW.Indicator 1
execute if score $IndicatorAssigned SW.Indicator matches 0 if score @s SW.Indicator matches 1 if score $IndicatorSlot1 SW.Indicator matches 0 run scoreboard players set $IndicatorSlot1 SW.Indicator 1
execute if score $IndicatorAssigned SW.Indicator matches 0 if score @s SW.Indicator matches 1 if score $IndicatorSlot1 SW.Indicator matches 1 run scoreboard players set $IndicatorAssigned SW.Indicator 1

execute if score $IndicatorAssigned SW.Indicator matches 0 if score $IndicatorSlot2 SW.Indicator matches 0 run scoreboard players set @s SW.Indicator 2
execute if score $IndicatorAssigned SW.Indicator matches 0 if score @s SW.Indicator matches 2 if score $IndicatorSlot2 SW.Indicator matches 0 run scoreboard players set $IndicatorSlot2 SW.Indicator 1
execute if score $IndicatorAssigned SW.Indicator matches 0 if score @s SW.Indicator matches 2 if score $IndicatorSlot2 SW.Indicator matches 1 run scoreboard players set $IndicatorAssigned SW.Indicator 1

execute if score $IndicatorAssigned SW.Indicator matches 0 if score $IndicatorSlot3 SW.Indicator matches 0 run scoreboard players set @s SW.Indicator 3
execute if score $IndicatorAssigned SW.Indicator matches 0 if score @s SW.Indicator matches 3 if score $IndicatorSlot3 SW.Indicator matches 0 run scoreboard players set $IndicatorSlot3 SW.Indicator 1
execute if score $IndicatorAssigned SW.Indicator matches 0 if score @s SW.Indicator matches 3 if score $IndicatorSlot3 SW.Indicator matches 1 run scoreboard players set $IndicatorAssigned SW.Indicator 1

execute if score $IndicatorAssigned SW.Indicator matches 0 if score $IndicatorSlot4 SW.Indicator matches 0 run scoreboard players set @s SW.Indicator 4
execute if score $IndicatorAssigned SW.Indicator matches 0 if score @s SW.Indicator matches 4 if score $IndicatorSlot4 SW.Indicator matches 0 run scoreboard players set $IndicatorSlot4 SW.Indicator 1
execute if score $IndicatorAssigned SW.Indicator matches 0 if score @s SW.Indicator matches 4 if score $IndicatorSlot4 SW.Indicator matches 1 run scoreboard players set $IndicatorAssigned SW.Indicator 1

scoreboard players reset $IndicatorAssigned SW.Indicator
