execute store result score $CandidateX SW.px run data get entity @s Pos[0] 100
execute store result score $CandidateY SW.py run data get entity @s Pos[1] 100
execute store result score $CandidateZ SW.pz run data get entity @s Pos[2] 100

scoreboard players operation $DeltaX SW.dx = $CandidateX SW.px
scoreboard players operation $DeltaX SW.dx -= $RayX SW.ax
scoreboard players operation $DeltaY SW.dy = $CandidateY SW.py
scoreboard players operation $DeltaY SW.dy -= $RayY SW.ay
scoreboard players operation $DeltaZ SW.dz = $CandidateZ SW.pz
scoreboard players operation $DeltaZ SW.dz -= $RayZ SW.az

scoreboard players operation $DeltaX SW.dx *= $DeltaX SW.dx
scoreboard players operation $DeltaY SW.dy *= $DeltaY SW.dy
scoreboard players operation $DeltaZ SW.dz *= $DeltaZ SW.dz

scoreboard players set $Sample SW.Distance 0
scoreboard players operation $Sample SW.Distance += $DeltaX SW.dx
scoreboard players operation $Sample SW.Distance += $DeltaY SW.dy
scoreboard players operation $Sample SW.Distance += $DeltaZ SW.dz

execute if score $Sample SW.Distance < $SampleBest SW.Distance run scoreboard players operation $IndicatorSampleLink Supports.SW.LinkID = @s Supports.SW.LinkID
execute if score $Sample SW.Distance < $SampleBest SW.Distance run scoreboard players operation $SampleBest SW.Distance = $Sample SW.Distance
