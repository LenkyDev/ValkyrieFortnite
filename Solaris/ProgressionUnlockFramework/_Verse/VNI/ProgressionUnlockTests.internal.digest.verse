# Verse path: /UnrealEngine.com
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4300}
# Module import path: /UnrealEngine.com/ProgressionUnlockFrameworkTests
ProgressionUnlockFrameworkTests<epic_internal> := module:
    using {/Verse.org/SceneGraph}
    using {/Verse.org/Assets}
    using {/Verse.org/Presentation}
    using {/Verse.org/Simulation}
    using {/Verse.org}
    UnlockAtOffsetSeconds<epic_internal>:int = external {}

    @hide_in_editor
    test_unlock_a<epic_internal> := class((/Verse.org:)Progression.unlock):


    @hide_in_editor
    test_unlock_b<epic_internal> := class((/Verse.org:)Progression.unlock):


    @hide_in_editor
    test_unlock_c<epic_internal> := class((/Verse.org:)Progression.unlock):


    TestDisplayUnlockName<localizes><epic_internal>:message = external {}

    TestDisplayUnlockDescription<localizes><epic_internal>:message = external {}

    TestDisplayUnlockShortDescription<localizes><epic_internal>:message = external {}

    TestDisplayUnlockInstanceName<localizes><epic_internal>:message = external {}

    @hide_in_editor
    test_display_unlock<epic_internal> := class((/Verse.org:)Progression.unlock, has_description, has_icon):
        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

        var Icon<override>:texture = external {}

    @hide_in_editor
    test_unlock_collection<epic_internal> := class((/Verse.org:)Progression.unlock_collection):


    @hide_in_editor
    unlock_test_component<native><epic_internal> := class<final_super>(component):
        SecondOwner<native><epic_internal>:entity

        var CapturedOldTimes<epic_internal>:[]int = external {}

        var CapturedNewTimes<epic_internal>:[]int = external {}

        var CapturedSourceIsEntity<epic_internal>:[]logic = external {}

        var CapturedEventNamesUnlockUnderTest<epic_internal>:[]logic = external {}

        var CapturedForwardedNewTimes<epic_internal>:[]int = external {}

        var CapturedAdded<epic_internal>:[](/Verse.org:)Progression.unlock = external {}

        var CapturedRemoved<epic_internal>:[](/Verse.org:)Progression.unlock = external {}

        var UnlockUnderTest<epic_internal>:?(/Verse.org:)Progression.unlock = external {}

        var SecondUnlockUnderTest<epic_internal>:?(/Verse.org:)Progression.unlock = external {}

        var LoneUnlockUnderTest<epic_internal>:?(/Verse.org:)Progression.unlock = external {}

        var DisplayUnlockUnderTest<epic_internal>:?(/Verse.org:)Progression.unlock = external {}

        var CollectionUnderTest<epic_internal>:?(/Verse.org:)Progression.unlock_collection = external {}

        var SecondCollectionUnderTest<epic_internal>:?(/Verse.org:)Progression.unlock_collection = external {}

        var ExpectedTime<epic_internal>:int = external {}

        ClearCaptures<epic_internal>()<transacts>:void = external {}

        OnUnlockChanged<epic_internal>(Event:(/Verse.org:)Progression.unlock_changed_event):void = external {}

        OnForwardedUnlockChanged<epic_internal>(Event:(/Verse.org:)Progression.unlock_changed_event):void = external {}

        OnUnlockAdded<epic_internal>(Added:(/Verse.org:)Progression.unlock):void = external {}

        OnUnlockRemoved<epic_internal>(Removed:(/Verse.org:)Progression.unlock):void = external {}

        GetUnlockUnderTest<native_callable><epic_internal>():?(/Verse.org:)Progression.unlock = external {}

        GetSecondUnlockUnderTest<native_callable><epic_internal>():?(/Verse.org:)Progression.unlock = external {}

        GetLoneUnlockUnderTest<native_callable><epic_internal>():?(/Verse.org:)Progression.unlock = external {}

        GetDisplayUnlockUnderTest<native_callable><epic_internal>():?(/Verse.org:)Progression.unlock = external {}

        GetCollectionUnderTest<native_callable><epic_internal>():?(/Verse.org:)Progression.unlock_collection = external {}

        GetSecondCollectionUnderTest<native_callable><epic_internal>():?(/Verse.org:)Progression.unlock_collection = external {}

        TEST_Unlock_StartsLocked<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_StoresWholeSeconds<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_RepeatedUnlockKeepsFirstTime<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_LockReturnsToLocked<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_LockOnLockedChangesNothing<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_ClassPathNamesSubclass<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_SetupUnlockEvent<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_VerifyUnlockEvent<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_SetupLockEvent<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_VerifyLockEvent<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_SetupNoEventForNoChange<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_VerifyNoEventForNoChange<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_SetupSourceOnFromWrites<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_VerifySourceOnFromWrites<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_SetupOpenWithSubscriber<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_VerifyUnlockAtEvent<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_VerifyUnlockAtSameMomentNoEvent<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_SetupRestoreSilent<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_VerifyRestoreSilent<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_RestoreZeroLeavesLocked<native_callable><epic_internal>():logic = external {}

        TEST_Unlock_CreateForViewDirty<native_callable><epic_internal>():logic = external {}

        TEST_Display_Create<native_callable><epic_internal>():logic = external {}

        TEST_Display_CreateWithInstanceName<native_callable><epic_internal>():logic = external {}

        TEST_Display_BuildCollectionWithDisplayEntry<native_callable><epic_internal>():logic = external {}

        TEST_Collection_AddKeepsOrder<native_callable><epic_internal>():logic = external {}

        TEST_Collection_RefusedSecondInstance<native_callable><epic_internal>():logic = external {}

        TEST_Collection_SetupUnregisteredCollectionAndUnlock<native_callable><epic_internal>():logic = external {}

        TEST_Collection_AddHostHeldUnlockIsRefused<native_callable><epic_internal>():logic = external {}

        TEST_Collection_RefusedHeldElsewhere<native_callable><epic_internal>():logic = external {}

        TEST_Collection_RemoveKeepsMomentAndRefusesNonEntry<native_callable><epic_internal>():logic = external {}

        TEST_Collection_FindByClass<native_callable><epic_internal>():logic = external {}

        TEST_Collection_SetupForwardedEvent<native_callable><epic_internal>():logic = external {}

        TEST_Collection_RemoveThenWriteForwardedEvent<native_callable><epic_internal>():logic = external {}

        TEST_Collection_VerifyForwardedEventStopped<native_callable><epic_internal>():logic = external {}

        TEST_Collection_SetupAddedRemovedEvents<native_callable><epic_internal>():logic = external {}

        TEST_Collection_VerifyAddedRemovedEvents<native_callable><epic_internal>():logic = external {}

        TEST_Collection_SetupRegisteredEntries<native_callable><epic_internal>():logic = external {}

        TEST_Collection_VerifyRegisteredEntries<native_callable><epic_internal>():logic = external {}

        TEST_Collection_SetupRegisteredForAddRemove<native_callable><epic_internal>():logic = external {}

        TEST_Collection_AddRemoveWhileRegistered<native_callable><epic_internal>():logic = external {}

        TEST_Collection_VerifyAddRemoveWhileRegistered<native_callable><epic_internal>():logic = external {}

        TEST_Collection_UnregisterRegisteredEntries<native_callable><epic_internal>():logic = external {}

        TEST_Collection_VerifyUnregistered<native_callable><epic_internal>():logic = external {}

        TEST_Collection_ReregisterUnderSecondOwner<native_callable><epic_internal>():logic = external {}

        TEST_Collection_VerifyMovedToSecondOwner<native_callable><epic_internal>():logic = external {}

        TEST_Collection_BuildCollectionWithTwoEntries<native_callable><epic_internal>():logic = external {}

        TEST_Collection_SetupTwoCollectionsOfOneClass<native_callable><epic_internal>():logic = external {}

        TEST_Collection_VerifyTwoCollectionsOfOneClass<native_callable><epic_internal>():logic = external {}

        TEST_Collection_SetupTwoRegisteredCollectionsForMove<native_callable><epic_internal>():logic = external {}

        TEST_Collection_MoveUnlockBetweenCollections<native_callable><epic_internal>():logic = external {}

        TEST_Collection_VerifyMovedBetweenCollections<native_callable><epic_internal>():logic = external {}

        TEST_Replication_Setup<native_callable><epic_internal>():logic = external {}

        TEST_Replication_AddLoneUnlock<native_callable><epic_internal>():logic = external {}

        TEST_Replication_RemoveFirstUnlock<native_callable><epic_internal>():logic = external {}

        TEST_Replication_AddDisplayUnlock<native_callable><epic_internal>():logic = external {}

        TEST_Replication_ClearCollectionObservers<native_callable><epic_internal>():logic = external {}