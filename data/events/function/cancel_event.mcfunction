### void cancel_event(event: string, reason: json_text) - cancels given event <user called> ###
## Author: SystmFalse ##

# Checks whether given event exists
$execute unless data storage events:registered $(event) run tellraw @s {text:"Не удалось найти событие\"$(event)\"", color:"red"}
$execute unless data storage events:registered $(event) run return fail

# Checks whether given event is active
$execute unless data storage events:active $(event) run tellraw @s {text:"Это событие ещё не активно", color:"red"}
$execute unless data storage events:active $(event) run return fail

# Checks whether caller is event organizer
$execute unless entity @s[tag=$(event)_organizer] run tellraw @s {text:"Только организотор события может его отменить", color:"red"}
$execute unless entity @s[tag=$(event)_organizer] run return fail

# Checks whether event is started
$execute if data storage events:active $(event).started run tellraw @s {text:"Нельзя отметить уже начавшееся событие", color:"red"}
$execute if data storage events:active $(event).started run return fail

$tellraw @a[tag=$(event)_participant] [{text:"[Событие] ", color:"gold"}, {text:"Ближайшее событие отменено по причине: ", color:"white"}, $(reason)]
$tellraw @a[tag=$(event)_organizer] [{text:"[Событие] ", color:"gold"}, {text:"Ближайшее событие отменено по причине: ", color:"white"}, $(reason)]
function events:cleanup_event