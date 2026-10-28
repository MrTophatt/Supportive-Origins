execute in minecraft:overworld as @a[tag=Supports.Soulweaver.SelectionWinner] if score @s SW.SampleOwner = $Selecting Supports.SW.ID run tag @s remove Supports.Soulweaver.SelectionWinner
execute in minecraft:the_nether as @a[tag=Supports.Soulweaver.SelectionWinner] if score @s SW.SampleOwner = $Selecting Supports.SW.ID run tag @s remove Supports.Soulweaver.SelectionWinner
execute in minecraft:the_end as @a[tag=Supports.Soulweaver.SelectionWinner] if score @s SW.SampleOwner = $Selecting Supports.SW.ID run tag @s remove Supports.Soulweaver.SelectionWinner
execute as @a[tag=Supports.Soulweaver.SelectionSampleClosest] if score @s SW.SampleOwner = $Selecting Supports.SW.ID run tag @s add Supports.Soulweaver.SelectionWinner
scoreboard players operation $Best SW.Distance = $SampleBest SW.Distance
scoreboard players set $WinnerFound SW.Distance 1
tag @s add Supports.Soulweaver.SelectionHasTarget
