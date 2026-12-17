# Verse path: /UnrealEngine.com
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4300}
# Module import path: /UnrealEngine.com/Progression
Progression<public> := module:
    using {/Verse.org/SceneGraph}
    MakeRegisterVerbSuccessResult<native_callable><epic_internal>(ListenerHandle:verb_listener_handle):result(verb_listener_handle, []register_verb_error) = external {}

    MakeRegisterVerbErrorResult<native_callable><epic_internal>():result(verb_listener_handle, []register_verb_error) = external {}

    register_verb_error<native><public> := class<epic_internal>:


    verb_filter<native><public>(t:subtype(scene_event)) := class<abstract><epic_internal>:
        (/UnrealEngine.com/Progression/verb_filter:)Progression_verb_filter_Variance<private>(:t, :t):tuple() = external {}

        GetEventType<native_callable><epic_internal>()<computes>:subtype(scene_event) = external {}

        Evaluate<native_callable><epic_internal>(Event:t)<decides><reads>:void

        GetDelta<native_callable><epic_internal>(Event:t)<reads>:float = external {}

    any_verb_filter<public> := verb_filter(false)

    verb_listener_handle<native><public> := class<final><epic_internal>:
        GetParticipants<native><epic_internal>()<reads>:[]entity

        AddParticipant<native><epic_internal>(Entity:entity)<transacts>:void

        RemoveParticipant<native><epic_internal>(Entity:entity)<transacts>:void

        Unregister<native><epic_internal>()<transacts>:void

        IsRegistered<native><epic_internal>()<transacts><decides>:void

    RegisterVerbMessage<native><epic_internal>(VerbMessageType:subtype(scene_event), Callback:type {_(:entity, :scene_event):void})<transacts>:result(verb_listener_handle, []register_verb_error)

    RegisterVerbFilter<native><epic_internal>(VerbFilterType:concrete_subtype(any_verb_filter), Callback:type {_(:entity, :scene_event, :float):void})<transacts>:result(verb_listener_handle, []register_verb_error)

    RegisterSharedVerbFilter<native><epic_internal>(VerbFilter:any_verb_filter, Callback:type {_(:entity, :scene_event, :float):void})<transacts>:result(verb_listener_handle, []register_verb_error)

    BroadcastVerbMessage<native><epic_internal>(Author:entity, SceneEvent:scene_event):void

    verb_router_component<native><public> := class<final_super><epic_internal>(component):
        OnReceive<override>(SceneEvent:scene_event):logic = external {}