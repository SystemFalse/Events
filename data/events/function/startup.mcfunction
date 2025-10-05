### Startup function ###
## Author: SystemFalse ##

# Initialyzing scoreboards
scoreboard objectives add events_math dummy
scoreboard objectives add event_timer dummy
scoreboard players set tick_multiplier event_timer 20
scoreboard players set current_tick event_timer 0
scoreboard players set next_event_id events_math 1
scoreboard objectives add take_part trigger
scoreboard objectives add participant_count dummy
scoreboard objectives add event_info trigger

# Initialyzing event storage
execute unless data storage events:default event_pos run data modify storage events:default event_pos set value [I; 0, 0, 0]
execute unless data storage events:default event_dimension run data modify storage events:default event_dimension set value "minecraft:overworld"
execute unless data storage events:registered default_event run data modify storage events:registered default_event set value {name:"default_event", title:"\"Default event\"", description:"\"No description\"", namespace:"events", required_participants:0, maximum_participants:999, arena_dimension:"minecraft:overworld"}