# Verse path: /Verse.org
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4300}
# Module import path: /Verse.org/Progression
Progression<public> := module:
    using {/Verse.org/SceneGraph}
    @experimental
    delayed_xp_extension<native><epic_internal> := class(progression_level_extension, has_delayed_xp):
        FilterIncomingXP<override><native>(Amount:int, Source:?entity):int

        GetDelayedXP<override><native>()<reads>:int

        ApplyDelayedXP<override><native>():void

        DiscardDelayedXP<override><native>():void

    @experimental
    excess_xp_extension<native><epic_internal> := class(progression_level_extension, has_excess_xp):
        FilterXPPastCap<override><native>(Amount:int, Source:?entity):int

        ReleaseXPUpToCap<override><native>(Room:int):int

        GetExcessXP<override><native>()<reads>:int

        RestoreExcessXP<native><epic_internal>(Amount:int):void

    @experimental
    has_delayed_xp<epic_internal> := interface(progression_level_policy):
        GetDelayedXP<epic_internal>()<reads>:int

        ApplyDelayedXP<epic_internal>():void

        DiscardDelayedXP<epic_internal>():void

    @experimental
    has_excess_xp<epic_internal> := interface(progression_level_policy):
        GetExcessXP<epic_internal>()<reads>:int

    @experimental
    has_progression_level<epic_internal> := interface:
        GetLevel<epic_internal>()<reads>:progression_level

    @experimental
    has_repeating_levels<epic_internal> := interface(progression_level_policy):
        RepeatedStepInflation<epic_internal>:float = external {}

        MaxLevel<epic_internal>:?int = external {}

        GetRepeatDepth<epic_internal>()<reads>:int

    @experimental
    modular_progression_level<native><epic_internal> := class(progression_level):
        Extensions<native><epic_internal>:[]progression_level_extension = external {}

        FindExtension<epic_internal>(ExtensionType:castable_subtype(progression_level_policy))<decides><reads>:ExtensionType = external {}

    @experimental
    progression_level_sanitize_policy<native><epic_internal> := enum:
        KeepLevel
        KeepXP

    @experimental
    progression_level<native><epic_internal> := class<unique>:
        LevelSteps<native><epic_internal>:[]int = external {}

        bAllowDecrease<native><epic_internal>:logic = external {}

        LevelChangedEvent<native><final><epic_internal>:listenable(progression_level_changed_event) = external {}

        XPChangedEvent<native><final><epic_internal>:listenable(xp_changed_event) = external {}

        GetCurrentXP<native><final><epic_internal>()<reads>:int

        GetTotalLifetimeXPEarned<native><final><epic_internal>()<reads>:int

        GetLevel<native><final><epic_internal>()<reads>:int

        GetLevelProgress<native><final><epic_internal>()<reads>:float

        GetXPIntoCurrentLevel<native><final><epic_internal>()<reads>:int

        GetMaxLevel<native><final><epic_internal>()<decides><reads>:int

        GetActiveLevelCap<native><final><epic_internal>()<decides><reads>:int

        GetXPToNextLevel<native><final><epic_internal>()<decides><reads>:int

        GetXPForLevel<native><final><epic_internal>(TargetLevel:int)<decides><reads>:int

        GrantXP<native><final><epic_internal>(Amount:int):void

        GrantXPFrom<native><final><epic_internal>(Amount:int, Source:?entity):void

        SetActiveLevelCap<native><final><epic_internal>(Cap:?int):void

        RestoreState<native><final><epic_internal>(XP:int, LifetimeXP:int):void

        RestoreStateSanitized<native><final><epic_internal>(XP:int, LifetimeXP:int, Level:float, Policy:progression_level_sanitize_policy):void

        GetFractionalLevel<native><final><epic_internal>()<reads>:float

    @experimental
    progression_level_changed_event<native><epic_internal> := class(scene_event):
        ProgressionLevel<native><epic_internal>:?progression_level = external {}

        NewLevel<native><epic_internal>:int = external {}

        OldLevel<native><epic_internal>:int = external {}

        Source<native><epic_internal>:?entity = external {}

    @experimental
    progression_level_policy<epic_internal> := interface<castable>:


    @experimental
    progression_level_extension<native><epic_internal> := class<abstract><castable>(progression_level_policy):
        FilterIncomingXP<native><protected>(Amount:int, Source:?entity):int

        FilterXPPastCap<native><protected>(Amount:int, Source:?entity):int

        ReleaseXPUpToCap<native><protected>(Room:int):int

        OverridesCurve<native><protected>()<reads>:logic

        CurveMaxLevel<native><protected>()<reads>:?int

        CurveLastReachableLevel<native><protected>()<reads>:int

        CumulativeXPForLevel<native><protected>(Level:int)<reads>:int

        GetOwningLevel<native><final><epic_internal>()<decides><reads>:progression_level

    @experimental
    repeating_levels_extension<native><epic_internal> := class(progression_level_extension, has_repeating_levels):
        RepeatedStepInflation<override><native>:float = external {}

        MaxLevel<override><native>:?int = external {}

        IsRepeating<native><epic_internal>()<reads>:logic

        GetRepeatDepth<override><native>()<reads>:int

        OverridesCurve<override><native>()<reads>:logic

        CurveMaxLevel<override><native>()<reads>:?int

        CurveLastReachableLevel<override><native>()<reads>:int

        CumulativeXPForLevel<override><native>(Level:int)<reads>:int

    @experimental
    xp_changed_event<native><epic_internal> := class(scene_event):
        ProgressionLevel<native><epic_internal>:?progression_level = external {}

        XPDelta<native><epic_internal>:int = external {}

        LifetimeXPDelta<native><epic_internal>:int = external {}

        NewCurrentXP<native><epic_internal>:int = external {}

        Source<native><epic_internal>:?entity = external {}