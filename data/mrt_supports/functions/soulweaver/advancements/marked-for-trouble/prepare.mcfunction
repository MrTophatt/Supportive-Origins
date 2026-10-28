# Prepare the marked target and include the owner in the team check.
scoreboard players operation $MarkedOwner SW.MarkOwner = @s SW.MarkOwner
scoreboard players operation $MarkedID SW.MarkID = @s SW.MarkID
scoreboard players set $MarkedRequired SW.AdvCount 1
scoreboard players set $MarkedHits SW.AdvCount 0
execute as @a[tag=Supports.Soulweaver.Owner] if score @s Supports.SW.ID = $MarkedOwner SW.MarkOwner if score @s SW.MarkHitID = $MarkedID SW.MarkID run scoreboard players add $MarkedHits SW.AdvCount
