# Keep the allocator ahead of every online player score before assigning an ID.
scoreboard players add $NextLink Supports.SW.LinkID 0
execute as @a if score @s Supports.SW.LinkID > $NextLink Supports.SW.LinkID run scoreboard players operation $NextLink Supports.SW.LinkID = @s Supports.SW.LinkID

# A missing/non-positive ID or an online collision needs a fresh value.
tag @a[tag=Supports.Soulweaver.LinkIDDuplicate] remove Supports.Soulweaver.LinkIDDuplicate
tag @s add Supports.Soulweaver.LinkIDChecking
execute if score @s Supports.SW.LinkID matches 1.. run scoreboard players operation $CheckingLink Supports.SW.LinkID = @s Supports.SW.LinkID
execute if score @s Supports.SW.LinkID matches 1.. as @a[tag=!Supports.Soulweaver.LinkIDChecking] if score @s Supports.SW.LinkID = $CheckingLink Supports.SW.LinkID run tag @s add Supports.Soulweaver.LinkIDDuplicate

execute unless score @s Supports.SW.LinkID matches 1.. run scoreboard players add $NextLink Supports.SW.LinkID 1
execute unless score @s Supports.SW.LinkID matches 1.. run scoreboard players operation @s Supports.SW.LinkID = $NextLink Supports.SW.LinkID
execute if entity @a[tag=Supports.Soulweaver.LinkIDDuplicate] run scoreboard players add $NextLink Supports.SW.LinkID 1
execute if entity @a[tag=Supports.Soulweaver.LinkIDDuplicate] run scoreboard players operation @s Supports.SW.LinkID = $NextLink Supports.SW.LinkID

tag @s remove Supports.Soulweaver.LinkIDChecking
tag @a[tag=Supports.Soulweaver.LinkIDDuplicate] remove Supports.Soulweaver.LinkIDDuplicate
