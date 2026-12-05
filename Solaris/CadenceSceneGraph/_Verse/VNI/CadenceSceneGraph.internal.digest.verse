# Verse path: /UnrealEngine.com/Cadence
using {/Verse.org/Native}
using {/Verse.org/SpatialMath}
using {/Verse.org}
using {/Verse.org/Assets}
using {/Verse.org/SceneGraph}
@available {MinUploadedAtFNVersion := 4000}
@deprecated {Message := "Subscribe to the player\'s input_events from player_input.GetInputEvents; Cadence forwards the owner\'s input to every client and derives the entity\'s driver from the subscription."}
# Input events scoped to an entity instead of a player. While Cadence runs they signal the input of whichever player possesses the entity (the Agent of its possessable_component), on the server and on every client that sees the entity.
#  Subscribe <predicts> handlers here to predict an entity another player drives: a player_input's events reach only that player's own client.
#  The possessing player must still enable the input_mapping, through its player_input.
possessed_input_component<native><public> := class<final_super><epic_internal>(component):
    # Returns the input_events object for the given input_action, signaled with the possessing player's input for it.
    GetInputEvents<native><public>(ActionToBind:input_action(t) where t:type):(/Verse.org:)Input.input_events(t)

    MakeLogicInputEvents<native_callable><epic_internal>():(/Verse.org:)Input.input_events(logic) = external {}

    MakeFloatInputEvents<native_callable><epic_internal>():(/Verse.org:)Input.input_events(float) = external {}

    MakeVector3InputEvents<native_callable><epic_internal>():(/Verse.org:)Input.input_events((/Verse.org/SpatialMath:)vector3) = external {}

@deprecated {Message := "Writes to \<predicts\> vars mark them dirty themselves; remove the call."}
# Marks one <predicts> var of Object for replication after a write. Writes mark the var themselves, so this does nothing a write has not done. Does nothing on clients. Logs a warning, once, if VarName is not a <predicts> var of Object.
MarkPredictsVarDirty<native><epic_internal>(Object:any, VarName:string)<transacts><predicts>:void

@deprecated {Message := "Writes to \<predicts\> vars mark them dirty themselves; remove the call."}
# Marks every <predicts> var of Object for replication. Writes mark their var themselves, so this does nothing a write has not done. Does nothing on clients.
MarkPredictsVarsDirty<native><epic_internal>(Object:any)<transacts><predicts>:void

# Logs Message with the world, PIE instance, net mode, Cadence frame and whether the frame is being resimulated. Temporary, for testing <predicts> stepping.
LogPredicts<native><epic_internal>(Source:component, Message:string)<predicts>:void