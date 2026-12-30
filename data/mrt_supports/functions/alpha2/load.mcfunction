# Remove entities left by the old shulker-based Seismic Ping when updating a save.
execute in minecraft:overworld run kill @e[type=minecraft:marker,tag=Supports.Alpha02.ScanCurrent]
execute in minecraft:overworld run kill @e[type=minecraft:shulker,tag=Supports.Alpha02.OreHighlight]
execute in minecraft:the_nether run kill @e[type=minecraft:marker,tag=Supports.Alpha02.ScanCurrent]
execute in minecraft:the_nether run kill @e[type=minecraft:shulker,tag=Supports.Alpha02.OreHighlight]
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=Supports.Alpha02.ScanCurrent]
execute in minecraft:the_end run kill @e[type=minecraft:shulker,tag=Supports.Alpha02.OreHighlight]

tag @a remove Supports.Alpha02.ScanOwnerCurrent
tag @a remove Supports.Alpha02.ScanRenderValid