### void finish_event(event: string) - finished current event <function called> ###
## Author: SystemFasle ##

# Checks whether given event exists
$execute unless data storage events:registered $(event) run tellraw @s {text:"Не удалось найти событие\"$(event)\"", color:"red"}
$execute unless data storage events:registered $(event) run return fail

# Checks whether given event is active
$execute unless data storage events:active $(event) run tellraw @s {text:"Это событие ещё не активно", color:"red"}
$execute unless data storage events:active $(event) run return fail

# Checks whether caller is event organizer
$execute unless entity @s[tag=$(event)_organizer] run tellraw @s {text:"Только организотор события может его завершить", color:"red"}
$execute unless entity @s[tag=$(event)_organizer] run return fail

# Checks whether event is started
$execute unless data storage events:active $(event).started run tellraw @s {text:"Нельзя завершить неначавшееся событие", color:"red"}
$execute unless data storage events:active $(event).started run return fail