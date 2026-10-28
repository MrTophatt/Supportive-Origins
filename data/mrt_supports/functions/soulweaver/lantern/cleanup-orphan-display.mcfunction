# Remove displays that are no longer riding a lantern carrier.
execute unless entity @e[type=minecraft:armor_stand,tag=Supports.Soulweaver.LanternCarrier,distance=..2] run kill @s
