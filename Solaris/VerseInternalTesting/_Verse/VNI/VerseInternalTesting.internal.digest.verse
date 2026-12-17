# Verse path: /Fortnite.com/VerseInternalTesting
# Module import path: /Fortnite.com/VerseInternalTesting/PredictsTestProbes
PredictsTestProbes<public> := module:
    PredictsTestCheckpointOnParticlePlayState<native><epic_internal>(Component:any, Playing:logic, Name:string)<predicts>:void

# Module import path: /Fortnite.com/VerseInternalTesting/VerseFramework
VerseFramework<public> := module:
    using {/Verse.org/Assets}
    using {/Fortnite.com/Characters}
    PredictsTestIsRunnable<native><epic_internal>()<transacts><decides>:void

    PredictsTestReportEvent<native><epic_internal>()<transacts>:event(tuple())

    PredictsTestWatchContext<native><epic_internal>(ContextObject:any, ExpectedCount:int)<transacts>:void

    PredictsTestHaveClientsRegistered<native><epic_internal>(ContextObject:any)<transacts><decides>:void

    PredictsTestBeginApplyWait<native><epic_internal>(Obj:any)<transacts>:void

    PredictsTestHaveClientsApplied<native><epic_internal>(Obj:any)<transacts><decides>:void

    PredictsTestHasClientReachedCheckpoint<native><epic_internal>(Character:fort_character, Name:string)<transacts><decides>:void

    PredictsTestResetWaits<native><epic_internal>()<transacts>:void

    PredictsTestIsResimulatingFrame<native><epic_internal>()<reads><predicts>:logic

    verse_internal_testing_utils<native><epic_internal> := class<final>:
        HasServerCommandLineOption<native><epic_internal>(Option:string)<decides><reads>:void

    InjectTestInputKey<native><epic_internal>(Character:fort_character, KeyName:string, Pressed:logic)<transacts><decides>:void

    test_movement_mode<native><epic_internal> := enum:
        Falling
        Gliding
        Flying

    SetTestMovementMode<native><epic_internal>(Character:fort_character, Mode:test_movement_mode)<transacts><decides>:void

    SyncLoad<native><epic_internal>(Asset:asset):logic