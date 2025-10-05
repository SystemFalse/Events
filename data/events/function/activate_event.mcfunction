### bool activate_event(event: string, registration_time: int) - activates event <user called> ###
## Author: SystemFasle ##

# Checks whether caller is organizer in another event
execute if entity @s[tag=event_organizer] run tellraw @s {text:"Вы уже являетесь организатором другого события", color:"red"}
execute if entity @s[tag=event_organizer] run return fail

# Checks whether caller is participant in another event
execute if entity @s[tag=participant] run tellraw @s {text:"Вы уже участвуете в другом событии", color:"red"}
execute if entity @s[tag=participant] run return fail

# Checks whether given event exists
$execute unless data storage events:registered $(event) run tellraw @s {text:"Не удалось найти событие\"$(event)\"", color:"red"}
$execute unless data storage events:registered $(event) run return fail

# Checks whether this event is active or started
$execute if data storage events:active $(event) run tellraw @s {text:"Это событие уже активно", color:"red"}
$execute if data storage events:active $(event) run return fail

# Activating event
$data modify storage events:active $(event) set from storage events:registered $(event)
$data modify storage events:active $(event).event_pos set from storage events:default event_pos
$data modify storage events:active $(event).event_dimension set from storage events:default event_dimension

# Setting up organizer
tag @s add event_organizer
$tag @s add $(event)_organizer

# Starting registration timer
$scoreboard players set $(event) event_timer $(registration_time)

# Setting particimant count to 0
$scoreboard players set $(event) participant_count 0

# Notifying organizer about activation successfulness
$tellraw @s [{text:"Событие \"$(event)\" активировано, начало через $(registration_time) секунд", color:"green"}]

# Notifying all players about new event
$data modify storage events:active $(event).notification.event set value "$(event)"
$data modify storage events:active $(event).notification.id set from storage events:registered $(event).id
$data modify storage events:active $(event).notification.title set from storage events:registered $(event).title
$data modify storage events:active $(event).notification.description set from storage events:registered $(event).description
$function events:notify_players with storage events:active $(event).notification

return 1