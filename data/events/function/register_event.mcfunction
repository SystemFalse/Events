### void register_event(event: string) - registers event by giving it identifier <function called> ###
## Author: SystemFalse ##

$execute store result storage events:registered $(event).id int 1 run scoreboard players get next_event_id events_math
$scoreboard players operation $(event) take_part = next_event_id events_math
scoreboard players add next_event_id events_math 1