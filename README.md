# Events
This is Minecraft data pack for organizing events.

# Usage
To use this data pack click on `Code` button on GitHub page and then select `Download ZIP`. Put archive to the directory `<path_to_minecraft_world>\datapacks`. If Minecraft is running use command `/datapack enable "file/Events-main.zip"` to activate this data pack.
## Function description
Functions can be one of two types: user and functional. User functions be called by user while functional ones should be invoked via other functions. Function can take one or several arguments. If it does so, it must be called with arguments block in command [/function](https://minecraft.wiki/w/Commands/function). Arguments can be of any [NBT](https://minecraft.wiki/w/NBT_format) types. If the argument has a type other than the normal NBT one, you should see link.
### events:activate_event
Signature: `bool activate_event(event: string, registration_time: int)`

Description: activates registered event (user function)

Parameters:
* `event` - name of event
* `registration_time` - time (in seconds) before event starts

Returns: `true` - if event was successfully activated, `false` - otherwise

If invoker is organizer or participant in another event, function fails with notification. If given function is not registered or activated, function fails with notification. After successful activation function notifies all players about this event.

### events:cancel_event
Signature: `void cancel_event(event: string, reason: json_text)`

Description: cancels given event

Parameters:
* `event` - name of active event
* `reason` - reason for cancellation in the [JSON text](https://minecraft.wiki/w/Text_component_format) form

If event is not registered or not activated or started, function fails with notification. If invoker is not organizer of given event, function fails with notification.
# Developing events
## Requirements
Events must be in other datapacks. One datapack can contains several events. Each event providing datapack must have #load function that contain next code:
```mcfunction
data modify storage events:registered <event_name> set from storage events:default default_event
data modify storage events:registered <event_name> set value {name:"<event_name>", title:<event_title>, description:<event_description>, required_participants:<event_minimal_participant_count>, maximum_participants:<event_maximum_participant_count>}
function events:register_event {event:"<event_name>"}
```

where:
* `<event_name>` - possible minecraft identifier
* `<event_title>` -  [JSON text](https://minecraft.wiki/w/Text_component_format) title
* `<event_description>` - [JSON text](https://minecraft.wiki/w/Text_component_format) description
* `<event_minimal_participant_count>` - minimum count of participants in event
* `<event_maximum_participant_count>` - maxumum count of participants in event

Also each event providing data pack must 
