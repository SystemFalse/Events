### Cleanup function ###
## Author: SystemFalse ##

# Removing scoreboards
scoreboard objectives remove events_math
scoreboard objectives remove event_timer
scoreboard objectives remove take_part
scoreboard objectives remove participant_count
scoreboard objectives remove event_info

# Removing storage data
data remove storage events:default event_pos
data remove storage events:default event_dimension
data remove storage events:registered default_event

# Removing tags
tag @a remove participant
tag @a remove event_organizer