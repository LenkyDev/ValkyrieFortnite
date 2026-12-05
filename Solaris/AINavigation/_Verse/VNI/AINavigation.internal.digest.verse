# Verse path: /Verse.org
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4400}
@experimental
# Module import path: /Verse.org/Navigation
# A set of navigation tools for moving through the world.
Navigation<public> := module:
    using {/Verse.org/Simulation}
    using {/Verse.org/Diagnostics}
    using {/Verse.org/Native}
    using {/Verse.org/SpatialMath}
    using {/Verse.org/SceneGraph}
    @available {MinUploadedAtFNVersion := 4400}
    @experimental
    @export_metadata {Category := "NavigationRequirements"; Key := "Default"; Value := ""}
    # Finds a path for `Instigator` from `StartPosition` to `DestinationPosition`, both world positions in centimeters. Returns the path, or why no path was found.
    (Instigator:entity).FindPath<public>(StartPosition:(/Verse.org/SpatialMath:)vector3, DestinationPosition:(/Verse.org/SpatialMath:)vector3)<transacts>:result(navigation_path, navigation_path_error) = external {}

    @available {MinUploadedAtFNVersion := 4400}
    @experimental
    # The path one `FindPath` call found. Its segments never change; each call returns a new instance.
    navigation_path<public> := class<epic_internal>:
        @experimental
        @available {MinUploadedAtFNVersion := 4400}
        # `true` when the path ends at `DestinationPosition`; `false` when it ends at the reachable point closest to it.
        CanReachDestination<public>:logic

        @experimental
        @available {MinUploadedAtFNVersion := 4400}
        # The path's segments, from `StartPosition` to `DestinationPosition`, or to the closest reachable point when the path is partial; each starts where the previous one ends. One segment when both are the same point.
        Segments<public>:[]navigation_path_segment

        @experimental
        @available {MinUploadedAtFNVersion := 4400}
        # Fires once, with no value, when the world along this path changes, for example when a wall is built across it. An `Await` or `Subscribe` that starts after it fired receives nothing; use `IsStale`.
        StaleEvent<public>:listenable(tuple()) = external {}

        @available {MinUploadedAtFNVersion := 4400}
        @experimental
        # Succeeds if the world along this path changed after the path was found, so the path may be out of date and a new `FindPath` call may return a different one. This is when `StaleEvent` fires. Fails if nothing along the path has changed yet.
        IsStale<public>()<transacts><decides>:void = external {}

    @available {MinUploadedAtFNVersion := 4400}
    @experimental
    # Why `FindPath` returned no path. Each subclass is one reason.
    navigation_path_error<public> := class<abstract><computes><castable><epic_internal>:


    @available {MinUploadedAtFNVersion := 4400}
    @experimental
    # `Instigator` is gone or not in the scene.
    navigation_path_invalid_instigator_error<public> := class<computes><epic_internal>(navigation_path_error):


    @available {MinUploadedAtFNVersion := 4400}
    @experimental
    # There is currently no navigable point at the start.
    navigation_path_start_non_navigable_error<public> := class<computes><epic_internal>(navigation_path_error):


    @available {MinUploadedAtFNVersion := 4400}
    @experimental
    # There is currently no navigable point at the destination.
    navigation_path_destination_non_navigable_error<public> := class<computes><epic_internal>(navigation_path_error):


    @available {MinUploadedAtFNVersion := 4400}
    @experimental
    # A place where a path segment starts or ends.
    navigation_point<public> := class<unique><castable><epic_internal>:
        @experimental
        @available {MinUploadedAtFNVersion := 4400}
        # The point's world position, in centimeters.
        Position<public>:(/Verse.org/SpatialMath:)vector3

    @available {MinUploadedAtFNVersion := 4400}
    @experimental
    # One segment of a path, from `Start` to `End`.
    navigation_path_segment<public> := class<unique><castable><epic_internal>:
        @experimental
        @available {MinUploadedAtFNVersion := 4400}
        # Where this segment starts.
        Start<public>:navigation_point

        @experimental
        @available {MinUploadedAtFNVersion := 4400}
        # Where this segment ends.
        End<public>:navigation_point

    @experimental
    @export_metadata {Category := "NavigationRequirements"; Key := "Default"; Value := ""}
    @hide_in_editor
    # Keeps navigation available around this entity while it is in the scene. Place it on entities that need navigation around them, whether they navigate or not.
    navigation_seed_component<native><epic_internal> := class<final><final_super>(component):
        @experimental
        # How far around this entity navigation is kept available, in centimeters, from 1000 to 25000. A value outside that range uses the nearest limit, and reading `Radius` returns that limit.
        var Radius<epic_internal>:float = external {}

        OnAddedToScene<override>():void = external {}

        OnRemovingFromScene<override>():void = external {}

    @experimental
    @hide_in_editor
    # This class adds the navigation system to the world simulation entity.
    # This class adds the navigation system to the world simulation entity.
    navigation_system_component<native><epic_internal> := class<final_super>(component):
