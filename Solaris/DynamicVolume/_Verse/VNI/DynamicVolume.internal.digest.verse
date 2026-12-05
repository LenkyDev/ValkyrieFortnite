# Verse path: /Fortnite.com/DynamicVolume
using {/Verse.org/Simulation/Tags}
using {/Fortnite.com/DynamicVolume/Temporary}
using {/Verse.org/Simulation}
using {/Verse.org/SceneGraph}
# Metadata describing the linkcode content loaded by a dynamic_volume_component.
dynamic_volume_metadata<native><epic_internal> := struct:
    CreatorName<native>:string = external {}

    Title<native>:string = external {}

    Tagline<native>:string = external {}

# Controls what happens to a dynamic volume's previously-shown content when the volume swaps to different background request.
dynamic_volume_deactivation_policy<native><epic_internal> := enum:
    # Fully unload the content. Slowest to swap back to; island re-publishes are picked up on the next load.
    UnloadContent
    # Fully unload the content, then immediately re-download it in the background. Picks up island re-publishes while staying fast to swap back to.
    UnloadAndRefreshContent
    # Keep the content downloaded; only the level is re-streamed in the background (default). Fastest swaps; island re-publishes are NOT picked up.
    KeepContentReloadLevel

# Used to dynamically load a UEFN level at runtime.
dynamic_volume_component<native><epic_internal> := class<final_super>(component, enableable):
    OnBeginSimulationInternal<native><override>():void

    OnEndSimulationInternal<native><override>():void

    # Enables this volume and load any associated linkcode content.
    Enable<native><override>():void

    # Disables this volume and unloads any associated linkcode content.
    Disable<native><override>():void

    # Succeeds if the component is enabled, fails if it's disabled.
    IsEnabled<native><override>()<transacts><decides>:void

    # The link code for the content to load. This will auto-load if it is set when the component is enabled and unload when it is disabled.
    var LinkCode<public>:string

    # Succeeds if the LinkCode is fully loaded.
    IsLoaded<native><public>()<decides><reads>:void

    # Succeeds if the LinkCode is processing a load or unload operation.
    IsLoading<native><public>()<decides><reads>:void

    # Get the event that fires when the link content loading state begins to change.
    LoadInProgressEvent<native><public>:listenable(tuple()) = external {}

    # Get the event that fires when the link content unloading state begins to change.
    UnloadInProgressEvent<native><public>:listenable(tuple()) = external {}

    # Get the event that fires when the link content is fully loaded.
    LoadedEvent<native><public>:listenable(tuple()) = external {}

    # Get the event that fires when the link content is unloaded.
    UnloadedEvent<native><public>:listenable(tuple()) = external {}

    # Get the event that fires when an agent enters the playspace of this volume
    AgentEnteredEvent<native><public>:listenable(agent) = external {}

    # Get the event that fires when an agent exits the playspace of this volume
    AgentExitedEvent<native><public>:listenable(agent) = external {}

    # Start adopting the parent's users and add all the existing users to this playspace
    BeginAdoptParentPlayspaceUsers<native><epic_internal>()<transacts>:void

    # Stop adopting the parent's users and remove all the users not wanted by this playspace
    EndAdoptParentPlayspaceUsers<native><epic_internal>()<transacts>:void

    # Returns the cached linkcode metadata. Fails if the metadata is not ready yet.
    GetMetadata<native><epic_internal>()<decides><reads>:dynamic_volume_metadata

    # Get the event that fires when linkcode metadata becomes available.
    MetadataReadyEvent<native><epic_internal>:listenable(tuple()) = external {}

    # The time this component started loading, in seconds since Unix epoch (same source as GetSecondsSinceEpoch()). Returns 0.0 if no load is in progress.
    var<private> LoadStartTime<public>:float

    # The time this component started unloading, in seconds since Unix epoch (same source as GetSecondsSinceEpoch()). Returns 0.0 if no unload is in progress.
    var<private> UnloadStartTime<public>:float

    # Set to true to wait until all the clients have preloaded the required assets before loading the level. False loads it on the server as soon as the server is ready. The wait is armed when a load starts: changing false to true during an in-progress load only takes effect on the next load, while changing true to false during a load releases the wait immediately.
    var PreloadContentOnAllClients<public>:logic

    # Starts loading the given link code's content in the background: downloaded and prepared hidden, without affecting the currently-shown content. Setting LinkCode to a background-loaded link later swaps to it near-instantly. Requesting a link that is already loading in the background re-signals BackgroundLoadStartedEvent; one that is already loaded re-signals both BackgroundLoadStartedEvent and BackgroundLoadCompletedEvent.
    LoadInBackground<native><epic_internal>(InLinkCode:link_code)<transacts>:void

    # Cancels a background load or discards background-loaded content for the given link code. Has no effect on the currently-shown content.
    UnloadFromBackground<native><epic_internal>(InLinkCode:link_code)<transacts>:void

    # Succeeds if the given link code is currently loading on this volume, shown or in the background.
    IsLoading<native><epic_internal>(InLinkCode:link_code)<decides><reads>:void

    # Succeeds if the given link code is fully loaded on this volume, either shown or ready to swap to.
    IsLoaded<native><epic_internal>(InLinkCode:link_code)<decides><reads>:void

    # Controls what happens to previously-shown content when this volume swaps to different content.
    SetRequestDeactivationPolicy<native><epic_internal>(Policy:dynamic_volume_deactivation_policy)<transacts>:void

    # Fires when a background load starts. The payload is the link code being prepared; compare with IsEqual. Failed load starts do not fire this event.
    BackgroundLoadStartedEvent<native><epic_internal>:listenable(link_code) = external {}

    # Fires when a background load completes successfully. The payload is the link code that finished preparing; compare with IsEqual. Load failures do NOT fire this event - use IsLoading/IsLoaded with the link code to detect a failed load.
    BackgroundLoadCompletedEvent<native><epic_internal>:listenable(link_code) = external {}

    # Fires when a background unload starts. The payload is the link code being discarded; compare with IsEqual. Failed unload starts do not fire this event.
    BackgroundUnloadStartedEvent<native><epic_internal>:listenable(link_code) = external {}

    # Fires when a background unload completes successfully. The payload is the link code that was discarded; compare with IsEqual. Unload failures do NOT fire this event - use IsLoading/IsLoaded with the link code to detect a failed unload.
    BackgroundUnloadCompletedEvent<native><epic_internal>:listenable(link_code) = external {}

    # Whether the volume's content is shown. Setting this to false hides the current content while keeping it ready; loads issued while hidden also stay hidden. Setting this back to true shows the content. For a synchronized reveal, set this to false, set PreloadContentOnAllClients to true, and await LoadedEvent before setting this back to true.
    var ShowLevel<public>:logic

# Carries a reference to the dynamic_volume_component that spawned this entity
dynamic_volume_context_component<native><epic_internal> := class<final_super>(component):
    # Returns the dynamic_volume_component that spawned this entity. Fails if no reference has been set.
    GetDynamicVolume<native><epic_internal>()<decides><reads>:dynamic_volume_component

dynamic_volume<native><public> := class(tag):


remove_when_spawned_within<native><public> := class(dynamic_volume):


# Module import path: /Fortnite.com/DynamicVolume/Temporary
(/Fortnite.com/DynamicVolume:)Temporary<epic_internal> := module:
    # A link code. Construct with MakeLinkCode.
    link_code<native><epic_internal> := struct:


    # Validates and canonicalizes a link code string, accepting dashed, undashed, and versioned forms. Fails if the string is not a valid link code.
    MakeLinkCode<native><epic_internal>(CodeString:string)<allocates><decides>:link_code

    # Succeeds if both link codes reference the same island link.
    (Lhs:link_code).IsEqual<native><epic_internal>(Rhs:link_code)<computes><decides>:void