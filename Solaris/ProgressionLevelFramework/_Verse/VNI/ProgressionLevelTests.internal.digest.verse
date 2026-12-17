# Verse path: /UnrealEngine.com
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4300}
# Module import path: /UnrealEngine.com/ProgressionLevelFrameworkTests
ProgressionLevelFrameworkTests<epic_internal> := module:
    using {/Verse.org/SceneGraph}
    using {/Verse.org/Simulation}
    using {/Verse.org}
    @hide_in_editor
    progression_level_extension_test_holder<epic_internal> := class:
        Level<epic_internal>:(/Verse.org:)Progression.progression_level = external {}

    @hide_in_editor
    progression_level_extension_test_default_level<epic_internal> := class((/Verse.org:)Progression.modular_progression_level):
        LevelSteps<override>:[]int = external {}

        Extensions<override>:[](/Verse.org:)Progression.progression_level_extension = external {}

    @hide_in_editor
    progression_level_extension_test_second_store<epic_internal> := class((/Verse.org:)Progression.excess_xp_extension):


    @hide_in_editor
    progression_level_extension_test_second_curve<epic_internal> := class((/Verse.org:)Progression.repeating_levels_extension):


    @hide_in_editor
    progression_level_extension_test_negating_filter<native><epic_internal> := class((/Verse.org:)Progression.progression_level_extension):


    @hide_in_editor
    progression_level_extension_test_component<native><epic_internal> := class<final_super>(component):
        var CapturedXPDeltas<epic_internal>:[]int = external {}

        var CapturedLifetimeXPDeltas<epic_internal>:[]int = external {}

        var CapturedOldLevels<epic_internal>:[]int = external {}

        var CapturedNewLevels<epic_internal>:[]int = external {}

        var CapturedXPSourceIsEntity<epic_internal>:[]logic = external {}

        var CapturedXPSourceIsSet<epic_internal>:[]logic = external {}

        ClearCaptures<epic_internal>()<transacts>:void = external {}

        OnXPChanged<epic_internal>(Event:(/Verse.org:)Progression.xp_changed_event):void = external {}

        OnLevelChanged<epic_internal>(Event:(/Verse.org:)Progression.progression_level_changed_event):void = external {}

        TEST_Modular_FindExtension<native_callable><epic_internal>():logic = external {}

        TEST_Modular_FieldDefaultOwnsExtensions<native_callable><epic_internal>():logic = external {}

        TEST_Modular_ClassDefaultOwnsExtensions<native_callable><epic_internal>():logic = external {}

        TEST_Modular_TwoStoresRecordOneClampOnce<native_callable><epic_internal>():logic = external {}

        TEST_Modular_SecondCurveExtensionIgnored<native_callable><epic_internal>():logic = external {}

        TEST_Excess_SetupCapRaiseReleases<native_callable><epic_internal>():logic = external {}

        TEST_Excess_VerifyCapRaiseReleases<native_callable><epic_internal>():logic = external {}

        TEST_Repeating_NoMaxUntilCapPushed<native_callable><epic_internal>():logic = external {}

        TEST_Delayed_SetupApply<native_callable><epic_internal>():logic = external {}

        TEST_Delayed_VerifyApply<native_callable><epic_internal>():logic = external {}

        TEST_Delayed_SetupMixedSources<native_callable><epic_internal>():logic = external {}

        TEST_Delayed_VerifyMixedSources<native_callable><epic_internal>():logic = external {}

        TEST_Delayed_SetupDiscard<native_callable><epic_internal>():logic = external {}

        TEST_Delayed_VerifyDiscard<native_callable><epic_internal>():logic = external {}

        TEST_Composition_SetupSettle<native_callable><epic_internal>():logic = external {}

        TEST_Composition_VerifySettle<native_callable><epic_internal>():logic = external {}

    @hide_in_editor
    progression_level_test_component<native><epic_internal> := class<final_super>(component):
        var CapturedXPDeltas<epic_internal>:[]int = external {}

        var CapturedLifetimeXPDeltas<epic_internal>:[]int = external {}

        var CapturedNewCurrentXP<epic_internal>:[]int = external {}

        var CapturedOldLevels<epic_internal>:[]int = external {}

        var CapturedNewLevels<epic_internal>:[]int = external {}

        var CapturedXPSourceIsEntity<epic_internal>:[]logic = external {}

        var CapturedLevelSourceIsEntity<epic_internal>:[]logic = external {}

        MakeLevel<epic_internal>(Steps:[]int)<transacts>:(/Verse.org:)Progression.progression_level = external {}

        ClearCaptures<epic_internal>()<transacts>:void = external {}

        OnXPChanged<epic_internal>(Event:(/Verse.org:)Progression.xp_changed_event):void = external {}

        OnLevelChanged<epic_internal>(Event:(/Verse.org:)Progression.progression_level_changed_event):void = external {}

        TEST_GrantXP_DerivesLevelFromCurve<native_callable><epic_internal>():logic = external {}

        TEST_Curve_ZeroStepSkipsAndLeadingZeroStarts<native_callable><epic_internal>():logic = external {}

        TEST_Curve_NegativeStepCapsTrack<native_callable><epic_internal>():logic = external {}

        TEST_Curve_EmptyPinsLevelZero<native_callable><epic_internal>():logic = external {}

        TEST_GrantXP_NegativeAmounts<native_callable><epic_internal>():logic = external {}

        TEST_LifetimeXP_CountsEarnsNotLosses<native_callable><epic_internal>():logic = external {}

        TEST_Cap_DiscardPolicy<native_callable><epic_internal>():logic = external {}

        TEST_Cap_ClampsToCurveAndLowersPool<native_callable><epic_internal>():logic = external {}

        TEST_Cap_CurveMaxIsCeiling<native_callable><epic_internal>():logic = external {}

        TEST_RestoreStateSanitized_Policy<native_callable><epic_internal>():logic = external {}

        TEST_GetCurrentLevelProgress_Fraction<native_callable><epic_internal>():logic = external {}

        TEST_Events_SetupLevelCrossing<native_callable><epic_internal>():logic = external {}

        TEST_Events_VerifyLevelCrossing<native_callable><epic_internal>():logic = external {}

        TEST_Events_SetupCapDiscard<native_callable><epic_internal>():logic = external {}

        TEST_RestoreState_SetupSilent<native_callable><epic_internal>():logic = external {}

        TEST_Events_SetupSourceAttribution<native_callable><epic_internal>():logic = external {}

        TEST_Events_VerifySourceAttribution<native_callable><epic_internal>():logic = external {}

        TEST_RestoreState_VerifySilent<native_callable><epic_internal>():logic = external {}

        TEST_Events_SetupCapLower<native_callable><epic_internal>():logic = external {}

        TEST_Events_VerifyCapLower<native_callable><epic_internal>():logic = external {}

        TEST_Events_SetupDownwardCrossing<native_callable><epic_internal>():logic = external {}

        TEST_Events_VerifyDownwardCrossing<native_callable><epic_internal>():logic = external {}

        TEST_Events_SetupNonCrossing<native_callable><epic_internal>():logic = external {}

        TEST_Events_VerifyNonCrossing<native_callable><epic_internal>():logic = external {}

        TEST_Events_VerifyCapDiscard<native_callable><epic_internal>():logic = external {}