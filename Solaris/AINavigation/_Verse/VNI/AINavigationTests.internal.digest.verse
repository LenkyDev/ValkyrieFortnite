# Verse path: /Verse.org
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4400}
@experimental
# Module import path: /Verse.org/Navigation
Navigation<public> := module:
    # Module import path: /Verse.org/Navigation/Tests
    Tests<epic_internal> := module:
        using {/Verse.org/Simulation}
        using {/Verse.org/SceneGraph}
        navigation_test_case<native><epic_internal> := enum:
            PointLinkExclusion
            SmartLinkExclusion
            StaleEventProxy
            OutOfSceneInstigatorFails
            InstigatorLeaving
            SystemRemoval
            SystemCollected
            SystemUpdatesWhileWatching
            CallingWorldIgnored
            DataReplacement
            UnbuiltNavigation
            EngineFailureIsInvalidInstigator
            NoNavigationData
            FindPathRollback
            FindPathRepeated
            GateSignalsOnce
            FailureHasNoPath
            CollectedPathReleasesWatch
            HeldStaleEventKeepsWatch
            PartialCorridorWatch
            NavigationRemovalRetiresWatch
            GapWithoutLink
            PathSurvivesDestination
            CallsInsideCallback
            ProjectionLimits
            SearchNodeLimit
            InvokerOnlyGeneration
            AreaCosts
            AcrossSubSimulations
            MeshResidentEndpoints
            FirstUseRollback
            NestedRollback
            WorldTeardownRejectsFindPath
            NativeCoordinateConversion
            WalkStale
            BothEndpointsOffMesh
            StressManyQueries

        @hide_in_editor
        automationtest_navigation_test_component<native><epic_internal> := class<final_super>(component):
