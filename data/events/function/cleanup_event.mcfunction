### void cleanup_event(event: string) - cleanup after event <function called> ###
## Author: SystemFalse ##

$data remove storage events:active $(event)
$scoreboard players reset $(event) event_timer
$scoreboard players reset $(event) participant_count

$tag @a[tag=$(event)_participant] remove participant
$tag @a[tag=$(event)_participant] remove $(event)_participant
$tag @p[tag=$(event)_organizer] remove event_organizer
$tag @p[tag=$(event)_organizer] remove $(event)_organizer