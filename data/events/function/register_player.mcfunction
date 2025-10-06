### void register_player(event: string, player: selector|name|uuid_string) - registers player with given UUID for nearest event <function called> ###
## Author: SystemFalse ##

$data modify storage events:active $(event).participants prepend value {}
$data modify storage events:active $(event).participants[0].id set from entity $(player) UUID
$tag $(player) add participant
$tag $(player) add $(event)_participant
$scoreboard players add $(event) participant_count 1
$execute store result score $(event)_participant_limit events_math run data get storage events:active $(event).maximum_participants