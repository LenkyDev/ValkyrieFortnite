# Verse path: /UnrealEngine.com
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4300}
# Module import path: /UnrealEngine.com/ProgressionRewardFrameworkTests
ProgressionRewardFrameworkTests<epic_internal> := module:
    using {/Verse.org/Assets}
    using {/Verse.org/Presentation}
    using {/Verse.org}
    using {/Verse.org/Simulation}
    using {/Verse.org/SceneGraph}
    @hide_in_editor
    progression_rewards_received_notification_test_component<native><epic_internal> := class<final_super>(component):
        TestPlayer<native><epic_internal>:player

        OtherPlayer<native><epic_internal>:player

        var MaybePlayerRecipient<epic_internal>:?test_reward_recipient = external {}

        var MaybeOtherRecipient<epic_internal>:?test_reward_recipient = external {}

        var MaybeEntityRecipient<epic_internal>:?test_reward_recipient = external {}

        var MaybeUnregisteredRecipient<epic_internal>:?test_reward_recipient = external {}

        var Subscriptions<epic_internal>:[]cancelable = external {}

        var bListenerRan<epic_internal>:logic = external {}

        var bListenerPaidAgain<epic_internal>:logic = external {}

        OnRewardsReceivedPayAgain<epic_internal>(Roots:[](/Verse.org:)Progression.progression_reward_grant):void = external {}

        MakeSource<epic_internal>()<transacts>:(/Verse.org:)Progression.progression_reward_source = external {}

        TEST_RewardsReceivedNotification_Setup<native_callable><epic_internal>():logic = external {}

        TEST_RewardsReceivedNotification_Teardown<native_callable><epic_internal>():logic = external {}

        TEST_RewardsReceivedNotification_GrantToPlayer<native_callable><epic_internal>():logic = external {}

        TEST_RewardsReceivedNotification_GrantTwiceToPlayer<native_callable><epic_internal>():logic = external {}

        TEST_RewardsReceivedNotification_GrantAllToBothPlayers<native_callable><epic_internal>():logic = external {}

        TEST_RewardsReceivedNotification_GrantNestedToPlayer<native_callable><epic_internal>():logic = external {}

        TEST_RewardsReceivedNotification_GrantToTheTestEntity<native_callable><epic_internal>():logic = external {}

        TEST_RewardsReceivedNotification_VerifyTheTestEntityKeptOneRoot<native_callable><epic_internal>():logic = external {}

        TEST_RewardsReceivedNotification_GrantToOtherPlayerKeepingNone<native_callable><epic_internal>():logic = external {}

        TEST_RewardsReceivedNotification_VerifyTheOtherPlayerKeptNoRoot<native_callable><epic_internal>():logic = external {}

        TEST_RewardsReceivedNotification_GrantToOtherPlayerUnregistered<native_callable><epic_internal>():logic = external {}

        TEST_RewardsReceivedNotification_GrantToPlayerFromTestSource<native_callable><epic_internal>():logic = external {}

        TEST_RewardsReceivedNotification_GrantToPlayerWithListenerThatPaysAgain<native_callable><epic_internal>():logic = external {}

    @hide_in_editor
    test_coins_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        Amount<epic_internal>:int = external {}

        var bRefusesGrant<epic_internal>:logic = external {}

        RefuseErrors<epic_internal>:[](/Verse.org:)Progression.progression_reward_error = external {}

        CanGrant<override>()<reads>:result(void, [](/Verse.org:)Progression.progression_reward_error) = external {}

        var bRefusesRecipient<epic_internal>:logic = external {}

        CanReceive<override>(Recipient:(/Verse.org:)Progression.progression_reward_recipient)<reads>:result(void, [](/Verse.org:)Progression.progression_reward_error) = external {}

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_coins_reward_grant<epic_internal> := class((/Verse.org:)Progression.progression_reward_grant):
        Amount<epic_internal>:int = external {}

    @hide_in_editor
    test_refused_error<epic_internal> := class((/Verse.org:)Progression.progression_reward_error):


    @hide_in_editor
    test_counting_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        var GrantCalls<epic_internal>:int = external {}

        var PreviewCalls<epic_internal>:int = external {}

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_two_leaves_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_misbehaving_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        Stranger<epic_internal>:(/Verse.org:)Progression.progression_reward_recipient

        var StrangerGrant<epic_internal>:?(/Verse.org:)Progression.progression_reward_grant = external {}

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_self_nesting_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        var HookRuns<epic_internal>:int = external {}

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_met_requirement<epic_internal> := class((/Verse.org:)Progression.progression_reward_requirement):
        IsMet<override>(Owner:?entity)<decides><reads>:void = external {}

    @hide_in_editor
    test_unmet_requirement<epic_internal> := class((/Verse.org:)Progression.progression_reward_requirement):
        IsMet<override>(Owner:?entity)<decides><reads>:void = external {}

    @hide_in_editor
    test_entity_requirement<epic_internal> := class((/Verse.org:)Progression.progression_reward_requirement):
        Expected<epic_internal>:entity

        IsMet<override>(Owner:?entity)<decides><reads>:void = external {}

    @hide_in_editor
    test_reward_owner<epic_internal> := class((/Verse.org:)Progression.has_progression_rewards):
        var bRefusesAll<epic_internal>:logic = external {}

        RefuseErrors<epic_internal>:[](/Verse.org:)Progression.progression_reward_error = external {}

        CanReceive<override>(Recipient:(/Verse.org:)Progression.progression_reward_recipient, Reward:(/Verse.org:)Progression.progression_reward)<reads>:result(void, [](/Verse.org:)Progression.progression_reward_error) = external {}

    @hide_in_editor
    test_reward_recipient<epic_internal> := class((/Verse.org:)Progression.entity_progression_reward_recipient):
        var bRefusesCoins<epic_internal>:logic = external {}

        RefuseErrors<epic_internal>:[](/Verse.org:)Progression.progression_reward_error = external {}

        CanReceive<override>(Reward:(/Verse.org:)Progression.progression_reward)<reads>:result(void, [](/Verse.org:)Progression.progression_reward_error) = external {}

    @hide_in_editor
    test_bare_recipient<epic_internal> := class((/Verse.org:)Progression.progression_reward_recipient):


    @hide_in_editor
    test_nesting_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        var Nested<epic_internal>:?(/Verse.org:)Progression.progression_reward = external {}

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_reappending_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        var Kept<epic_internal>:?test_coins_reward_grant = external {}

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_mixing_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        Nested<epic_internal>:(/Verse.org:)Progression.progression_reward

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_self_granting_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        var bInnerRefused<epic_internal>:logic = external {}

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_context_keeping_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        var Kept<epic_internal>:?(/Verse.org:)Progression.progression_reward_grant_context = external {}

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_unpredictable_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_recording_grant<native><epic_internal> := class<final>((/Verse.org:)Progression.progression_reward_grant):
        bRefusesRecord<native><epic_internal>:logic = external {}

        bLosesRecord<native><epic_internal>:logic = external {}

        GetRecordCalls<native><epic_internal>()<reads>:int

        GetRecordedBatchSize<native><epic_internal>()<reads>:int

    @hide_in_editor
    test_recording_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        bRefusesRecord<epic_internal>:logic = external {}

        bLosesRecord<epic_internal>:logic = external {}

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_self_spawning_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_chain_granting_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    TestDisplayRewardName<localizes><epic_internal>:message = external {}

    TestDisplayRewardDescription<localizes><epic_internal>:message = external {}

    TestDisplayRewardShortDescription<localizes><epic_internal>:message = external {}

    TestDisplayGrantName<localizes><epic_internal>:message = external {}

    TestDisplayGrantDescription<localizes><epic_internal>:message = external {}

    TestDisplayGrantShortDescription<localizes><epic_internal>:message = external {}

    @hide_in_editor
    test_display_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward, has_description, has_icon):
        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

        var Icon<override>:texture = external {}

        bGrantNamesItself<epic_internal>:logic = external {}

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_display_grant<epic_internal> := class((/Verse.org:)Progression.progression_reward_grant, has_description):
        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

    @hide_in_editor
    test_reward_source<native><epic_internal> := class<final>((/Verse.org:)Progression.progression_reward_source):
        Entity<epic_internal>:?entity = external {}

        GetSourceId<override><native>()<reads>:string

        GetEntity<override>()<reads>:?entity = external {}

    @hide_in_editor
    progression_reward_test_component<native><epic_internal> := class<final_super>(component):
        SecondOwner<native><epic_internal>:entity

        var RecipientUnderTest<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var SecondRecipientUnderTest<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var RewardUnderTest<epic_internal>:?(/Verse.org:)Progression.progression_reward = external {}

        var ExpectedRoot<epic_internal>:?(/Verse.org:)Progression.progression_reward_grant = external {}

        var CapturedGrantRoots<epic_internal>:[](/Verse.org:)Progression.progression_reward_grant = external {}

        var CapturedReceivedBatches<epic_internal>:[][](/Verse.org:)Progression.progression_reward_grant = external {}

        ClearCaptures<epic_internal>()<transacts>:void = external {}

        OnRewardGranted<epic_internal>(Root:(/Verse.org:)Progression.progression_reward_grant):void = external {}

        OnRewardsReceived<epic_internal>(Roots:[](/Verse.org:)Progression.progression_reward_grant):void = external {}

        GetRecipientUnderTest<native_callable><epic_internal>():?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        GetSecondRecipientUnderTest<native_callable><epic_internal>():?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        GetRewardUnderTest<native_callable><epic_internal>():?(/Verse.org:)Progression.progression_reward = external {}

        GetExpectedRoot<native_callable><epic_internal>():?(/Verse.org:)Progression.progression_reward_grant = external {}

        TEST_Reward_GrantReturnsOneLeaf<native_callable><epic_internal>():logic = external {}

        TEST_Reward_CanGrantRefusalIsTheGuardsError<native_callable><epic_internal>():logic = external {}

        TEST_Reward_RefusedRecipient<native_callable><epic_internal>():logic = external {}

        TEST_Reward_GrantAllCollapsesDuplicates<native_callable><epic_internal>():logic = external {}

        TEST_Reward_GrantAllEmptyDoesNotRunTheHook<native_callable><epic_internal>():logic = external {}

        TEST_Reward_PreviewFlagsAndRunsOnPreview<native_callable><epic_internal>():logic = external {}

        TEST_Reward_PreviewRecipients<native_callable><epic_internal>():logic = external {}

        TEST_Reward_AddGrantRefusals<native_callable><epic_internal>():logic = external {}

        TEST_Reward_SetupGrantEvent<native_callable><epic_internal>():logic = external {}

        TEST_Reward_VerifyGrantEvent<native_callable><epic_internal>():logic = external {}

        TEST_Reward_SetupPreviewIsSilent<native_callable><epic_internal>():logic = external {}

        TEST_Reward_VerifyPreviewIsSilent<native_callable><epic_internal>():logic = external {}

        TEST_Reward_RewardCanReceiveRefusal<native_callable><epic_internal>():logic = external {}

        TEST_Reward_ReceiveRefusalIsTheGuardsError<native_callable><epic_internal>():logic = external {}

        TEST_Reward_AGrantIsAppendedOnce<native_callable><epic_internal>():logic = external {}

        TEST_Reward_SetupNativeGrant<native_callable><epic_internal>():logic = external {}

        TEST_Reward_VerifyNativeGrantPaid<native_callable><epic_internal>():logic = external {}

        TEST_Reward_CallInsideAConditionIsRefused<native_callable><epic_internal>():logic = external {}

        TEST_Reward_GrantFromOwnHookIsRefused<native_callable><epic_internal>():logic = external {}

        TEST_Reward_AKeptContextRefuses<native_callable><epic_internal>():logic = external {}

        TEST_Reward_SetupGrantChain<native_callable><epic_internal>():logic = external {}

        TEST_Reward_VerifyGrantChainStopped<native_callable><epic_internal>():logic = external {}

        TEST_Reward_SetupGrantAllEvent<native_callable><epic_internal>():logic = external {}

        TEST_Reward_VerifyGrantAllEvent<native_callable><epic_internal>():logic = external {}

        TEST_Tree_CompositeIsOneNodeWithLeaves<native_callable><epic_internal>():logic = external {}

        TEST_Tree_ThreeDeepIsOneRoot<native_callable><epic_internal>():logic = external {}

        TEST_Tree_SameRewardTwiceAsSiblingsPaysTwice<native_callable><epic_internal>():logic = external {}

        TEST_Tree_CycleIsSkipped<native_callable><epic_internal>():logic = external {}

        TEST_Tree_EmptyCompositeIsAnEmptyNode<native_callable><epic_internal>():logic = external {}

        TEST_Tree_SetupEmptyRootIsNotReceived<native_callable><epic_internal>():logic = external {}

        TEST_Tree_VerifyEmptyRootIsNotReceived<native_callable><epic_internal>():logic = external {}

        TEST_Tree_NestedRefusalAppendsNothing<native_callable><epic_internal>():logic = external {}

        TEST_Tree_SecondTopLevelLeafIsWrapped<native_callable><epic_internal>():logic = external {}

        TEST_Tree_SetupNestedGrantEvent<native_callable><epic_internal>():logic = external {}

        TEST_Tree_VerifyNestedGrantEvent<native_callable><epic_internal>():logic = external {}

        TEST_Tree_CompositePreviewIsOneNodeOfPreviews<native_callable><epic_internal>():logic = external {}

        TEST_Tree_PreviewCycleIsSkipped<native_callable><epic_internal>():logic = external {}

        TEST_Tree_MutualCycleIsSkipped<native_callable><epic_internal>():logic = external {}

        TEST_Tree_AppendAndNestShareOneNode<native_callable><epic_internal>():logic = external {}

        TEST_Tree_SetupEmptyNestedIsNotSignalled<native_callable><epic_internal>():logic = external {}

        TEST_Tree_VerifyEmptyNestedIsNotSignalled<native_callable><epic_internal>():logic = external {}

        TEST_Tree_GrantAllThroughACompositeWithARefusedRecipient<native_callable><epic_internal>():logic = external {}

        TEST_Tree_NestingStopsAtTheDepthLimit<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_AllPaysEveryWeightedEntry<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_ByWeightRangePaysInEntryOrder<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_UniformRangePaysInEntryOrder<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_NothingToPickPaysNothing<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_DuplicatesPayOneEntryManyTimes<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_RequirementGatesEntry<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_FirstMetAlternateSuppliesTheWeight<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_AlternateWithoutRequirementIsSkipped<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_PreviewCarriesEntries<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_GrantAllRollsOnce<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_RequirementAsksTheSourceEntityFirst<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_RequirementFallsBackToTheFirstRecipient<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_NoEntityLeavesOwnerRequirementsUnmet<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_SetupSeededRoll<native_callable><epic_internal>():logic = external {}

        TEST_Weighted_RangeAboveCeilingPaysTheCeiling<native_callable><epic_internal>():logic = external {}

        TEST_Owner_GrantRewardsPaysEveryReward<native_callable><epic_internal>():logic = external {}

        TEST_Owner_PreviewRecipientsKeysEachReward<native_callable><epic_internal>():logic = external {}

        TEST_Owner_PreviewGrantsPerRecipient<native_callable><epic_internal>():logic = external {}

        TEST_Owner_RefusalAndEmptyLists<native_callable><epic_internal>():logic = external {}

        TEST_Owner_RewardsCanBeSetLater<native_callable><epic_internal>():logic = external {}

        TEST_Display_SetupRewardNamesGrant<native_callable><epic_internal>():logic = external {}

        TEST_Display_SetupGrantNamesItself<native_callable><epic_internal>():logic = external {}

        TEST_Display_SetupWeightedPreview<native_callable><epic_internal>():logic = external {}

        TEST_Display_SetupUnknownPreview<native_callable><epic_internal>():logic = external {}

        TEST_Source_EntitySourceNamesItsEntity<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_SetupRegister<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_VerifyRegistered<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_SetupSecondUnderOneOwner<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_VerifySecondRefused<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_SetupUnregister<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_VerifyUnregistered<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_SetupTwoGrantsDelivered<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_VerifyTwoGrantsDelivered<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_SetupZeroReceivedGrants<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_VerifyZeroReceivedGrants<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_SetupNegativeReceivedGrants<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_SetupReceivedBySource<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_VerifyReceivedBySource<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_SetupTwoOwnersRegistered<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_FindRewardRecipientsKeepsTheOrderAsked<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_FindRewardRecipientsLeavesOutAnEntityWithNone<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_GrantRewardToEntities<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_VerifyGrantRewardToEntities<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_SetupWaitingRecipient<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_VerifyWaitingRecipientIsFound<native_callable><epic_internal>():logic = external {}

        TEST_Recipient_UnregisterWaitingRecipient<native_callable><epic_internal>():logic = external {}

        TEST_Record_SetupRecordingGrants<native_callable><epic_internal>():logic = external {}

        TEST_Record_VerifyRecordedInOneCall<native_callable><epic_internal>():logic = external {}

        TEST_Record_CanRecordGrantsRefusal<native_callable><epic_internal>():logic = external {}

        TEST_Record_SetupLostRecord<native_callable><epic_internal>():logic = external {}

        TEST_Record_VerifyLostRecordIsListed<native_callable><epic_internal>():logic = external {}