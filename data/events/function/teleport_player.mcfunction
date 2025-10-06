### void teleport_player(storage: string, path: nbt_path, id: UUID, x: int, y: int, z: int, h_rotation: float, v_rotation: float, dimension: string) - saves current location and rotation of player and teleports to given location with rotation <function called> ###
## Author: SystemFalse ##

$data modify storage $(storage) $(path).old_x set from entity @p[nbt={UUID=$(id)}] Pos[0]
$data modify storage $(storage) $(path).old_y set from entity @p[nbt={UUID=$(id)}] Pos[1]
$data modify storage $(storage) $(path).old_z set from entity @p[nbt={UUID=$(id)}] Pos[2]
$data modify storage $(storage) $(path).old_h_rotation set from entity @p[nbt={UUID=$(id)}] Rotation[0]
$data modify storage $(storage) $(path).old_v_rotation set from entity @p[nbt={UUID=$(id)}] Rotation[1]
$data modify storage $(storage) $(path).old_dimension set from entity @p[nbt={UUID=$(id)}] Dimension

$execute in $(dimention) run teleport @p[nbt={UUID=$(id)}] $(x) $(y) $(z) $(h_rotation) $(v_rotation)