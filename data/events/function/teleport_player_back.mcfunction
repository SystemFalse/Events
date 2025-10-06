### void teleport_player_back(storage: string, path: nbt_path, id: UUID, old_x: int, old_y: int, old_z: int, old_h_rotation: float, old_v_rotation: float, old_dimension: string) - teleports player to saved location <function called> ###
## Author: SystemFalse ##

$execute in $(old_dimention) run teleport @p[nbt={UUID=$(id)}] $(old_x) $(old_y) $(old_z) $(old_h_rotation) $(old_v_rotation)