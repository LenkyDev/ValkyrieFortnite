# Verse path: /UnrealEngine.com
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4300}
# Module import path: /UnrealEngine.com/ProgressionCoreTests
ProgressionCoreTests<public> := module:
    using {/Verse.org/StateMachine}
    using {/Verse.org/SceneGraph}
    using {/Verse.org/Simulation}
    using {/Verse.org/Presentation}
    using {/Verse.org/Assets}
    using {/Verse.org}
    using {/UnrealEngine.com}
    @hide_in_editor
    manager_less_probe_objective<native><epic_internal> := class((/UnrealEngine.com:)Progression.progress_objective, (/Verse.org:)Progression.has_objective_contributors, has_icon, has_description):
        var OnActivateCallCount<native><epic_internal>:int = external {}

        var LastActivationContextWasSet<native><epic_internal>:logic = external {}

        var ContributorsAdded<native><epic_internal>:[]agent = external {}

        var ContributorsRemoved<native><epic_internal>:[]agent = external {}

        var OnCompleteCallCount<native><epic_internal>:int = external {}

        OnActivate<override><native>()<transacts>:void

        AddContributor<override>(Agent:agent)<transacts>:void = external {}

        RemoveContributor<override>(Agent:agent)<transacts>:void = external {}

        OnComplete<override><native>(Reason:(/Verse.org:)Progression.complete_objective_reason)<transacts>:void

    @hide_in_editor
    manager_less_e2e_component<native><epic_internal> := class<final_super>(component):
        var<private> Fixtures<native><epic_internal>:?progression_core_test_component = external {}

        var ProbeObjective<native><epic_internal>:?manager_less_probe_objective = external {}

        var TestReward<native><epic_internal>:?recording_reward = external {}

        var AgentA<native><epic_internal>:?agent = external {}

        var MembershipCountAtJoin<native><epic_internal>:int = external {}

        var GrantEventCount<native><epic_internal>:int = external {}

        var LastGrantEventReward<native><epic_internal>:?(/UnrealEngine.com:)Progression.quest_reward = external {}

        var LastGrantEventParticipants<native><epic_internal>:[](/Verse.org:)Progression.quest_participant = external {}

        var LastGrantEventOrder<native><epic_internal>:int = external {}

        var ObjectiveProgressEventCount<native><epic_internal>:int = external {}

        var ObjectiveCompleteEventCount<native><epic_internal>:int = external {}

        var ParticipantCompleteEventCount<native><epic_internal>:int = external {}

        var QuestCompleteAfterFirstProgress<native><epic_internal>:logic = external {}

        var QuestCompleteAtEnd<native><epic_internal>:logic = external {}

        var NoContextHandleCount<native><epic_internal>:int = external {}

        var NoContextProgress<native><epic_internal>:float = external {}

        var DeactivatedHandleCount<native><epic_internal>:int = external {}

        var ReactivatedHandleCount<native><epic_internal>:int = external {}

        var ReactivatedProgress<native><epic_internal>:float = external {}

        var AbandonedHandleCount<native><epic_internal>:int = external {}

        var AbandonedProgress<native><epic_internal>:float = external {}

        var NoContextQuestActive<native><epic_internal>:logic = external {}

        var CompletionCheckRan<native><epic_internal>:logic = external {}

        MakeProbeObjective<epic_internal>(RequiredProgress:float)<transacts>:manager_less_probe_objective = external {}

        TEST_E2E_ManagerLess_InternalFlow_ProgressToGrant<native_callable><epic_internal>():logic = external {}

        TEST_E2E_ManagerLess_NoContext_ConditionalRegistersOnJoinedContributor<native_callable><epic_internal>():logic = external {}

        OnRewardGrantEventFired<epic_internal>(Data:(/UnrealEngine.com:)Progression.quest_reward_grant_event_data)<transacts>:void = external {}

        OnObjectiveProgressed<epic_internal>(Objective:(/Verse.org:)Progression.objective)<transacts>:void = external {}

        OnObjectiveCompleted<epic_internal>(Data:(/Verse.org:)Progression.objective_complete_event_data)<transacts>:void = external {}

        OnParticipantCompleted<epic_internal>(Data:(/Verse.org:)Progression.quest_membership_complete_event_data)<transacts>:void = external {}

    @hide_in_editor
    test_reward_cheat_other_recipient<epic_internal> := class((/Verse.org:)Progression.entity_progression_reward_recipient):


    @hide_in_editor
    progression_core_reward_cheat_test_component<native><epic_internal> := class<final_super>(component):
        TestPlayer<native><epic_internal>:player

        OtherPlayer<native><epic_internal>:player

        var MaybePlayerRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybeOtherRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybePlayerTrack<epic_internal>:?test_progression_level_track = external {}

        var MaybeOtherTrack<epic_internal>:?test_progression_level_track = external {}

        var MaybeOtherClassTrack<epic_internal>:?test_other_progression_level_track = external {}

        var MaybePlayerCollection<epic_internal>:?test_reward_unlock_collection = external {}

        var MaybeOtherCollection<epic_internal>:?test_reward_unlock_collection = external {}

        var MaybePlayerUnlock<epic_internal>:?test_reward_unlock = external {}

        var MaybeOtherUnlock<epic_internal>:?test_reward_unlock = external {}

        var MaybeLevelReward<epic_internal>:?test_counting_progression_reward = external {}

        var MaybeRefusingLevelReward<epic_internal>:?test_counting_progression_reward = external {}

        OtherClassTrackXP<epic_internal>()<reads>:int = external {}

        ReceivedGrantCount<epic_internal>(MaybeRecipient:?(/Verse.org:)Progression.entity_progression_reward_recipient)<reads>:int = external {}

        TEST_ProgressionCoreRewardCheat_Setup<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionCoreRewardCheat_Teardown<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionCoreRewardCheat_EnrollPlayer<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionCoreRewardCheat_AddSecondTrack<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionCoreRewardCheat_ReachLevelTwo<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionCoreRewardCheat_VerifyXPPaid<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionCoreRewardCheat_VerifyOtherPlayerXPPaid<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionCoreRewardCheat_VerifyNothingPaid<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionCoreRewardCheat_VerifyUnlockOpened<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionCoreRewardCheat_VerifyUnlockLocked<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionCoreRewardCheat_VerifyLevelRewardPaid<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionCoreRewardCheat_VerifyLevelRewardPaidToOtherPlayerAlone<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionCoreRewardCheat_VerifyLevelPaidByCheatAndByCrossing<native_callable><epic_internal>():logic = external {}

    RewardGrantViewDisplayLevelName<localizes><epic_internal>:message = external {}

    RewardGrantViewDisplayLevelDescription<localizes><epic_internal>:message = external {}

    RewardGrantViewDisplayLevelShortDescription<localizes><epic_internal>:message = external {}

    RewardGrantViewDisplayUnlockName<localizes><epic_internal>:message = external {}

    RewardGrantViewDisplayUnlockDescription<localizes><epic_internal>:message = external {}

    RewardGrantViewDisplayUnlockShortDescription<localizes><epic_internal>:message = external {}

    RewardGrantViewDisplayXPRewardName<localizes><epic_internal>:message = external {}

    RewardGrantViewDisplayXPRewardDescription<localizes><epic_internal>:message = external {}

    RewardGrantViewDisplayXPRewardShortDescription<localizes><epic_internal>:message = external {}

    RewardGrantViewDisplayUnlockRewardName<localizes><epic_internal>:message = external {}

    RewardGrantViewDisplayUnlockRewardDescription<localizes><epic_internal>:message = external {}

    RewardGrantViewDisplayUnlockRewardShortDescription<localizes><epic_internal>:message = external {}

    @hide_in_editor
    test_grant_view_display_progression_level<epic_internal> := class((/Verse.org:)Progression.progression_level, has_description):
        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

    @hide_in_editor
    test_grant_view_display_unlock<epic_internal> := class((/Verse.org:)Progression.unlock, has_description):
        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

    @hide_in_editor
    test_grant_view_display_xp_progression_reward<epic_internal> := class((/UnrealEngine.com:)Progression.xp_progression_reward, has_description):
        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

    @hide_in_editor
    test_grant_view_display_unlock_progression_reward<epic_internal> := class((/UnrealEngine.com:)Progression.Unlocks.unlock_progression_reward, has_description):
        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

    @hide_in_editor
    progression_core_reward_grant_view_display_test_component<native><epic_internal> := class<final_super>(component):
        TestPlayer<native><epic_internal>:player

        var MaybePlayerRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        GrantToPlayer<epic_internal>(Reward:(/Verse.org:)Progression.progression_reward):logic = external {}

        TEST_RewardGrantViewDisplay_Setup<native_callable><epic_internal>():logic = external {}

        TEST_RewardGrantViewDisplay_Teardown<native_callable><epic_internal>():logic = external {}

        TEST_RewardGrantViewDisplay_GrantXPIntoDisplayLevel<native_callable><epic_internal>():logic = external {}

        TEST_RewardGrantViewDisplay_GrantXPIntoPlainLevel<native_callable><epic_internal>():logic = external {}

        TEST_RewardGrantViewDisplay_GrantUnlockOfDisplayUnlock<native_callable><epic_internal>():logic = external {}

        TEST_RewardGrantViewDisplay_GrantUnlockOfPlainUnlock<native_callable><epic_internal>():logic = external {}

    @hide_in_editor
    test_ecosystem_entitlement<native><epic_internal> := class((/UnrealEngine.com:)Progression.ecosystem_entitlement):


    @hide_in_editor
    progression_test_quest<native><epic_internal> := class((/UnrealEngine.com:)Progression.basic_quest, has_icon, has_description):
        ReHome<epic_internal>(InCollection:(/Verse.org:)Progression.quest_collection)<transacts>:void = external {}

        WireRewards<epic_internal>(InRewards:[](/UnrealEngine.com:)Progression.quest_reward)<transacts>:void = external {}

        WireObjective<epic_internal>(InObjective:(/Verse.org:)Progression.objective)<transacts>:void = external {}

    MakeTestQuestWithRewards<epic_internal>(Objective:(/Verse.org:)Progression.objective, Rewards:[](/UnrealEngine.com:)Progression.quest_reward)<transacts>:progression_test_quest = external {}

    MakeTestQuest<epic_internal>(Objective:(/Verse.org:)Progression.objective)<transacts>:progression_test_quest = external {}

    @hide_in_editor
    granted_progression_test_quest<epic_internal> := class<concrete>(progression_test_quest):
        var Icon<override>:texture = external {}

        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

        var Objective<override>:(/Verse.org:)Progression.objective = external {}

        var Collection<override>:(/Verse.org:)Progression.quest_collection = external {}

    @hide_in_editor
    archetype_conditional_test_quest<epic_internal> := class<concrete>(progression_test_quest):
        var Icon<override>:texture = external {}

        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

        var Objective<override>:(/Verse.org:)Progression.objective = external {}

        var Collection<override>:(/Verse.org:)Progression.quest_collection = external {}

    @hide_in_editor
    progression_bare_quest<native><epic_internal> := class((/Verse.org:)Progression.quest):


    @hide_in_editor
    progression_test_participant<native><epic_internal> := class((/Verse.org:)Progression.quest_participant):


    @hide_in_editor
    test_conditional<native><epic_internal> := class<concrete><epic_internal>((/UnrealEngine.com:)Progression.gameplay_conditional):
        OnInitialization<override>(ContextAnchor:entity):void = external {}

        OnInvalidation<override>():void = external {}

        OnParticipantAdded<override>(Participant:entity):void = external {}

        OnParticipantRemoved<override>(Participant:entity):void = external {}

    @hide_in_editor
    test_progression_verb_filter<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.verb_filter(scene_event)):
        GetEventType<override>()<computes>:subtype(scene_event) = external {}

        Evaluate<override>(Event:scene_event)<decides><reads>:void = external {}

        GetDelta<override>(Event:scene_event)<reads>:float = external {}

    @hide_in_editor
    test_progression_scene_event<native><epic_internal> := class(scene_event):


    @hide_in_editor
    conforming_objective_state<native><epic_internal> := class((/UnrealEngine.com:)Progression.objective_machine_state):
        var OnEnterCalledFlag<native><epic_internal>:logic = external {}

        var OnExitCalledFlag<native><epic_internal>:logic = external {}

        OnEnter<override><native>():void

        OnExit<override><native>():void

    @hide_in_editor
    gated_progress_objective<epic_internal> := class((/UnrealEngine.com:)Progression.progress_objective, has_icon, has_description):
        var ProgressAllowed<epic_internal>:logic = external {}

        CanProgress<override>()<decides><reads>:void = external {}

        SetProgressAllowed<epic_internal>(InAllowed:logic)<transacts>:void = external {}

    @hide_in_editor
    nested_lifecycle_recorder<native><epic_internal> := class((/Verse.org:)Progression.objective, (/Verse.org:)Progression.has_objective_contributors, has_icon, has_description):
        var CompletedFlag<native><epic_internal>:logic = external {}

        var OnActivateCalledFlag<native><epic_internal>:logic = external {}

        var OnDeactivateCalledFlag<native><epic_internal>:logic = external {}

        var AddContributorCallCount<native><epic_internal>:int = external {}

        var RemoveContributorCallCount<native><epic_internal>:int = external {}

        var OnActivateCallCount<native><epic_internal>:int = external {}

        var OnDeactivateCallCount<native><epic_internal>:int = external {}

        var LastActivationContextWasSet<native><epic_internal>:logic = external {}

        var LastActivationContext<native><epic_internal>:?entity = external {}

        GetProgress<override><native>()<reads>:message

        MarkComplete<native><epic_internal>()<transacts>:void

        OnActivate<override><native>()<transacts>:void

        OnDeactivate<override><native>()<transacts>:void

        AddContributor<override>(Agent:agent)<transacts>:void = external {}

        RemoveContributor<override>(Agent:agent)<transacts>:void = external {}

    @hide_in_editor
    context_recording_progress_objective<native><epic_internal> := class((/UnrealEngine.com:)Progression.progress_objective, (/Verse.org:)Progression.has_objective_contributors, has_icon, has_description):
        var OnActivateCallCount<native><epic_internal>:int = external {}

        var LastActivationContextWasSet<native><epic_internal>:logic = external {}

        var LastActivationContext<native><epic_internal>:?entity = external {}

        var OnCompleteCallCount<native><epic_internal>:int = external {}

        var AddContributorCallCount<native><epic_internal>:int = external {}

        var RemoveContributorCallCount<native><epic_internal>:int = external {}

        OnActivate<override><native>()<transacts>:void

        OnComplete<override><native>(Reason:(/Verse.org:)Progression.complete_objective_reason)<transacts>:void

        AddContributor<override>(Agent:agent)<transacts>:void = external {}

        RemoveContributor<override>(Agent:agent)<transacts>:void = external {}

    @hide_in_editor
    recording_reward<native><epic_internal> := class((/UnrealEngine.com:)Progression.quest_reward):
        var GrantedParticipants<native><epic_internal>:[](/Verse.org:)Progression.quest_participant = external {}

        var GrantRewardCallCount<native><epic_internal>:int = external {}

        var GrantRewardOrder<native><epic_internal>:int = external {}

        OnGrant<override><native>(EligibleMemberships:[](/Verse.org:)Progression.quest_membership)<transacts>:void

    @hide_in_editor
    contributor_counting_conditional_objective<native><epic_internal> := class((/UnrealEngine.com:)Progression.conditional_objective, has_icon, has_description):
        var OnContributorAddedCallCount<native><epic_internal>:int = external {}

        var OnContributorRemovedCallCount<native><epic_internal>:int = external {}

        AddContributor<override>(Agent:agent)<transacts>:void = external {}

        RemoveContributor<override>(Agent:agent)<transacts>:void = external {}

    @hide_in_editor
    (/UnrealEngine.com/ProgressionCoreTests:)pure_verse_test_objective<epic_internal> := class((/Verse.org:)Progression.objective):
        GetProgress<override>()<reads>:message = external {}

    @hide_in_editor
    (/UnrealEngine.com/ProgressionCoreTests:)verse_only_contributor_objective<epic_internal> := class((/UnrealEngine.com:)Progression.progress_objective, (/Verse.org:)Progression.has_objective_contributors):


    @hide_in_editor
    claim_test_modular_quest<epic_internal> := class((/UnrealEngine.com:)Progression.modular_quest):
        WireRewards<epic_internal>(InRewards:[](/UnrealEngine.com:)Progression.quest_reward)<transacts>:void = external {}

    @hide_in_editor
    test_veto_objective_error<epic_internal> := class((/Verse.org:)Progression.objective_error):


    MakeTestVetoObjectiveErrorResult<native_callable><epic_internal>():result(void, [](/Verse.org:)Progression.objective_error) = external {}

    @hide_in_editor
    veto_guards_restore_test_quest<native><epic_internal> := class((/UnrealEngine.com:)Progression.basic_quest, has_icon, has_description):
        var Allow<native><epic_internal>:logic = external {}

        var OnActivateCallCount<native><epic_internal>:int = external {}

        var OnCompleteCallCount<native><epic_internal>:int = external {}

        SetAllow<epic_internal>(InAllow:logic)<transacts>:void = external {}

        CanActivate<override><native>()<reads>:result(void, [](/Verse.org:)Progression.objective_error)

        CanComplete<override><native>(Reason:(/Verse.org:)Progression.complete_objective_reason)<reads>:result(void, [](/Verse.org:)Progression.objective_error)

        OnActivate<override><native>()<transacts>:void

        OnComplete<override><native>(Reason:(/Verse.org:)Progression.complete_objective_reason)<transacts>:void

        WireRewards<epic_internal>(InRewards:[](/UnrealEngine.com:)Progression.quest_reward)<transacts>:void = external {}

    @hide_in_editor
    rewarded_restore_test_quest<native><epic_internal> := class((/UnrealEngine.com:)Progression.basic_quest, has_icon, has_description):
        ReHome<epic_internal>(InCollection:(/Verse.org:)Progression.quest_collection)<transacts>:void = external {}

    @hide_in_editor
    gated_activate_objective<epic_internal> := class((/UnrealEngine.com:)Progression.progress_objective):
        var ActivateAllowed<epic_internal>:logic = external {}

        VetoErrors<epic_internal>:[](/Verse.org:)Progression.objective_error = external {}

        CanActivate<override>()<reads>:result(void, [](/Verse.org:)Progression.objective_error) = external {}

        SetActivateAllowed<epic_internal>(InAllowed:logic)<transacts>:void = external {}

    @hide_in_editor
    gated_activate_lifecycle_recorder<epic_internal> := class(nested_lifecycle_recorder):
        var ActivateAllowed<epic_internal>:logic = external {}

        VetoErrors<epic_internal>:[](/Verse.org:)Progression.objective_error = external {}

        CanActivate<override>()<reads>:result(void, [](/Verse.org:)Progression.objective_error) = external {}

    @hide_in_editor
    nonchaining_guard_test_quest<epic_internal> := class(progression_test_quest):
        CanActivate<override>()<reads>:result(void, [](/Verse.org:)Progression.objective_error) = external {}

    @hide_in_editor
    empty_veto_objective<epic_internal> := class((/UnrealEngine.com:)Progression.progress_objective):
        EmptyVetoErrors<epic_internal>:[](/Verse.org:)Progression.objective_error = external {}

        CanActivate<override>()<reads>:result(void, [](/Verse.org:)Progression.objective_error) = external {}

    @hide_in_editor
    rebinding_objective<epic_internal> := class((/UnrealEngine.com:)Progression.progress_objective):
        var RebindQuest<epic_internal>:?progression_test_quest = external {}

        var RebindTarget<epic_internal>:?(/Verse.org:)Progression.objective = external {}

        Arm<epic_internal>(InQuest:progression_test_quest, InTarget:(/Verse.org:)Progression.objective)<transacts>:void = external {}

        OnDeactivate<override>()<transacts>:void = external {}

    @hide_in_editor
    test_reward_veto_error<epic_internal> := class((/UnrealEngine.com:)Progression.quest_reward_error):


    @hide_in_editor
    refusing_grant_reward<epic_internal> := class(recording_reward):
        VetoErrors<epic_internal>:[](/UnrealEngine.com:)Progression.quest_reward_error = external {}

        CanGrant<override>()<reads>:result(void, [](/UnrealEngine.com:)Progression.quest_reward_error) = external {}

    ProgressViewTestDisplayName<localizes><epic_internal>:message = external {}

    ProgressViewTestDescription<localizes><epic_internal>:message = external {}

    ProgressViewTestShortDescription<localizes><epic_internal>:message = external {}

    PureVerseObjectiveProgressText<localizes><epic_internal>:message = external {}

    FilterClaimErrorsByType<epic_internal>(Items:[](/UnrealEngine.com:)Progression.claim_reward_error, error_type:castable_subtype((/UnrealEngine.com:)Progression.claim_reward_error))<transacts>:[]error_type = external {}

    @hide_in_editor
    progression_core_test_component<native><epic_internal> := class<final_super>(component):
        var<private> TestManagerComponent<native><epic_internal>:?(/Verse.org:)Progression.quest_manager_component = external {}

        MakeProgressObjective<epic_internal>(Progress:float, RequiredProgress:float)<transacts>:(/UnrealEngine.com:)Progression.progress_objective = external {}

        MakeCompositeObjective<epic_internal>(Objectives:[](/Verse.org:)Progression.objective, RequiredCount:int)<transacts>:(/UnrealEngine.com:)Progression.composite_objective = external {}

        MakeSequentialObjective<epic_internal>(Objectives:[](/Verse.org:)Progression.objective)<transacts>:(/UnrealEngine.com:)Progression.sequential_objective = external {}

        MakeTimedObjective<epic_internal>(Objective:(/Verse.org:)Progression.objective, TimeLimit:float)<transacts>:(/UnrealEngine.com:)Progression.timed_objective = external {}

        MakeConditionalObjective<epic_internal>(Progress:float, RequiredProgress:float, Conditionals:[]concrete_subtype((/UnrealEngine.com:)Progression.gameplay_conditional))<transacts>:(/UnrealEngine.com:)Progression.conditional_objective = external {}

        MakeContributorCountingConditionalObjective<epic_internal>(Progress:float, RequiredProgress:float, Conditionals:[]concrete_subtype((/UnrealEngine.com:)Progression.gameplay_conditional))<transacts>:contributor_counting_conditional_objective = external {}

        MakeNestedLifecycleRecorder<epic_internal>()<transacts>:nested_lifecycle_recorder = external {}

        MakeContextRecordingProgressObjective<epic_internal>(Progress:float, RequiredProgress:float)<transacts>:context_recording_progress_objective = external {}

        MakeVerseOnlyContributorObjective<epic_internal>()<transacts>:(/UnrealEngine.com/ProgressionCoreTests:)verse_only_contributor_objective = external {}

        MakeRecordingReward<epic_internal>()<transacts>:recording_reward = external {}

        MakeAgentParticipant<native><epic_internal>()<transacts>:(/Verse.org:)Progression.agent_quest_participant

        MakeSecondAgentParticipant<native><epic_internal>()<transacts>:(/Verse.org:)Progression.agent_quest_participant

        HasTwoDistinctAgents<native><epic_internal>()<transacts>:logic

        var<private> GrantEventCount<native><epic_internal>:int = external {}

        var<private> LastGrantEventReward<native><epic_internal>:?(/UnrealEngine.com:)Progression.quest_reward = external {}

        var<private> LastGrantEventParticipants<native><epic_internal>:[](/Verse.org:)Progression.quest_participant = external {}

        var<private> LastGrantEventOrder<native><epic_internal>:int = external {}

        ResetGrantEventRecorders<epic_internal>()<transacts>:void = external {}

        NextEventOrder<native><epic_internal>()<transacts>:int

        ResetEventOrder<native><epic_internal>()<transacts>:void

        OnRewardGrantEventFired<epic_internal>(Data:(/UnrealEngine.com:)Progression.quest_reward_grant_event_data)<transacts>:void = external {}

        MakeStateMachineObjective<epic_internal>((local:)StateMachine:state_machine, CompletionStates:[](/UnrealEngine.com:)Progression.objective_machine_state)<transacts>:(/UnrealEngine.com:)Progression.state_machine_objective = external {}

        MakeStateMachineObjectiveWithStates<epic_internal>((local:)StateMachine:state_machine, CompletionStates:[](/UnrealEngine.com:)Progression.objective_machine_state, States:[](/UnrealEngine.com:)Progression.objective_machine_state)<transacts>:(/UnrealEngine.com:)Progression.state_machine_objective = external {}

        TEST_ContextualReactions_Cleanup<native_callable><epic_internal>():logic = external {}

        TEST_ConditionalVerbs_ContributorLifecycle<native_callable><epic_internal>():logic = external {}

        TEST_ConditionalVerbs_OnInvalidationCleanup<native_callable><epic_internal>():logic = external {}

        TEST_ConditionalVerbs_RegistrationPathsFireExpectedCounts<native_callable><epic_internal>():logic = external {}

        TEST_ReactionsCache_InvalidateUnregistersHandle<native_callable><epic_internal>():logic = external {}

        TEST_ReactionsCache_EmptyReactionsNoOp<native_callable><epic_internal>():logic = external {}

        TEST_ConditionalVerbs_MultipleBroadcastsMultipleCallbacks<native_callable><epic_internal>():logic = external {}

        TEST_ConditionalVerbs_NoBroadcastAfterInvalidation<native_callable><epic_internal>():logic = external {}

        TEST_StateMachineObjective_IsComplete_InCompletionState<native_callable><epic_internal>():logic = external {}

        TEST_StateMachineObjective_IsComplete_NotInCompletionState<native_callable><epic_internal>():logic = external {}

        TEST_ObjectiveMachineState_SetObjectiveWritesTheField<native_callable><epic_internal>():logic = external {}

        TEST_ClaimRewardError_SubtypeCastNamesTheConcreteError<native_callable><epic_internal>()<transacts>:logic = external {}

        TEST_ClaimRewards_VetoRecloses_LaterGrantRewardsPaysNothing<native_callable><epic_internal>():logic = external {}

        TEST_ClaimRewards_NotReadyError_PayloadNamesTheSubtype<native_callable><epic_internal>()<transacts>:logic = external {}

        TEST_StateMachineObjective_GetProgress_DelegatesToCurrentState<native_callable><epic_internal>():logic = external {}

        TEST_StateMachineObjective_CompletionEvent_Fires<native_callable><epic_internal>():logic = external {}

        TEST_ObjectiveState_ConformingSuperCallsPass<native_callable><epic_internal>():logic = external {}

        TEST_StateMachine_CompletionStates_SatisfyOnMatch<native_callable><epic_internal>():logic = external {}

        TEST_StateMachineObjective_UpdateCurrentState_Syncs<native_callable><epic_internal>():logic = external {}

        TEST_StateMachineObjective_StateChange_MovesContributorsToNewState<native_callable><epic_internal>():logic = external {}

        TEST_StateMachineObjective_StateChange_NoLeafStateWithdrawsContributors<native_callable><epic_internal>():logic = external {}

        TEST_ConditionalObjective_OnActivate_RegistersConditionals<native_callable><epic_internal>():logic = external {}

        TEST_ConditionalObjective_OnConditionalExecuted_AddsProgress<native_callable><epic_internal>():logic = external {}

        TEST_ConditionalObjective_OnDeactivate_UnregistersHandles<native_callable><epic_internal>():logic = external {}

        TEST_ConditionalObjective_QuestComplete_UnregistersHandles<native_callable><epic_internal>():logic = external {}

        TEST_ConditionalObjective_DoubleAdd_UnenrollsOnLastRemove<native_callable><epic_internal>():logic = external {}

        TEST_Progress_AddProgress_ClampsToZeroAndRequiredCount<native_callable><epic_internal>():logic = external {}

        TEST_Progress_SetProgress_ClampsToZeroAndRequiredCount<native_callable><epic_internal>():logic = external {}

        TEST_Progress_SetRequiredCount_AcceptsZeroAndClampsNegative<native_callable><epic_internal>():logic = external {}

        TEST_Progress_IsComplete_WhenProgressReachesRequiredCount<native_callable><epic_internal>():logic = external {}

        TEST_Progress_BoundaryCrossing_FiresProgressAndCompleteEvents<native_callable><epic_internal>():logic = external {}

        TEST_Objective_CompleteEvent_RepeatsOnReCompletion<native_callable><epic_internal>():logic = external {}

        TEST_Objective_State_IsCompleteInsideCompleteEventHandler<native_callable><epic_internal>():logic = external {}

        TEST_Progress_ProgressEvent_FiresOnAddProgress<native_callable><epic_internal>():logic = external {}

        TEST_Progress_ProgressEvent_NoFireOnNoOpAdds<native_callable><epic_internal>():logic = external {}

        TEST_Progress_ProgressEvent_SetProgressFiresOnChangeOnly<native_callable><epic_internal>():logic = external {}

        TEST_Progress_ProgressEvent_SetRequiredCountFiresOnReclampOnly<native_callable><epic_internal>():logic = external {}

        TEST_Progress_ProgressEvent_ListenerMutates_HandlerSelfTerminatesWithoutCrash<native_callable><epic_internal>():logic = external {}

        TEST_Progress_ProgressEvent_ListenerCompletes_BothEventsFireAndQuestCompletes<native_callable><epic_internal>():logic = external {}

        TEST_Progress_CanProgress_BlocksSetProgressWhenDenied<native_callable><epic_internal>():logic = external {}

        TEST_Progress_CanProgress_AllowsAddProgressAfterReEnable<native_callable><epic_internal>():logic = external {}

        TEST_Composite_RequiredCountZero_MeansAll<native_callable><epic_internal>():logic = external {}

        TEST_Composite_RequiredCountN_CompleteWhenNChildrenComplete<native_callable><epic_internal>():logic = external {}

        TEST_Composite_SubObjectiveCompletion_Propagates<native_callable><epic_internal>():logic = external {}

        TEST_Composite_Nested_Composite_Satisfies<native_callable><epic_internal>():logic = external {}

        TEST_Composite_AlreadyCompleteChildren_ActivationDoesNotResubscribe<native_callable><epic_internal>():logic = external {}

        TEST_Composite_ChildCompletesDuringActivation_LaterChildNotSubscribed<native_callable><epic_internal>():logic = external {}

        TEST_Composite_RequiredCountZero_SurvivesActivationAndRoundTrip<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_OrderEnforced<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_AdvancesPastPreCompletedChildren<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_CurrentStageIndex_StaysAtLast<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_OnActivate_InitializesAutoMonitoring<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_CompleteEventAdvances<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_CompletedRoundTrip_StaysComplete<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_EmptyRoundTrip<native_callable><epic_internal>():logic = external {}

        TEST_Composite_NestedCompletedSequentialRoundTrip_StaysComplete<native_callable><epic_internal>():logic = external {}

        TEST_Timed_UpdateTimeRemaining_Decrements<native_callable><epic_internal>():logic = external {}

        TEST_Timed_TimeExpiredEvent_FiresOnce<native_callable><epic_internal>():logic = external {}

        TEST_Timed_CompletionLatch_OnInnerCompleteBeforeExpiry<native_callable><epic_internal>():logic = external {}

        TEST_Timed_Deactivation_KeepsLatch<native_callable><epic_internal>():logic = external {}

        TEST_Timed_TimeLimitSeedsBudget_ExpiryBlocksLateCompletion<native_callable><epic_internal>():logic = external {}

        var<private> CommitProbeTimed<native><epic_internal>:?(/UnrealEngine.com:)Progression.timed_objective = external {}

        var TimeExpiredCommitProbeCount<native><epic_internal>:int = external {}

        var TimeExpiredCommitProbeOrder<native><epic_internal>:int = external {}

        var TimeExpiredCountInsideTransaction<native><epic_internal>:int = external {}

        var TimeExpiredInsideTransactionOrder<native><epic_internal>:int = external {}

        var TimeExpiredCommitPathTaken<native><epic_internal>:logic = external {}

        var<private> CommitProbeAlwaysTrue<native><epic_internal>:logic = external {}

        SetUpTimeExpiredCommitProbe<native_callable><epic_internal>():logic = external {}

        PumpTimedPastExpiryInsideTransaction<native_callable><epic_internal>():logic = external {}

        PumpAndRecordInsideTransaction<epic_internal>()<transacts><decides>:void = external {}

        OnTimeExpiredCommitProbe<epic_internal>(Obj:(/UnrealEngine.com:)Progression.timed_objective)<transacts>:void = external {}

        TEST_Composite_LifecyclePropagatesToAllChildren_Once<native_callable><epic_internal>():logic = external {}

        TEST_Composite_ContributorReachesVerseOnlyChild<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_LifecyclePropagatesToCurrentChildOnly<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_DeactivateWhileJoined_NoAbandon<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_Advance_CyclesContributors<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_InitAdvance_HandsOffContributors<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_JoinBeforeActivate_NoPreComplete_NoSpuriousCycle<native_callable><epic_internal>():logic = external {}

        TEST_Composite_DeactivateWhileJoined_NoAbandon<native_callable><epic_internal>():logic = external {}

        TEST_Composite_JoinBeforeActivate_NoDoubleJoin<native_callable><epic_internal>():logic = external {}

        TEST_Timed_LifecyclePropagatesToInner_Once<native_callable><epic_internal>():logic = external {}

        TEST_Timed_DeactivateWhileJoined_NoAbandon<native_callable><epic_internal>():logic = external {}

        TEST_Timed_JoinBeforeActivate_NoDoubleJoin<native_callable><epic_internal>():logic = external {}

        TEST_Timed_NestedConditional_EnrolsPushedContributorPerAgent<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_NonContributorObjective_RoutesNothingAndDoesNotError<native_callable><epic_internal>():logic = external {}

        TEST_Composite_NestedQuestChild_ReceivesNoContributors<native_callable><epic_internal>():logic = external {}

        TEST_Objective_DefaultGuards_RefuseDoubleActivateAndInactiveDeactivate<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_DoubleActivate_PropagatesOnce<native_callable><epic_internal>():logic = external {}

        TEST_Conditional_OuterContext_RegistersOnceOnActivation<native_callable><epic_internal>():logic = external {}

        TEST_Conditional_DoubleActivate_RegistersOnce<native_callable><epic_internal>():logic = external {}

        TEST_Timed_DoubleActivate_InnerOnceAndTimerNotRestarted<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_NestedComposite_CompletionBubbles<native_callable><epic_internal>():logic = external {}

        var ConditionalVerbsCallbackCount<epic_internal>:int = external {}

        var EventFiredFlag<epic_internal>:logic = external {}

        OnObjectiveEventFired<epic_internal>(Data:(/Verse.org:)Progression.objective_complete_event_data)<transacts>:void = external {}

        var ObjectiveCompleteEventCount<epic_internal>:int = external {}

        OnObjectiveCompleteCounted<epic_internal>(Data:(/Verse.org:)Progression.objective_complete_event_data)<transacts>:void = external {}

        var StateSeenInCompleteEvent<epic_internal>:(/Verse.org:)Progression.objective_state = external {}

        OnCompleteStateCaptured<epic_internal>(Data:(/Verse.org:)Progression.objective_complete_event_data)<transacts>:void = external {}

        var ProgressEventFiredFlag<epic_internal>:logic = external {}

        var CapturedProgressValue<epic_internal>:float = external {}

        var CapturedProgressObjective<epic_internal>:?(/Verse.org:)Progression.objective = external {}

        var CompleteEventOrderIndex<epic_internal>:int = external {}

        var OrderCounter<epic_internal>:int = external {}

        OnProgressEventCaptured<epic_internal>(Objective:(/Verse.org:)Progression.objective)<transacts>:void = external {}

        OnCompleteEventOrderCaptured<epic_internal>(Data:(/Verse.org:)Progression.objective_complete_event_data)<transacts>:void = external {}

        var ReentrantProgressObj<epic_internal>:?(/UnrealEngine.com:)Progression.progress_objective = external {}

        var ReentrantFireCount<epic_internal>:int = external {}

        ReentrancyMaxDepth<epic_internal>:int = external {}

        OnProgressEventTriggersMoreProgress<epic_internal>(Objective:(/Verse.org:)Progression.objective)<transacts>:void = external {}

        var ReentrantOwningQuest<epic_internal>:?(/Verse.org:)Progression.quest = external {}

        var ReentrantProgressEventFiredFlag<epic_internal>:logic = external {}

        var ReentrantQuestCompleteEventFiredFlag<epic_internal>:logic = external {}

        OnProgressEventCompletesQuest<epic_internal>(Objective:(/Verse.org:)Progression.objective)<transacts>:void = external {}

        OnReentrantQuestCompleted<epic_internal>(Data:(/Verse.org:)Progression.objective_complete_event_data)<transacts>:void = external {}

        var TimeExpiredCount<epic_internal>:int = external {}

        OnTimeExpiredCounter<epic_internal>(Obj:(/UnrealEngine.com:)Progression.timed_objective)<transacts>:void = external {}

        TEST_E2E_VerbBroadcast_IncrementsObjectiveProgress<native_callable><epic_internal>():logic = external {}

        TEST_E2E_NVerbBroadcasts_AutoCompletesQuest<native_callable><epic_internal>():logic = external {}

        TEST_E2E_BroadcastBeforeParticipantJoins_NoProgress<native_callable><epic_internal>():logic = external {}

        TEST_E2E_QuestCompletedEvent_FiresOnVerbChainCompletion<native_callable><epic_internal>():logic = external {}

        var VerbBroadcastConditionalObj<epic_internal>:?(/UnrealEngine.com:)Progression.conditional_objective = external {}

        OnVerbFired<epic_internal>(Context:(/UnrealEngine.com:)Progression.gameplay_conditional_context):void = external {}

        var QuestCompletedEventCount<epic_internal>:int = external {}

        OnQuestCompletedCounter<epic_internal>(Data:(/Verse.org:)Progression.objective_complete_event_data)<transacts>:void = external {}

        TEST_Bridge_AssertConstructViewPopulatesAchievedAndRequired<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.progress_objective, ExpectedAchieved:float, ExpectedRequired:float):logic

        TEST_Bridge_AssertConstructViewAppliesDisplayData<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.progress_objective):logic

        TEST_Bridge_AssertConstructViewPropagatesBComplete<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.progress_objective, ExpectedComplete:logic):logic

        TEST_Bridge_AssertRequiredCountEquals<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.progress_objective, Expected:float):logic

        TEST_Progress_Construct_PopulatesAchievedAndRequired<native_callable><epic_internal>():logic = external {}

        TEST_Progress_Construct_AppliesDisplayDataDespiteBypass<native_callable><epic_internal>():logic = external {}

        TEST_Progress_Construct_PropagatesBComplete<native_callable><epic_internal>():logic = external {}

        TEST_Bridge_AssertBasicObjectiveStatesPolymorphic<native><epic_internal>(Quest:(/UnrealEngine.com:)Progression.basic_quest):logic

        TEST_BasicQuest_Construct_PopulatesObjectiveStatesFromVerse<native_callable><epic_internal>():logic = external {}

        TEST_Bridge_AssertViewBComplete<native><epic_internal>(Objective:(/Verse.org:)Progression.objective, ExpectedComplete:logic):logic

        RestoreMembershipBridge<native><epic_internal>(Collection:(/Verse.org:)Progression.quest_collection, Quest:(/Verse.org:)Progression.quest, Participant:(/Verse.org:)Progression.quest_participant, Info:(/Verse.org:)Progression.quest_participant_info)<transacts>:logic

        MakeInfoFromRecord<epic_internal>(Record:(/UnrealEngine.com:)Progression.quest_membership_data)<transacts>:(/Verse.org:)Progression.quest_participant_info = external {}

        TEST_PureVerseObjective_CompleteAgreesAcrossReaders<native_callable><epic_internal>():logic = external {}

        TEST_ConditionalObjective_GrantThenJoin_RegistersOnJoinedAgent<native_callable><epic_internal>():logic = external {}

        TEST_ConditionalObjective_InSequentialStage_RegistersOnJoinedAgent<native_callable><epic_internal>():logic = external {}

        TEST_ConditionalObjective_InMachineState_RegistersOnJoinedAgent<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_BornCompleteProgressObjective_CompletesOnActivate<native_callable><epic_internal>():logic = external {}

        TEST_Timed_ClockStopsAtCompletion<native_callable><epic_internal>():logic = external {}

        TEST_Timed_CompletedRoundTrip_ReLatchesOnActivation<native_callable><epic_internal>():logic = external {}

        TEST_Persistence_CompletedTwoLoginRoundTrip_NoReplay<native_callable><epic_internal>():logic = external {}

        TEST_Persistence_FailedRoundTrip_RestoresFailedAndRefusesGrant<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_RewardDoors_ReportRewardKeyedMap<native_callable><epic_internal>():logic = external {}

        TEST_Objective_GuardVeto_DoorReturnsTheGuardsError<native_callable><epic_internal>():logic = external {}

        TEST_Persistence_VetoingGuardsRestoreCompleted_NoHooks<native_callable><epic_internal>():logic = external {}

        TEST_Persistence_ActiveSnapshot_LandsInactive<native_callable><epic_internal>():logic = external {}

        TEST_Persistence_RestoredArchetypeConditionalUnderManager_Registers<native_callable><epic_internal>():logic = external {}

        TEST_Persistence_MembershipReceivesFlip_RoundTrips<native_callable><epic_internal>():logic = external {}

        TEST_QuestCollection_RestoreMembership_EnrolsContributor<native_callable><epic_internal>():logic = external {}

        TEST_Bridge_AssertCompositeConstructViewReturnsCompositeSubclass<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.composite_objective):logic

        TEST_Bridge_AssertCompositeViewExposesChildrenAsPolymorphic<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.composite_objective, ExpectedChildCount:int):logic

        TEST_Bridge_AssertCompositeViewScalars<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.composite_objective, ExpectedCompleted:int, ExpectedRequired:int):logic

        TEST_Composite_Construct_ReturnsCompositeSubclass<native_callable><epic_internal>():logic = external {}

        TEST_Composite_Construct_ViewExposesChildrenAsPolymorphic<native_callable><epic_internal>():logic = external {}

        TEST_Composite_Construct_PopulatesScalars<native_callable><epic_internal>():logic = external {}

        TEST_Bridge_AssertCompositeAppendDebugNodesEmitsCompositeNodeWithChildren<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.composite_objective, ExpectedChildCount:int):logic

        TEST_Composite_AppendDebugNodes_EmitsCompositeNodeWithChildren<native_callable><epic_internal>():logic = external {}

        TEST_Bridge_AssertCompositeCompleteCheatCompletesAll<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.composite_objective):logic

        TEST_Bridge_AssertCompositeCompleteNextCompletesOneChild<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.composite_objective):logic

        TEST_Bridge_AssertCompositeResetAdvertised<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.composite_objective):logic

        TEST_Composite_Cheat_CompleteCompletesAll<native_callable><epic_internal>():logic = external {}

        TEST_Composite_Cheat_CompleteNextCompletesOne<native_callable><epic_internal>():logic = external {}

        TEST_Composite_Cheat_ResetAdvertised<native_callable><epic_internal>():logic = external {}

        TEST_Bridge_AssertCompositeFindObjectiveByUIDResolvesNestedChild<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.composite_objective):logic

        TEST_Composite_FindObjectiveByUID_ResolvesNestedChild<native_callable><epic_internal>():logic = external {}

        TEST_Bridge_AssertSequentialConstructViewReturnsSequentialSubclass<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.sequential_objective):logic

        TEST_Bridge_AssertSequentialViewExposesStagesAsPolymorphic<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.sequential_objective, ExpectedStageCount:int):logic

        TEST_Bridge_AssertSequentialViewScalars<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.sequential_objective, ExpectedCurrentStageIndex:int, ExpectedTotalStages:int):logic

        TEST_Sequential_Construct_ReturnsSequentialSubclass<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_Construct_ViewExposesStagesAsPolymorphic<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_Construct_PopulatesScalars<native_callable><epic_internal>():logic = external {}

        TEST_Bridge_AssertSequentialAppendDebugNodesEmitsSequentialNodeWithChildren<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.sequential_objective, ExpectedStageCount:int):logic

        TEST_Sequential_AppendDebugNodes_EmitsSequentialNodeWithChildren<native_callable><epic_internal>():logic = external {}

        TEST_Bridge_AssertSequentialCompleteCheatRunsToEnd<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.sequential_objective):logic

        TEST_Bridge_AssertSequentialAdvanceStageCheatAdvancesOne<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.sequential_objective):logic

        TEST_Bridge_AssertSequentialResetAdvertised<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.sequential_objective):logic

        TEST_Bridge_AssertSequentialFindObjectiveByUIDResolvesUnreachedStage<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.sequential_objective):logic

        TEST_Sequential_Cheat_CompleteRunsToEnd<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_Cheat_AdvanceStageAdvancesOne<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_Cheat_ResetAdvertised<native_callable><epic_internal>():logic = external {}

        TEST_Sequential_FindObjectiveByUID_ResolvesUnreachedStage<native_callable><epic_internal>():logic = external {}

        TEST_Bridge_AssertStateMachineConstructViewReturnsStateMachineSubclass<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.state_machine_objective):logic

        TEST_Bridge_AssertStateMachineViewCurrentStateNamePopulated<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.state_machine_objective):logic

        TEST_Bridge_AssertStateMachineViewCurrentObjectivePolymorphic<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.state_machine_objective):logic

        TEST_Bridge_AssertStateMachineConstructViewPersistenceRestoreGuard<native><epic_internal>():logic

        TEST_Bridge_AssertStateMachineAppendDebugNodesEmitsStateMachineNode<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.state_machine_objective):logic

        TEST_Bridge_AssertStateMachineForceEnterCompletionAdvances<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.state_machine_objective):logic

        TEST_Bridge_AssertStateMachineGetDebugActionsReturnsOneEntry<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.state_machine_objective):logic

        TEST_Bridge_AssertStateMachineFindObjectiveByUIDResolvesCurrentStateInner<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.state_machine_objective):logic

        TEST_Bridge_AssertStateMachineFindObjectiveByUIDResolvesInactiveStateObjective<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.state_machine_objective):logic

        TEST_Bridge_AssertStateMachineFindObjectiveByUIDPersistenceRestoreGuard<native><epic_internal>():logic

        TEST_StateMachine_Construct_ReturnsStateMachineSubclass<native_callable><epic_internal>():logic = external {}

        TEST_StateMachine_Construct_CurrentStateNamePopulated<native_callable><epic_internal>():logic = external {}

        TEST_StateMachine_Construct_CurrentObjectiveViewPolymorphic<native_callable><epic_internal>():logic = external {}

        TEST_StateMachine_Construct_PersistenceRestoreGuardReturnsEmptyView<native_callable><epic_internal>():logic = external {}

        TEST_StateMachine_AppendDebugNodes_EmitsStateMachineNode<native_callable><epic_internal>():logic = external {}

        TEST_StateMachine_Cheat_ForceEnterCompletionAdvancesToCompletion<native_callable><epic_internal>():logic = external {}

        TEST_StateMachine_Cheat_GetDebugActionsReturnsOneEntry<native_callable><epic_internal>():logic = external {}

        TEST_StateMachine_FindObjectiveByUID_ResolvesCurrentStateInner<native_callable><epic_internal>():logic = external {}

        TEST_StateMachine_FindObjectiveByUID_ResolvesInactiveStateObjective<native_callable><epic_internal>():logic = external {}

        TEST_StateMachine_FindObjectiveByUID_PersistenceRestoreGuard<native_callable><epic_internal>():logic = external {}

        TEST_Bridge_AssertTimedConstructViewReturnsTimedSubclass<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.timed_objective):logic

        TEST_Bridge_AssertTimedViewScalars<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.timed_objective, ExpectedTimeRemaining:float, ExpectedTimeLimit:float):logic

        TEST_Bridge_AssertTimedViewInnerIsPolymorphic<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.timed_objective):logic

        TEST_Timed_Construct_ReturnsTimedSubclass<native_callable><epic_internal>():logic = external {}

        TEST_Timed_Construct_PopulatesScalars<native_callable><epic_internal>():logic = external {}

        TEST_Timed_Construct_InnerIsPolymorphic<native_callable><epic_internal>():logic = external {}

        TEST_Bridge_AssertTimedAppendDebugNodesEmitsTimedNodeWithInner<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.timed_objective):logic

        TEST_Timed_AppendDebugNodes_EmitsTimedNodeWithInner<native_callable><epic_internal>():logic = external {}

        TEST_Bridge_AssertTimedCompleteCheatDispatchesToInner<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.timed_objective):logic

        TEST_Bridge_AssertTimedSkip10sDecreasesTimeBy10<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.timed_objective):logic

        TEST_Bridge_AssertTimedExpireTimerDrivesToZero<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.timed_objective):logic

        TEST_Bridge_AssertTimedResetRestoresTimeRemaining<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.timed_objective):logic

        TEST_Bridge_AssertTimedFindObjectiveByUIDResolvesInner<native><epic_internal>(Objective:(/UnrealEngine.com:)Progression.timed_objective):logic

        TEST_Timed_Cheat_CompleteDispatchesToInner<native_callable><epic_internal>():logic = external {}

        TEST_Timed_Cheat_Skip10sDecreasesTime<native_callable><epic_internal>():logic = external {}

        TEST_Timed_Cheat_ExpireTimerDrivesToZero<native_callable><epic_internal>():logic = external {}

        TEST_Timed_Cheat_ResetRestoresTimeRemaining<native_callable><epic_internal>():logic = external {}

        TEST_Timed_FindObjectiveByUID_ResolvesInner<native_callable><epic_internal>():logic = external {}

        TEST_Bridge_AssertVerseObjectiveInterfaceIsReflected<native><epic_internal>(NativeLeafObjective:(/Verse.org:)Progression.objective, NativeContainerObjective:(/Verse.org:)Progression.objective, VerseAuthoredObjective:(/Verse.org:)Progression.objective):logic

        TEST_ObjectiveInterfaceReflection_VerseObjectivesConvertFromUObject<native_callable><epic_internal>():logic = external {}

        var ProbeFailedLeg<epic_internal>:int = external {}

        ResetFailedLeg<epic_internal>()<transacts>:void = external {}

        MarkFailedLeg<epic_internal>(Leg:int)<transacts>:void = external {}

        ProbeFailedLegValue<native_callable><epic_internal>():int = external {}

        var ProbeActivateCompletingQuest<epic_internal>:?(/Verse.org:)Progression.quest = external {}

        OnProbeActivateEventCompletesQuest<epic_internal>(Objective:(/Verse.org:)Progression.objective)<transacts>:void = external {}

        var ProbeAbandonQuest<epic_internal>:?(/Verse.org:)Progression.quest = external {}

        var ProbeAbandonParticipant<epic_internal>:?(/Verse.org:)Progression.quest_participant = external {}

        var ProbeCompleteEventCount<epic_internal>:int = external {}

        OnProbeCompleteEventAbandons<epic_internal>(Data:(/Verse.org:)Progression.objective_complete_event_data)<transacts>:void = external {}

        TEST_BasicQuest_SetObjectiveOntoFailedObjective_KeepsFailReason<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_ActivateBornCompleteFailedObjective_KeepsFailReason<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_SharedObjective_DeactivateByOneQuestLeavesOtherQuestActive<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_SetCompleteObjective_NoDeactivateWithoutActivate<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_RefusedActivateOnSwap_QuestDeactivatesWithNoPhantomTeardown<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_CompleteFromActivateEvent_LeavesObjectiveIdle<native_callable><epic_internal>():logic = external {}

        TEST_Progress_ProgressText_LargeIntegralValuesReadable<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_ZeroRequiredProgress_BindAndActivateRoutesAgree<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_CompleteEvent_DeliveredInline<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_AbandonFromCompleteEvent_AbandonedMemberForfeitsReward<native_callable><epic_internal>():logic = external {}

        var ProbeProgressResetTarget<epic_internal>:?(/UnrealEngine.com:)Progression.progress_objective = external {}

        var ProbeProgressResetCount<epic_internal>:int = external {}

        OnProbeCompleteEventResetsProgress<epic_internal>(Data:(/Verse.org:)Progression.objective_complete_event_data)<transacts>:void = external {}

        var ProbeObjectiveCompleteEventCount<epic_internal>:int = external {}

        OnProbeObjectiveCompleteEventCounts<epic_internal>(Data:(/Verse.org:)Progression.objective_complete_event_data)<transacts>:void = external {}

        var ProbeActivateDeactivateCount<epic_internal>:int = external {}

        var ProbeActivateDeactivateRefusedCount<epic_internal>:int = external {}

        OnProbeActivateEventDeactivatesObjective<epic_internal>(Objective:(/Verse.org:)Progression.objective)<transacts>:void = external {}

        TEST_BasicQuest_ActivateOverCommandedCompleteObjective_CompletesQuest<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_ActivateOverCommandedFailAtFullProgress_DoesNotPay<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_ProgressWriteFromCompleteEventSubscriber_KeepsFailReason<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_EmptyErrorVeto_RefusesQuestActivateLikeObjectiveDoor<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_RebindFromOutgoingOnDeactivate_StoredMatchesBound<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_RebindFromCompletionRelease_LeavesNoObjectiveRunning<native_callable><epic_internal>():logic = external {}

        TEST_Objective_DeactivateFromActivateEventSubscriber_SkipsOnActivateHook<native_callable><epic_internal>():logic = external {}

        TEST_ClaimRewards_MixedOutcomeGrant_ErrorKeepsWhatWasPaid<native_callable><epic_internal>():logic = external {}

        TEST_PreviewRewards_SameInstanceTwice_MatchesPayout<native_callable><epic_internal>():logic = external {}

        TEST_Composite_ChildUncompletes_ParentRetiresCompletion<native_callable><epic_internal>():logic = external {}

        TEST_BasicQuest_SelfBindStore_WithdrawsContributorRecords<native_callable><epic_internal>():logic = external {}

        var<private> ProbeB16Subject<native><epic_internal>:?(/UnrealEngine.com:)Progression.progress_objective = external {}

        var<private> ProbeB16Control<native><epic_internal>:?(/UnrealEngine.com:)Progression.progress_objective = external {}

        var ProbeB16SubjectCompleteEventCount<native><epic_internal>:int = external {}

        var ProbeB16ControlCompleteEventCount<native><epic_internal>:int = external {}

        var ProbeB16CommitPathTaken<native><epic_internal>:logic = external {}

        var ProbeB16SubjectRetired<native><epic_internal>:logic = external {}

        var<private> ProbeB16AlwaysTrue<native><epic_internal>:logic = external {}

        OnProbeB16SubjectCompleteEvent<epic_internal>(Data:(/Verse.org:)Progression.objective_complete_event_data)<transacts>:void = external {}

        OnProbeB16ControlCompleteEvent<epic_internal>(Data:(/Verse.org:)Progression.objective_complete_event_data)<transacts>:void = external {}

        SetUpProbeB16DeferredCompleteEvent<native_callable><epic_internal>():logic = external {}

        ProbeB16CompleteThenUncomplete<epic_internal>()<transacts><decides>:void = external {}

        RunProbeB16CompleteThenUncomplete<native_callable><epic_internal>():logic = external {}

    ProgressionLevelTrackTestReason<localizes><epic_internal>:message = external {}

    @hide_in_editor
    test_progression_level_track<epic_internal> := class((/UnrealEngine.com:)Progression.Levels.progression_level_track):


    @hide_in_editor
    test_legacy_level_requirement<epic_internal> := class((/UnrealEngine.com:)Progression.Levels.basic_level_requirement):
        Evaluate<override>()<decides><reads>:void = external {}

        GetReason<override>()<reads>:message = external {}

    @hide_in_editor
    test_legacy_basic_level<epic_internal> := class((/UnrealEngine.com:)Progression.Levels.basic_level):
        LevelGates<override>:[int][](/UnrealEngine.com:)Progression.Levels.basic_level_requirement = external {}

    @hide_in_editor
    test_repeating_default_level<epic_internal> := class((/UnrealEngine.com:)Progression.Levels.progression_level_track):
        Level<override>:(/Verse.org:)Progression.progression_level = external {}

    @hide_in_editor
    test_other_progression_level_track<epic_internal> := class((/UnrealEngine.com:)Progression.Levels.progression_level_track):


    @hide_in_editor
    test_level_broadcast_conditional<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.progression_level_changed_verb_conditional):
        TargetLevel<override>:int = external {}

    @hide_in_editor
    test_level_requirement<epic_internal> := class((/UnrealEngine.com:)Progression.Levels.progression_level_track_requirement):
        var Passes<epic_internal>:logic = external {}

        Evaluate<override>()<decides><reads>:void = external {}

        GetReason<override>()<reads>:message = external {}

    @hide_in_editor
    test_level_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        Refuses<epic_internal>:logic = external {}

        CanGrant<override>()<reads>:result(void, [](/Verse.org:)Progression.progression_reward_error) = external {}

        var GrantCallCount<epic_internal>:int = external {}

        var LastRecipientCount<epic_internal>:int = external {}

        var LastRewardLevel<epic_internal>:int = external {}

        var LastSourceId<epic_internal>:string = external {}

        var LastSourceEntity<epic_internal>:?entity = external {}

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_level_reward_grant<epic_internal> := class((/Verse.org:)Progression.progression_reward_grant):


    @hide_in_editor
    test_xp_conditional<native><epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.gameplay_conditional):
        OnInitialization<override>(ContextAnchor:entity):void = external {}

        OnInvalidation<override>():void = external {}

        OnParticipantAdded<override>(Participant:entity):void = external {}

        OnParticipantRemoved<override>(Participant:entity):void = external {}

        OnForceExecute<epic_internal>(Context:(/UnrealEngine.com:)Progression.gameplay_conditional_context):void = external {}

    @hide_in_editor
    test_xp_message<epic_internal> := class(scene_event, (/UnrealEngine.com:)Progression.has_xp_amount):
        XPAmount<epic_internal>:int = external {}

        GetXPAmount<override>()<reads>:int = external {}

    @hide_in_editor
    test_xp_message_conditional<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.gameplay_conditional_verbs):
        VerbMessageTypes<override>:[]subtype(scene_event) = external {}

    @hide_in_editor
    progression_level_track_test_component<native><epic_internal> := class<final_super>(component):
        TestPlayer<native><epic_internal>:player

        ForceXPExecution<epic_internal>:subscribable_event_intrnl((/UnrealEngine.com:)Progression.gameplay_conditional_context) = external {}

        var MaybeTickReward<epic_internal>:?test_level_reward = external {}

        var MaybePlayerRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybeEntityRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybeObservedBundle<epic_internal>:?test_progression_level_track = external {}

        var CapturedGrantSourceIsPlayer<epic_internal>:[]logic = external {}

        var MaybeBroadcastHandle<epic_internal>:?(/UnrealEngine.com:)Progression.gameplay_conditional_listener_handle = external {}

        var LevelBroadcastCount<epic_internal>:int = external {}

        OnLevelBroadcast<epic_internal>(Context:(/UnrealEngine.com:)Progression.gameplay_conditional_context):void = external {}

        OnXPChanged<epic_internal>(Event:(/Verse.org:)Progression.xp_changed_event):void = external {}

        GetObservedLevel<native_callable><epic_internal>():?(/Verse.org:)Progression.progression_level = external {}

        GetObservedBundle<native_callable><epic_internal>():?(/UnrealEngine.com:)Progression.Levels.progression_level_track = external {}

        ReEnrollPlayer<epic_internal>(Track:(/UnrealEngine.com:)Progression.Levels.progression_level_track):void = external {}

        PlayerReceivedCount<epic_internal>()<reads>:int = external {}

        MakeLevel<epic_internal>(Steps:[]int)<transacts>:(/Verse.org:)Progression.progression_level = external {}

        TEST_ProgressionLevelTrack_XPSourceFeedsLevel<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_GatesPushCap<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_RegisterPlayerRecipient<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_UnregisterRecipients<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_RewardWatermarkPaysOncePerLevel<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_VerifyWatermarkGrantsReceived<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_SetupLevelEventPayout<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_VerifyLevelEventPayout<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_ParticipantEnrollsOnceAndLeaves<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_RegisterEntityRecipient<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_SetupWatermarkWaitsForARecipient<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_VerifyHeldThenEnrollPlayer<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_VerifyPaidWithoutThenRegisterEntity<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_VerifyMissedLevelStaysMissed<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_SetupOnlyALevelWithARewardWaits<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_VerifyOnlyTheRewardLevelWaitedThenRegisterEntity<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_VerifyHeldLevelPaysOnTheNextEnrollment<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_PaysEveryRecipientInOnePayout<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_RefusingRewardDoesNotStopTheLevel<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_RepeatingLevelRewardPaysFromLevelOneWithNoKeys<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_SetupHookRaisesOwnLevel<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_VerifyHookRaisedLevelIsPaid<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_WatermarkFollowsLevelWithoutRewards<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_UnpayableRewardLevelWarnsAtActivation<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_UnreachableRewardLevelStillPaysTheRest<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_RegisterAndEnrollInOneStep<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_VerifyRegisterAndEnrollInOneStep<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_QuestParticipantFormEnrollsTheAgent<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_MessageAmountOverridesRowXP<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_SetupGrantsCarryInstigator<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_VerifyGrantsCarryInstigator<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_SetupLevelChangeBroadcast<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_VerifyLevelChangeBroadcast<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_VerbMessagePaysEnrolledAuthorOnly<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_RestoreDoesNotRePayRewards<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_RestoreStaleWatermarkPaysMissedRewards<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_RestoreThenGateKeepsPaidRewardsPaid<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_RestoreProgressPolicy<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_RestoreProgressChecksClass<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_AdoptProgressMovesARecordBetweenClasses<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_RestoreRefusedWhileActive<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_DelayedXPRoundTripsWhenPersisted<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_SetupRegisteredBundle<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_SetupObservedBundle<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_SetupPlayerOwnedBundle<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_GrantObservedXP<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_RemoveObservedParticipant<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_DeactivateObservedBundle<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_ReactivateObservedBundle<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_ReAddObservedParticipant<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_DeactivateThenReactivateObservedBundle<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_SetupControllerlessBundle<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_ExcessRoundTripsThroughRecord<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_RepeatingLevelRewardPaysPastTheMap<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_SetupJumpPastTheLimitOnLevelsPaidPerCall<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_VerifyLimitPaidThenEnrollAgain<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_DelayedApplyPaysWatermarkOnce<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_FieldDefaultRepeatingLevelDerivesPastCurve<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_LegacyNameIsATrack<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionLevelTrack_InterfaceReturnsOwnedLevel<native_callable><epic_internal>():logic = external {}

    @hide_in_editor
    progression_reward_quest_reward_test_component<native><epic_internal> := class<final_super>(component):
        TestPlayer<native><epic_internal>:player

        OtherPlayer<native><epic_internal>:player

        var MaybePlayerRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybeOtherRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybeQuest<epic_internal>:?progression_test_quest = external {}

        var MaybeQuestReward<epic_internal>:?(/UnrealEngine.com:)Progression.progression_reward_quest_reward = external {}

        var MaybeInnerReward<epic_internal>:?test_counting_progression_reward = external {}

        var GrantSucceeded<epic_internal>:logic = external {}

        var ReturnedMemberships<epic_internal>:[](/Verse.org:)Progression.quest_membership = external {}

        ReceivedCount<epic_internal>(MaybeRecipient:?(/Verse.org:)Progression.entity_progression_reward_recipient)<reads>:int = external {}

        ReturnedThePlayerAlone<epic_internal>()<decides><reads>:void = external {}

        EndsWith<epic_internal>(Text:string, Suffix:string)<decides><reads>:void = external {}

        JoinAll<epic_internal>(MyQuest:progression_test_quest, Participants:[](/Verse.org:)Progression.quest_participant)<transacts>:?[](/Verse.org:)Progression.quest_membership = external {}

        MakeQuestReward<epic_internal>(Inner:(/Verse.org:)Progression.progression_reward)<transacts>:(/UnrealEngine.com:)Progression.progression_reward_quest_reward = external {}

        BuildQuest<epic_internal>(Inner:test_counting_progression_reward, Participants:[](/Verse.org:)Progression.quest_participant):?[](/Verse.org:)Progression.quest_membership = external {}

        GrantThrough<epic_internal>(Inner:test_counting_progression_reward, Participants:[](/Verse.org:)Progression.quest_participant):logic = external {}

        TEST_ProgressionRewardQuestReward_Setup<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_Teardown<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_UnregisterOtherRecipient<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_GrantToPlayer<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_VerifyPlayerPaid<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_VerifyQuestSource<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_GrantToBothPlayers<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_VerifyBothPlayersPaid<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_GrantToPlayerAndNoAgent<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_VerifyOnlyThePlayerPaid<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_PreviewForEveryone<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_VerifyPreviewNamesThePlayerAlone<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_GrantWithRefusingReward<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_VerifyGrantRefused<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_GrantWithRewardRefusingRecipients<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardQuestReward_VerifyGrantReachedNobody<native_callable><epic_internal>():logic = external {}

    @hide_in_editor
    progression_reward_reaction_test_component<native><epic_internal> := class<final_super>(component):
        TestPlayer<native><epic_internal>:player

        OtherPlayer<native><epic_internal>:player

        var MaybePlayerRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybeOtherRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybeInnerReward<epic_internal>:?test_counting_progression_reward = external {}

        ReceivedCount<epic_internal>(MaybeRecipient:?(/Verse.org:)Progression.entity_progression_reward_recipient)<reads>:int = external {}

        ExecuteWith<epic_internal>(Inner:test_counting_progression_reward, Context:(/UnrealEngine.com:)Progression.gameplay_reaction_context):logic = external {}

        TEST_ProgressionRewardReaction_Setup<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardReaction_Teardown<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardReaction_ExecuteForBothPlayers<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardReaction_VerifyOnePayoutForBoth<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardReaction_VerifySourceIsContextSource<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardReaction_ExecuteWithAnEntityWithNoRecipient<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardReaction_ExecutePlainContext<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardReaction_VerifyTargetAlonePaid<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardReaction_ExecuteWithRefusingReward<native_callable><epic_internal>():logic = external {}

        TEST_ProgressionRewardReaction_VerifyRefusedRewardPaidNothing<native_callable><epic_internal>():logic = external {}

    @hide_in_editor
    test_bare_reward_recipient<epic_internal> := class((/Verse.org:)Progression.progression_reward_recipient):


    @hide_in_editor
    test_bare_reward_source<epic_internal> := class((/Verse.org:)Progression.progression_reward_source):
        GetSourceId<override>()<reads>:string = external {}

    @hide_in_editor
    test_counting_progression_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        Refuses<epic_internal>:logic = external {}

        RefusesRecipients<epic_internal>:logic = external {}

        var GrantCallCount<epic_internal>:int = external {}

        var LastRecipientCount<epic_internal>:int = external {}

        var LastSource<epic_internal>:?(/Verse.org:)Progression.progression_reward_source = external {}

        CanGrant<override>()<reads>:result(void, [](/Verse.org:)Progression.progression_reward_error) = external {}

        CanReceive<override>(Recipient:(/Verse.org:)Progression.progression_reward_recipient)<reads>:result(void, [](/Verse.org:)Progression.progression_reward_error) = external {}

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    @hide_in_editor
    test_counting_progression_reward_grant<epic_internal> := class((/Verse.org:)Progression.progression_reward_grant):


    @hide_in_editor
    test_level_reached_conditional<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.progression_level_changed_verb_conditional):
        TargetLevel<override>:int = external {}

    @hide_in_editor
    test_level_exact_conditional<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.progression_level_changed_verb_conditional):
        ConditionType<override>:(/UnrealEngine.com:)Progression.progression_level_condition_type = external {}

        TargetLevel<override>:int = external {}

    @hide_in_editor
    test_level_any_conditional<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.progression_level_changed_verb_conditional):
        ConditionType<override>:(/UnrealEngine.com:)Progression.progression_level_condition_type = external {}

    @hide_in_editor
    test_level_holder<epic_internal> := class((/Verse.org:)Progression.has_progression_level):
        Level<epic_internal>:(/Verse.org:)Progression.progression_level

        GetLevel<override>()<reads>:(/Verse.org:)Progression.progression_level = external {}

    @hide_in_editor
    test_level_class_conditional<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.progression_level_changed_verb_conditional):
        TargetLevel<override>:int = external {}

        LevelClass<override>:?subtype((/Verse.org:)Progression.has_progression_level) = external {}

    @hide_in_editor
    test_xp_lifetime_conditional<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.xp_changed_verb_conditional):


    @hide_in_editor
    test_xp_pool_conditional<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.xp_changed_verb_conditional):
        Mode<override>:(/UnrealEngine.com:)Progression.xp_changed_mode = external {}

    @hide_in_editor
    test_xp_class_conditional<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.xp_changed_verb_conditional):
        LevelClass<override>:?subtype((/Verse.org:)Progression.has_progression_level) = external {}

    @hide_in_editor
    test_levels_gained_conditional<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.progression_level_changed_verb_conditional):
        ConditionType<override>:(/UnrealEngine.com:)Progression.progression_level_condition_type = external {}

        Mode<override>:(/UnrealEngine.com:)Progression.progression_level_changed_mode = external {}

    @hide_in_editor
    test_self_feeding_level_track<epic_internal> := class((/UnrealEngine.com:)Progression.Levels.progression_level_track):
        XPSources<override>:[](/UnrealEngine.com:)Progression.Levels.xp_source = external {}

    @hide_in_editor
    quest_level_test_component<native><epic_internal> := class<final_super>(component):
        TestPlayer<native><epic_internal>:player

        TestManagerComponent<native><epic_internal>:(/Verse.org:)Progression.quest_manager_component

        var LevelConditionalFireCount<epic_internal>:int = external {}

        OnLevelConditionalFired<epic_internal>(Context:(/UnrealEngine.com:)Progression.gameplay_conditional_context):void = external {}

        var MaybeDrivenBundle<epic_internal>:?test_progression_level_track = external {}

        var MaybeDrivenQuest<epic_internal>:?progression_test_quest = external {}

        var MaybeDrivenObjective<epic_internal>:?(/UnrealEngine.com:)Progression.progression_level_quest_objective = external {}

        var MaybePaidQuest<epic_internal>:?progression_test_quest = external {}

        var MaybePayoutTrack<epic_internal>:?(/Verse.org:)Progression.progression_level = external {}

        var MaybeOwnedTrackA<epic_internal>:?test_progression_level_track = external {}

        var MaybeOwnedTrackB<epic_internal>:?test_progression_level_track = external {}

        var MaybeOtherClassTrack<epic_internal>:?test_other_progression_level_track = external {}

        var MaybeUnownedTrack<epic_internal>:?test_progression_level_track = external {}

        var MaybeClassQuest<epic_internal>:?progression_test_quest = external {}

        var MaybeClassObjective<epic_internal>:?(/UnrealEngine.com:)Progression.progression_level_quest_objective = external {}

        var CapturedDeltas<epic_internal>:[]float = external {}

        var RoutedXPAuthorIsPlayer<epic_internal>:[]logic = external {}

        var RoutedXPDeltas<epic_internal>:[]tuple(int, int) = external {}

        var MaybeRoutedTrack<epic_internal>:?test_progression_level_track = external {}

        var MaybeRoutedHandle<epic_internal>:?(/UnrealEngine.com:)Progression.verb_listener_handle = external {}

        var MaybeXPObjectiveTrack<epic_internal>:?test_progression_level_track = external {}

        var MaybeSharedXPLevel<epic_internal>:?(/Verse.org:)Progression.progression_level = external {}

        var MaybeSharedXPQuest<epic_internal>:?progression_test_quest = external {}

        var MaybeSharedXPObjective<epic_internal>:?(/UnrealEngine.com:)Progression.xp_quest_objective = external {}

        var MaybeSharedXPParticipant<epic_internal>:?(/Verse.org:)Progression.agent_quest_participant = external {}

        var MaybeSelfFeedingTrack<epic_internal>:?test_self_feeding_level_track = external {}

        var MaybeXPQuest<epic_internal>:?progression_test_quest = external {}

        var MaybeXPObjective<epic_internal>:?(/UnrealEngine.com:)Progression.xp_quest_objective = external {}

        OnDeltaConditionalFired<epic_internal>(Context:(/UnrealEngine.com:)Progression.gameplay_conditional_context):void = external {}

        OnDeltaFilterPassed<epic_internal>(Author:entity, SceneEvent:scene_event, Delta:float):void = external {}

        OnRoutedXPMessage<epic_internal>(Author:entity, SceneEvent:scene_event):void = external {}

        MakeXPChangedEvent<epic_internal>(Level:(/Verse.org:)Progression.progression_level, XPDelta:int, LifetimeXPDelta:int)<transacts>:(/Verse.org:)Progression.xp_changed_event = external {}

        MakeXPObjective<epic_internal>(Level:(/Verse.org:)Progression.progression_level, RequiredXP:int)<transacts>:(/UnrealEngine.com:)Progression.xp_quest_objective = external {}

        MakeLevelChangedEvent<epic_internal>(Level:(/Verse.org:)Progression.progression_level, OldLevel:int, NewLevel:int)<transacts>:(/Verse.org:)Progression.progression_level_changed_event = external {}

        MakeLevelObjective<epic_internal>(Level:(/Verse.org:)Progression.progression_level, TargetLevel:int)<transacts>:(/UnrealEngine.com:)Progression.progression_level_quest_objective = external {}

        MakeTrackObjective<epic_internal>(Track:(/Verse.org:)Progression.has_progression_level, TargetLevel:int)<transacts>:(/UnrealEngine.com:)Progression.progression_level_quest_objective = external {}

        MakeXPReward<epic_internal>(Level:?(/Verse.org:)Progression.progression_level, Amount:int)<transacts>:(/UnrealEngine.com:)Progression.xp_quest_reward = external {}

        TEST_LevelVerbConditional_FiresOnTarget<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_UnsetLevelStaysInert<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_CompletesOnJoin<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_JoinBeforeActivateHearsChanges<native_callable><epic_internal>():logic = external {}

        TEST_Quest_SetupJoinFirstPaysXPReward<native_callable><epic_internal>():logic = external {}

        TEST_Quest_VerifyJoinFirstPaysXPReward<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_ReactivateReEnrolls<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_AbandonStopsProgress<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_DeactivateStopsProgress<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_SetupBundleDrivenCompletion<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_VerifyBundleDrivenCompletion<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_CompletesOnRoutedChange<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_CompletesOnActivation<native_callable><epic_internal>():logic = external {}

        TEST_ClassTargets_SetupTracks<native_callable><epic_internal>():logic = external {}

        TEST_ClassTargets_TeardownTracks<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_ActivateByClass<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_VerifyClassProgress<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_VerifyClassStillActive<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_VerifyClassCompletion<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_LevelWinsOverClass<native_callable><epic_internal>():logic = external {}

        TEST_LevelVerbConditional_ClassFiltersByOwnership<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_ZeroTargetCompletesOnActivationWithoutAHandle<native_callable><epic_internal>():logic = external {}

        TEST_LevelObjective_AlreadyAtTargetCompletesOnActivationWithoutAHandle<native_callable><epic_internal>():logic = external {}

        TEST_TrackRoutesXP_Setup<native_callable><epic_internal>():logic = external {}

        TEST_TrackRoutesXP_VerifyRouted<native_callable><epic_internal>():logic = external {}

        TEST_TrackRoutesXP_VerifyCapAndLossRouted<native_callable><epic_internal>():logic = external {}

        TEST_TrackRoutesXP_VerifyStoppedAfterDeactivate<native_callable><epic_internal>():logic = external {}

        TEST_XPVerbFilter_CountsAndTargets<native_callable><epic_internal>():logic = external {}

        TEST_XPVerbConditional_ClassFiltersByOwnership<native_callable><epic_internal>():logic = external {}

        TEST_XPVerbConditional_RecomputesDelta<native_callable><epic_internal>():logic = external {}

        TEST_LevelVerbFilter_LevelsGained<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_SetupSharedLevel<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_VerifySharedSummed<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_VerifySharedLossIgnored<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_VerifySharedCompleted<native_callable><epic_internal>():logic = external {}

        TeardownSharedLevel<epic_internal>():void = external {}

        TEST_XPObjective_SetupSharedAbandon<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_VerifySharedAbandonCounted<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_VerifySharedAbandonKeptCounting<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_CountsByClass<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_SetupLevelWinsOverClass<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_VerifyLevelWinsOverClass<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_UnsetTargetStaysInert<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_ZeroRequirementCompletesOnActivationWithoutAHandle<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_SetupTrackDrivenCompletion<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_VerifyTrackDrivenCompletion<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_SetupPoolMode<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_VerifyPoolMode<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_SetupReactivate<native_callable><epic_internal>():logic = external {}

        TEST_XPObjective_VerifyReactivated<native_callable><epic_internal>():logic = external {}

        TEST_SelfFeedingSource_Setup<native_callable><epic_internal>():logic = external {}

        TEST_SelfFeedingSource_Verify<native_callable><epic_internal>():logic = external {}

        TEST_XPGainVerbFilter_PassesEitherGain<native_callable><epic_internal>():logic = external {}

    @hide_in_editor
    test_fixed_quest_progression_reward<epic_internal> := class((/UnrealEngine.com:)Progression.quest_progression_reward):
        FixedQuest<epic_internal>:(/Verse.org:)Progression.quest

        var GrantQuestToCallCount<epic_internal>:int = external {}

        GrantQuestTo<override>(Owner:entity)<transacts>:?(/Verse.org:)Progression.quest = external {}

    QuestProgressionRewardTestNamedQuestName<localizes><epic_internal>:message = external {}

    @hide_in_editor
    test_named_granted_quest<epic_internal> := class<concrete>(granted_progression_test_quest):
        var Name<override>:message = external {}

    @hide_in_editor
    test_join_refusing_quest<epic_internal> := class<concrete>(granted_progression_test_quest):
        CanJoin<override>(Participant:(/Verse.org:)Progression.quest_participant, Info:(/Verse.org:)Progression.quest_participant_info)<reads>:result(void, [](/Verse.org:)Progression.quest_error) = external {}

    @hide_in_editor
    test_join_and_remove_refusing_quest<epic_internal> := class<concrete>(test_join_refusing_quest):
        CanRemove<override>(Manager:(/Verse.org:)Progression.quest_manager_component)<decides><reads>:void = external {}

    @hide_in_editor
    test_add_refusing_quest<epic_internal> := class<concrete>(granted_progression_test_quest):
        CanAdd<override>(Manager:(/Verse.org:)Progression.quest_manager_component)<decides><reads>:void = external {}

    @hide_in_editor
    quest_progression_reward_test_component<native><epic_internal> := class<final_super>(component):
        TestPlayer<native><epic_internal>:player

        var MaybePlayerRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybeEntityRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var GrantedQuests<epic_internal>:[](/Verse.org:)Progression.quest = external {}

        MakeSource<epic_internal>()<transacts>:(/Verse.org:)Progression.progression_reward_source = external {}

        MakeReward<epic_internal>()<transacts>:(/UnrealEngine.com:)Progression.quest_progression_reward = external {}

        ReceivedCount<epic_internal>(MaybeRecipient:?(/Verse.org:)Progression.entity_progression_reward_recipient)<reads>:int = external {}

        PlayerQuestCount<epic_internal>()<reads>:int = external {}

        EntityQuestCount<epic_internal>()<reads>:int = external {}

        IsHeldAndJoined<epic_internal>(Granted:(/Verse.org:)Progression.quest)<decides><reads>:void = external {}

        IsJoinedThroughThePlayersParticipant<epic_internal>(Granted:(/Verse.org:)Progression.quest)<decides><reads>:void = external {}

        TEST_QuestProgressionReward_Setup<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_Teardown<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_Grant<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_GrantNamedQuest<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_VerifyGranted<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_VerifyGrantedThroughThePlayersParticipant<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_GrantTwice<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_VerifyGrantedTwice<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_GrantToTheTestEntity<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_GrantWithRefusedJoin<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_GrantWithRefusedJoinAndRevoke<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_VerifyQuestLeftOnTheManager<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_GrantWithRefusedQuest<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_Preview<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_GrantWithNoEntity<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_VerifyNothingGranted<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_VerifyNothingGrantedOnTheTestEntity<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_GrantThroughOverride<native_callable><epic_internal>():logic = external {}

        TEST_QuestProgressionReward_VerifyOverrideGranted<native_callable><epic_internal>():logic = external {}

    @experimental
    untrusted_expiration_test_extension<native><epic_internal> := class<epic_internal>((/UnrealEngine.com:)Progression.expiration_quest_extension):


    @hide_in_editor
    quest_test_unlock_a<epic_internal> := class((/Verse.org:)Progression.unlock):


    @hide_in_editor
    quest_test_unlock_b<epic_internal> := class((/Verse.org:)Progression.unlock):


    @hide_in_editor
    quest_test_collection<epic_internal> := class((/Verse.org:)Progression.unlock_collection):


    @hide_in_editor
    test_unlocked_conditional<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.Unlocks.unlock_changed_verb_conditional):


    @hide_in_editor
    test_locked_conditional<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.Unlocks.unlock_changed_verb_conditional):
        ConditionType<override>:(/UnrealEngine.com:)Progression.Unlocks.unlock_condition_type = external {}

    @hide_in_editor
    test_unlock_class_conditional<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.Unlocks.unlock_changed_verb_conditional):
        UnlockClass<override>:?subtype((/Verse.org:)Progression.unlock) = external {}

    @hide_in_editor
    test_unlock_paid_level_track<epic_internal> := class((/UnrealEngine.com:)Progression.Levels.progression_level_track):
        XPSources<override>:[](/UnrealEngine.com:)Progression.Levels.xp_source = external {}

    @hide_in_editor
    test_vendor_event<epic_internal> := class:
        StartTimeSeconds<epic_internal>:int = external {}

        EndTimeSeconds<epic_internal>:int = external {}

    @hide_in_editor
    test_vendor_next_event<epic_internal> := class(test_vendor_event):
        StartTimeSeconds<override>:int = external {}

        EndTimeSeconds<override>:int = external {}

    @hide_in_editor
    pumpkin_hat_purchased_unlock<epic_internal> := class((/Verse.org:)Progression.unlock):


    @hide_in_editor
    haunted_mask_purchased_unlock<epic_internal> := class((/Verse.org:)Progression.unlock):


    @hide_in_editor
    limited_cloak_purchased_unlock<epic_internal> := class((/Verse.org:)Progression.unlock):


    @hide_in_editor
    contest_entered_unlock<epic_internal> := class((/Verse.org:)Progression.unlock):


    @hide_in_editor
    halloween_vendor_collection<epic_internal> := class((/Verse.org:)Progression.unlock_collection):


    @hide_in_editor
    quest_unlock_test_component<native><epic_internal> := class<final_super>(component):
        TestPlayer<native><epic_internal>:player

        OtherPlayer<native><epic_internal>:player

        TestManagerComponent<native><epic_internal>:(/Verse.org:)Progression.quest_manager_component

        var ConditionalFireCount<epic_internal>:int = external {}

        var CapturedDeltas<epic_internal>:[]float = external {}

        var RoutedAuthorCodes<epic_internal>:[]int = external {}

        var RoutedUnlocks<epic_internal>:[](/Verse.org:)Progression.unlock = external {}

        var CapturedChangeUnlocks<epic_internal>:[](/Verse.org:)Progression.unlock = external {}

        var CapturedChangeSourceCodes<epic_internal>:[]int = external {}

        var CapturedChangeOpened<epic_internal>:[]logic = external {}

        var MaybePlayerCollection<epic_internal>:?quest_test_collection = external {}

        var MaybeOtherCollection<epic_internal>:?quest_test_collection = external {}

        var MaybeEntityCollection<epic_internal>:?quest_test_collection = external {}

        var MaybeSecondPlayerCollection<epic_internal>:?quest_test_collection = external {}

        var MaybePlayerUnlockA<epic_internal>:?quest_test_unlock_a = external {}

        var MaybePlayerUnlockB<epic_internal>:?quest_test_unlock_b = external {}

        var MaybeOtherUnlockA<epic_internal>:?quest_test_unlock_a = external {}

        var MaybeEntityUnlockA<epic_internal>:?quest_test_unlock_a = external {}

        var MaybeSecondPlayerUnlockA<epic_internal>:?quest_test_unlock_a = external {}

        var MaybeBareUnlock<epic_internal>:?quest_test_unlock_b = external {}

        var MaybeUnregisteredCollection<epic_internal>:?quest_test_collection = external {}

        var MaybeUnregisteredUnlock<epic_internal>:?quest_test_unlock_a = external {}

        var MaybeSharedUnlock<epic_internal>:?quest_test_unlock_a = external {}

        var MaybePayoutUnlock<epic_internal>:?quest_test_unlock_b = external {}

        var MaybeSecondPayoutUnlock<epic_internal>:?quest_test_unlock_b = external {}

        var MaybeHandle<epic_internal>:?(/UnrealEngine.com:)Progression.verb_listener_handle = external {}

        var MaybeSubscription<epic_internal>:?cancelable = external {}

        var MaybeTrack<epic_internal>:?test_unlock_paid_level_track = external {}

        var MaybeQuest<epic_internal>:?progression_test_quest = external {}

        var MaybeObjective<epic_internal>:?(/UnrealEngine.com:)Progression.Unlocks.unlock_quest_objective = external {}

        var MaybeVendor<epic_internal>:?halloween_vendor_collection = external {}

        var MaybeVendorRecord<epic_internal>:?(/UnrealEngine.com:)Progression.Unlocks.unlock_collection_progress_data = external {}

        EntityCode<epic_internal>(MaybeEntity:?entity)<reads>:int = external {}

        OnConditionalFired<epic_internal>(Context:(/UnrealEngine.com:)Progression.gameplay_conditional_context):void = external {}

        OnDeltaFilterPassed<epic_internal>(Author:entity, SceneEvent:scene_event, Delta:float):void = external {}

        OnRoutedUnlockMessage<epic_internal>(Author:entity, SceneEvent:scene_event):void = external {}

        OnUnlockChanged<epic_internal>(Event:(/Verse.org:)Progression.unlock_changed_event):void = external {}

        ResetCaptures<epic_internal>():void = external {}

        MakeChangedEvent<epic_internal>(Target:(/Verse.org:)Progression.unlock, OldTime:int, NewTime:int)<transacts>:(/Verse.org:)Progression.unlock_changed_event = external {}

        MakeObjective<epic_internal>(Target:?(/Verse.org:)Progression.unlock, Class:?subtype((/Verse.org:)Progression.unlock))<transacts>:(/UnrealEngine.com:)Progression.Unlocks.unlock_quest_objective = external {}

        MakeUnlockReward<epic_internal>(Target:?(/Verse.org:)Progression.unlock, Class:?subtype((/Verse.org:)Progression.unlock))<transacts>:(/UnrealEngine.com:)Progression.Unlocks.unlock_quest_reward = external {}

        MakeRewardContext<epic_internal>(Source:entity, Recipients:[]entity)<transacts>:(/UnrealEngine.com:)Progression.reward_gameplay_reaction_context = external {}

        JoinPlayer<epic_internal>(MyQuest:progression_test_quest)<transacts>:logic = external {}

        BoughtThisEvent<epic_internal>(PlayerEntity:entity, PurchaseClass:subtype((/Verse.org:)Progression.unlock), Event:test_vendor_event)<decides><reads>:void = external {}

        TEST_ClassTargets_Setup<native_callable><epic_internal>():logic = external {}

        TEST_ClassTargets_Teardown<native_callable><epic_internal>():logic = external {}

        TeardownClassTargets<epic_internal>():void = external {}

        TEST_Relay_Setup<native_callable><epic_internal>():logic = external {}

        TEST_Relay_Write<native_callable><epic_internal>():logic = external {}

        TEST_Relay_Verify<native_callable><epic_internal>():logic = external {}

        TEST_Relay_ReregisterSetup<native_callable><epic_internal>():logic = external {}

        TEST_Relay_ReregisterWrite<native_callable><epic_internal>():logic = external {}

        TEST_Relay_ReregisterVerify<native_callable><epic_internal>():logic = external {}

        TEST_Relay_UnregisterAndReownSetup<native_callable><epic_internal>():logic = external {}

        TEST_Relay_UnregisterAndReownWrite<native_callable><epic_internal>():logic = external {}

        TEST_Relay_UnregisterAndReownVerify<native_callable><epic_internal>():logic = external {}

        TEST_Filter_Modes<native_callable><epic_internal>():logic = external {}

        TEST_Conditional_Types<native_callable><epic_internal>():logic = external {}

        TEST_Conditional_ClassFiltersByOwnership<native_callable><epic_internal>():logic = external {}

        TEST_LevelXP_Setup<native_callable><epic_internal>():logic = external {}

        TEST_LevelXP_Write<native_callable><epic_internal>():logic = external {}

        TEST_LevelXP_Verify<native_callable><epic_internal>():logic = external {}

        TEST_Objective_CompletesOnActivation<native_callable><epic_internal>():logic = external {}

        TEST_Objective_CompletesOnJoin<native_callable><epic_internal>():logic = external {}

        TEST_Objective_CompletesOnRoutedChange<native_callable><epic_internal>():logic = external {}

        TEST_Objective_LockAfterCompletionChangesNothing<native_callable><epic_internal>():logic = external {}

        TEST_Objective_UnsetTargetStaysInert<native_callable><epic_internal>():logic = external {}

        TEST_TwoInstances_Setup<native_callable><epic_internal>():logic = external {}

        TEST_Objective_TwoInstancesResolveNothing<native_callable><epic_internal>():logic = external {}

        TEST_Objective_UnlockTakesPrecedenceOverClass<native_callable><epic_internal>():logic = external {}

        TEST_Quest_SetupJoinFirstPaysReward<native_callable><epic_internal>():logic = external {}

        TEST_Quest_VerifyJoinFirstPaysReward<native_callable><epic_internal>():logic = external {}

        TEST_Quest_SetupActivateFirstPaysNobody<native_callable><epic_internal>():logic = external {}

        TEST_Quest_VerifyActivateFirstPaysNobody<native_callable><epic_internal>():logic = external {}

        TEST_Objective_ReactivateReEnrolls<native_callable><epic_internal>():logic = external {}

        TEST_Objective_AbandonStopsProgress<native_callable><epic_internal>():logic = external {}

        TEST_Objective_DeactivateStopsProgress<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_ExecuteByClass<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_VerifyByClass<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_ExecuteShared<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_VerifyShared<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_SetupSharedLock<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_ExecuteSharedLock<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_VerifySharedLock<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_SetupRegisteredForAbort<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_ExecuteAbortedAndUnregistered<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_VerifyAbortedAndUnregistered<native_callable><epic_internal>():logic = external {}

        TEST_Reward_BuildsOneReaction<native_callable><epic_internal>():logic = external {}

        TEST_Reward_GrantWithNeitherTarget<native_callable><epic_internal>():logic = external {}

        TEST_Reward_VerifyNeitherTargetWroteNothing<native_callable><epic_internal>():logic = external {}

        TEST_Reward_Grant<native_callable><epic_internal>():logic = external {}

        TEST_Reward_VerifyGrants<native_callable><epic_internal>():logic = external {}

        TEST_Vendor_Setup<native_callable><epic_internal>():logic = external {}

        TEST_Vendor_Purchase<native_callable><epic_internal>():logic = external {}

        TEST_Vendor_VerifyContestAndRestock<native_callable><epic_internal>():logic = external {}

    @hide_in_editor
    reaction_reward_test_recording_reaction<epic_internal> := class((/UnrealEngine.com:)Progression.reward_gameplay_reaction):
        TestComponent<epic_internal>:reaction_progression_reward_test_component

        OnGrant<override>(Context:(/UnrealEngine.com:)Progression.reward_gameplay_reaction_context)<transacts>:void = external {}

    @hide_in_editor
    reaction_reward_test_plain_reaction<epic_internal> := class((/UnrealEngine.com:)Progression.gameplay_reaction):
        TestComponent<epic_internal>:reaction_progression_reward_test_component

        Execute<override>(Context:(/UnrealEngine.com:)Progression.gameplay_reaction_context)<transacts>:result(void, [](/UnrealEngine.com:)Progression.execute_gameplay_reaction_error) = external {}

    @hide_in_editor
    reaction_progression_reward_test_component<native><epic_internal> := class<final_super>(component):
        TestPlayer<native><epic_internal>:player

        OtherPlayer<native><epic_internal>:player

        var RewardReactionCounts<epic_internal>:[]int = external {}

        var PlainTargetCodes<epic_internal>:[]int = external {}

        var PlainSourceIsTarget<epic_internal>:[]logic = external {}

        var MaybePlayerRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybeOtherRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybePaidReward<epic_internal>:?(/UnrealEngine.com:)Progression.reaction_progression_reward = external {}

        var ReturnedRoots<epic_internal>:[](/Verse.org:)Progression.progression_reward_grant = external {}

        EntityCode<epic_internal>(Target:entity)<reads>:int = external {}

        RecordRewardReaction<epic_internal>(RecipientCount:int)<transacts>:void = external {}

        RecordPlainReaction<epic_internal>(Context:(/UnrealEngine.com:)Progression.gameplay_reaction_context)<transacts>:void = external {}

        MakeSource<epic_internal>()<transacts>:(/Verse.org:)Progression.progression_reward_source = external {}

        MakeReward<epic_internal>()<transacts>:(/UnrealEngine.com:)Progression.reaction_progression_reward = external {}

        ReceivedCount<epic_internal>(MaybeRecipient:?(/Verse.org:)Progression.entity_progression_reward_recipient)<reads>:int = external {}

        GrantToBoth<epic_internal>(Reward:(/UnrealEngine.com:)Progression.reaction_progression_reward):logic = external {}

        TEST_ReactionProgressionReward_Setup<native_callable><epic_internal>():logic = external {}

        TEST_ReactionProgressionReward_Teardown<native_callable><epic_internal>():logic = external {}

        TEST_ReactionProgressionReward_GrantToBoth<native_callable><epic_internal>():logic = external {}

        TEST_ReactionProgressionReward_VerifyRewardReactionFiredOnce<native_callable><epic_internal>():logic = external {}

        TEST_ReactionProgressionReward_VerifyPlainReactionFiredPerOwner<native_callable><epic_internal>():logic = external {}

        TEST_ReactionProgressionReward_VerifyGrantForEach<native_callable><epic_internal>():logic = external {}

        TEST_ReactionProgressionReward_GrantWithFailingReaction<native_callable><epic_internal>():logic = external {}

        TEST_ReactionProgressionReward_VerifyReactionsAfterFailureFired<native_callable><epic_internal>():logic = external {}

        TEST_ReactionProgressionReward_Preview<native_callable><epic_internal>():logic = external {}

        TEST_ReactionProgressionReward_VerifyPreviewFiredNothing<native_callable><epic_internal>():logic = external {}

        TEST_ReactionProgressionReward_GrantWithNoReactionsTwice<native_callable><epic_internal>():logic = external {}

        TEST_ReactionProgressionReward_VerifyNothingReceived<native_callable><epic_internal>():logic = external {}

    @hide_in_editor
    persistence_test_unlock_a<epic_internal> := class((/Verse.org:)Progression.unlock):


    @hide_in_editor
    persistence_test_unlock_b<epic_internal> := class((/Verse.org:)Progression.unlock):


    @hide_in_editor
    persistence_test_unlock_c<epic_internal> := class((/Verse.org:)Progression.unlock):


    @hide_in_editor
    persistence_test_collection<epic_internal> := class((/Verse.org:)Progression.unlock_collection):


    @hide_in_editor
    unlock_persistence_test_component<native><epic_internal> := class<final_super>(component):
        TestPlayer<native><epic_internal>:player

        var MaybeCollection<epic_internal>:?persistence_test_collection = external {}

        var MaybeUnlockA<epic_internal>:?persistence_test_unlock_a = external {}

        var MaybeUnlockB<epic_internal>:?persistence_test_unlock_b = external {}

        var MaybeSubscription<epic_internal>:?cancelable = external {}

        var MaybeHandle<epic_internal>:?(/UnrealEngine.com:)Progression.verb_listener_handle = external {}

        var ChangedEventCount<epic_internal>:int = external {}

        var RoutedMessageCount<epic_internal>:int = external {}

        OnCollectionChanged<epic_internal>(Event:(/Verse.org:)Progression.unlock_changed_event):void = external {}

        OnRoutedMessage<epic_internal>(Author:entity, SceneEvent:scene_event):void = external {}

        MakeCollection<epic_internal>():tuple(persistence_test_collection, persistence_test_unlock_a, persistence_test_unlock_b, persistence_test_unlock_c) = external {}

        MakeRecord<epic_internal>(Times:[string]int)<transacts>:(/UnrealEngine.com:)Progression.Unlocks.unlock_collection_progress_data = external {}

        TEST_Snapshot_HoldsOpenUnlocksOnly<native_callable><epic_internal>():logic = external {}

        TEST_Restore_Setup<native_callable><epic_internal>():logic = external {}

        TEST_Restore_Apply<native_callable><epic_internal>():logic = external {}

        TEST_Restore_VerifySilent<native_callable><epic_internal>():logic = external {}

        TEST_Restore_VerifyControl<native_callable><epic_internal>():logic = external {}

        TeardownRestore<epic_internal>():void = external {}

        TEST_Restore_IdempotentAndLateAdd<native_callable><epic_internal>():logic = external {}

        TEST_Restore_DropsSavedClassWithNoEntry<native_callable><epic_internal>():logic = external {}

        TEST_Snapshot_LockDropsEntry<native_callable><epic_internal>():logic = external {}

        TEST_Restore_NegativeSecondRestoresLocked<native_callable><epic_internal>():logic = external {}

        TEST_RoundTrip_IsExact<native_callable><epic_internal>():logic = external {}

    @hide_in_editor
    test_reward_unlock<epic_internal> := class((/Verse.org:)Progression.unlock):


    @hide_in_editor
    test_reward_source_unlock<epic_internal> := class((/Verse.org:)Progression.unlock):


    @hide_in_editor
    test_reward_unlock_collection<epic_internal> := class((/Verse.org:)Progression.unlock_collection):


    @hide_in_editor
    unlock_progression_reward_test_component<native><epic_internal> := class<final_super>(component):
        TestPlayer<native><epic_internal>:player

        OtherPlayer<native><epic_internal>:player

        var MaybePlayerRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybeOtherRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybeEntityRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybePlayerCollection<epic_internal>:?test_reward_unlock_collection = external {}

        var MaybeOtherCollection<epic_internal>:?test_reward_unlock_collection = external {}

        var MaybePlayerUnlock<epic_internal>:?test_reward_unlock = external {}

        var MaybeOtherUnlock<epic_internal>:?test_reward_unlock = external {}

        var MaybeEntityCollection<epic_internal>:?test_reward_unlock_collection = external {}

        var MaybeEntityUnlock<epic_internal>:?test_reward_source_unlock = external {}

        var MaybeSharedUnlock<epic_internal>:?test_reward_unlock = external {}

        var Subscriptions<epic_internal>:[]cancelable = external {}

        var MaybePaidReward<epic_internal>:?(/UnrealEngine.com:)Progression.Unlocks.unlock_progression_reward = external {}

        var ReturnedRoots<epic_internal>:[](/Verse.org:)Progression.progression_reward_grant = external {}

        var CapturedChangeUnlocks<epic_internal>:[](/Verse.org:)Progression.unlock = external {}

        var CapturedChangeSourceCodes<epic_internal>:[]int = external {}

        var CapturedChangeOpened<epic_internal>:[]logic = external {}

        EntityCode<epic_internal>(MaybeEntity:?entity)<reads>:int = external {}

        OnUnlockChanged<epic_internal>(Event:(/Verse.org:)Progression.unlock_changed_event):void = external {}

        ResetCaptures<epic_internal>():void = external {}

        MakeSource<epic_internal>()<transacts>:(/Verse.org:)Progression.progression_reward_source = external {}

        ReceivedCount<epic_internal>(MaybeRecipient:?(/Verse.org:)Progression.entity_progression_reward_recipient)<reads>:int = external {}

        IsUnlockGrant<epic_internal>(Root:(/Verse.org:)Progression.progression_reward_grant, ExpectedRecipient:(/Verse.org:)Progression.progression_reward_recipient, ExpectedUnlock:(/Verse.org:)Progression.unlock, ExpectedOperation:(/UnrealEngine.com:)Progression.Unlocks.unlock_operation)<decides><reads>:void = external {}

        IsEmptyRoot<epic_internal>(Root:(/Verse.org:)Progression.progression_reward_grant)<decides><reads>:void = external {}

        TEST_UnlockProgressionReward_Setup<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_Teardown<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_GrantSharedToBoth<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_VerifySharedOpenedOnce<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_VerifySharedGrantForEach<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_GrantByClass<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_VerifyOwnUnlocksOpened<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_GrantToOwnerOfNoUnlock<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_VerifyOwnerOfNoUnlockUnpaid<native_callable><epic_internal>():logic = external {}

        PayBothTargets<epic_internal>(Payouts:int):?[](/Verse.org:)Progression.progression_reward_grant = external {}

        TEST_UnlockProgressionReward_GrantWithBothTargets<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_GrantWithBothTargetsTwice<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_VerifyUnlockWrittenOverClass<native_callable><epic_internal>():logic = external {}

        PayNoTarget<epic_internal>(Payouts:int):?[](/Verse.org:)Progression.progression_reward_grant = external {}

        TEST_UnlockProgressionReward_GrantWithNoTarget<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_GrantWithNoTargetTwice<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_VerifyNothingWritten<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_Preview<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_VerifyPreviewWroteNothing<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_GrantThroughSourceEntity<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_VerifySourceEntityUnlockOpened<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_GrantWithNoSourceEntity<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_VerifyOtherRecipientIsNoSecondOwner<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_OpenPlayerUnlock<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_GrantLock<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_VerifyLocked<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_GrantWithNoEntity<native_callable><epic_internal>():logic = external {}

        TEST_UnlockProgressionReward_VerifyNoEntity<native_callable><epic_internal>():logic = external {}

    @hide_in_editor
    test_xp_reward_progression_level_track<epic_internal> := class((/UnrealEngine.com:)Progression.Levels.progression_level_track):


    @hide_in_editor
    xp_progression_reward_test_component<native><epic_internal> := class<final_super>(component):
        TestPlayer<native><epic_internal>:player

        OtherPlayer<native><epic_internal>:player

        var MaybePlayerRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybeOtherRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybeEntityRecipient<epic_internal>:?(/Verse.org:)Progression.entity_progression_reward_recipient = external {}

        var MaybeSharedLevel<epic_internal>:?(/Verse.org:)Progression.progression_level = external {}

        var MaybePlayerTrack<epic_internal>:?test_xp_reward_progression_level_track = external {}

        var MaybeOtherTrack<epic_internal>:?test_xp_reward_progression_level_track = external {}

        var Subscriptions<epic_internal>:[]cancelable = external {}

        var MaybePaidReward<epic_internal>:?(/UnrealEngine.com:)Progression.xp_progression_reward = external {}

        var ReturnedRoots<epic_internal>:[](/Verse.org:)Progression.progression_reward_grant = external {}

        var CapturedSourceCodes<epic_internal>:[]int = external {}

        EntityCode<epic_internal>(MaybeEntity:?entity)<reads>:int = external {}

        OnXPChanged<epic_internal>(Event:(/Verse.org:)Progression.xp_changed_event):void = external {}

        MakeSource<epic_internal>()<transacts>:(/Verse.org:)Progression.progression_reward_source = external {}

        MakeClassReward<epic_internal>()<transacts>:(/UnrealEngine.com:)Progression.xp_progression_reward = external {}

        ReceivedCount<epic_internal>(MaybeRecipient:?(/Verse.org:)Progression.entity_progression_reward_recipient)<reads>:int = external {}

        IsXPGrant<epic_internal>(Root:(/Verse.org:)Progression.progression_reward_grant, ExpectedRecipient:(/Verse.org:)Progression.progression_reward_recipient, ExpectedLevel:(/Verse.org:)Progression.progression_level, ExpectedAmount:int)<decides><reads>:void = external {}

        IsEmptyRoot<epic_internal>(Root:(/Verse.org:)Progression.progression_reward_grant)<decides><reads>:void = external {}

        TEST_XPProgressionReward_Setup<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_Teardown<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_GrantSharedToBoth<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_VerifySharedPaidOnce<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_VerifySharedGrantForEach<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_GrantSharedToEach<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_VerifySharedPaidPerGrant<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_GrantByClass<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_VerifyOwnLevelsPaid<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_GrantToOwnerOfNoLevel<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_VerifyOwnerOfNoLevelUnpaid<native_callable><epic_internal>():logic = external {}

        PayBothTargets<epic_internal>(Payouts:int):?[](/Verse.org:)Progression.progression_reward_grant = external {}

        TEST_XPProgressionReward_GrantWithBothTargets<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_GrantWithBothTargetsTwice<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_VerifyLevelPaidOverClass<native_callable><epic_internal>():logic = external {}

        PayNoTarget<epic_internal>(Payouts:int):?[](/Verse.org:)Progression.progression_reward_grant = external {}

        TEST_XPProgressionReward_GrantWithNoTarget<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_GrantWithNoTargetTwice<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_VerifyNothingPaid<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_PreviewByClass<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_VerifyPreviewPaidNothing<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_GrantAmountBelowOne<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_VerifyRefusalPaidNothing<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_GrantWithNoEntity<native_callable><epic_internal>():logic = external {}

        TEST_XPProgressionReward_VerifyNoEntity<native_callable><epic_internal>():logic = external {}

    @hide_in_editor
    test_recording_reward_reaction<epic_internal> := class((/UnrealEngine.com:)Progression.reward_gameplay_reaction):
        TestComponent<epic_internal>:xp_reaction_test_component

        OnGrant<override>(Context:(/UnrealEngine.com:)Progression.reward_gameplay_reaction_context)<transacts>:void = external {}

    @hide_in_editor
    test_failing_reaction<epic_internal> := class((/UnrealEngine.com:)Progression.gameplay_reaction):
        Execute<override>(Context:(/UnrealEngine.com:)Progression.gameplay_reaction_context)<transacts>:result(void, [](/UnrealEngine.com:)Progression.execute_gameplay_reaction_error) = external {}

    @hide_in_editor
    test_plain_recording_reaction<epic_internal> := class((/UnrealEngine.com:)Progression.gameplay_reaction):
        TestComponent<epic_internal>:xp_reaction_test_component

        Execute<override>(Context:(/UnrealEngine.com:)Progression.gameplay_reaction_context)<transacts>:result(void, [](/UnrealEngine.com:)Progression.execute_gameplay_reaction_error) = external {}

    @hide_in_editor
    test_fixed_level_xp_reaction<epic_internal> := class((/UnrealEngine.com:)Progression.xp_reaction):
        FixedLevel<epic_internal>:(/Verse.org:)Progression.progression_level

        OnGrant<override>(Context:(/UnrealEngine.com:)Progression.reward_gameplay_reaction_context)<transacts>:void = external {}

    @hide_in_editor
    xp_reaction_test_component<native><epic_internal> := class<final_super>(component):
        TestPlayer<native><epic_internal>:player

        OtherPlayer<native><epic_internal>:player

        var CapturedSourceCodes<epic_internal>:[]int = external {}

        var RewardRecipientCodes<epic_internal>:[]int = external {}

        var RewardRecipientCounts<epic_internal>:[]int = external {}

        var PlainTargetCodes<epic_internal>:[]int = external {}

        var PlainSourceIsTarget<epic_internal>:[]logic = external {}

        var MaybeSharedLevel<epic_internal>:?(/Verse.org:)Progression.progression_level = external {}

        var MaybeAllowingLevel<epic_internal>:?(/Verse.org:)Progression.progression_level = external {}

        var MaybeRefusingLevel<epic_internal>:?(/Verse.org:)Progression.progression_level = external {}

        var MaybeOwnedTrackA<epic_internal>:?test_progression_level_track = external {}

        var MaybeOwnedTrackB<epic_internal>:?test_progression_level_track = external {}

        var MaybeOtherClassTrack<epic_internal>:?test_other_progression_level_track = external {}

        var MaybeOtherPlayerTrack<epic_internal>:?test_progression_level_track = external {}

        EntityCode<epic_internal>(MaybeEntity:?entity)<reads>:int = external {}

        OnXPChanged<epic_internal>(Event:(/Verse.org:)Progression.xp_changed_event):void = external {}

        RecordRewardGrant<epic_internal>(Recipients:[]entity)<transacts>:void = external {}

        RecordPlainExecution<epic_internal>(Context:(/UnrealEngine.com:)Progression.gameplay_reaction_context)<transacts>:void = external {}

        MakeContext<epic_internal>(Target:entity)<transacts>:(/UnrealEngine.com:)Progression.gameplay_reaction_context = external {}

        MakeXPReward<epic_internal>(Level:?(/Verse.org:)Progression.has_progression_level, LevelClass:?subtype((/Verse.org:)Progression.has_progression_level), Amount:int)<transacts>:(/UnrealEngine.com:)Progression.xp_quest_reward = external {}

        JoinEveryone<epic_internal>(MyQuest:progression_test_quest)<transacts>:?tuple([](/Verse.org:)Progression.quest_membership, [](/Verse.org:)Progression.quest_membership) = external {}

        TEST_ClassTracks_Setup<native_callable><epic_internal>():logic = external {}

        TeardownClassTracks<epic_internal>():void = external {}

        TEST_Reaction_ExecuteByClass<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_VerifyByClass<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_ExecuteShared<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_VerifyShared<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_ExecuteLoss<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_VerifyLoss<native_callable><epic_internal>():logic = external {}

        TEST_Reaction_UntargetedSucceeds<native_callable><epic_internal>():logic = external {}

        TEST_ReactionReward_RewardOncePlainPerRecipient<native_callable><epic_internal>():logic = external {}

        TEST_XPReward_BuildsOneReaction<native_callable><epic_internal>():logic = external {}

        TEST_XPReward_GrantSharedOncePerGrant<native_callable><epic_internal>():logic = external {}

        TEST_XPReward_VerifySharedOncePerGrant<native_callable><epic_internal>():logic = external {}

        TEST_XPReward_GrantByClass<native_callable><epic_internal>():logic = external {}

        TEST_XPReward_VerifyClassPerRecipient<native_callable><epic_internal>():logic = external {}

@available {MinUploadedAtFNVersion := 4300}
# Module import path: /UnrealEngine.com/QuestSchedulingFeatureTests
QuestSchedulingFeatureTests<public> := module:
    using {/Verse.org/SceneGraph}
    using {/Verse.org/Assets}
    using {/Verse.org/Simulation}
    using {/Verse.org}
    using {/UnrealEngine.com}
    @experimental
    @hide_in_editor
    sched_test_observing_quest_base<native><epic_internal> := class<abstract>((/UnrealEngine.com:)Progression.modular_quest):
        CanAdd<override><native>(Manager:(/Verse.org:)Progression.quest_manager_component)<decides><reads>:void

        OnRemove<override><native>(Manager:(/Verse.org:)Progression.quest_manager_component):void

    @experimental
    @hide_in_editor
    sched_test_observing_quest<epic_internal> := class<concrete>(sched_test_observing_quest_base):
        var Objective<override>:(/Verse.org:)Progression.objective = external {}

        var Collection<override>:(/Verse.org:)Progression.quest_collection = external {}

        var QuestExtensions<override>:[](/UnrealEngine.com:)Progression.quest_extension = external {}

    @experimental
    @hide_in_editor
    sched_test_no_expiration_quest<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.modular_quest):
        var Objective<override>:(/Verse.org:)Progression.objective = external {}

        var Collection<override>:(/Verse.org:)Progression.quest_collection = external {}

        var QuestExtensions<override>:[](/UnrealEngine.com:)Progression.quest_extension = external {}

    @experimental
    @hide_in_editor
    sched_test_self_bundled_quest_base<native><epic_internal> := class<abstract>((/UnrealEngine.com:)Progression.modular_quest, (/Verse.org:)Progression.has_quest_bundle):


    @experimental
    @hide_in_editor
    sched_test_self_bundled_quest<epic_internal> := class<concrete>(sched_test_self_bundled_quest_base):
        var Objective<override>:(/Verse.org:)Progression.objective = external {}

        var Collection<override>:(/Verse.org:)Progression.quest_collection = external {}

        var QuestExtensions<override>:[](/UnrealEngine.com:)Progression.quest_extension = external {}

    @experimental
    @hide_in_editor
    sched_test_basic_expiring_quest_base<native><epic_internal> := class<abstract>((/UnrealEngine.com:)Progression.basic_quest, (/Verse.org:)Progression.has_quest_expiration):


    @experimental
    @hide_in_editor
    sched_test_basic_expiring_quest<epic_internal> := class<concrete>(sched_test_basic_expiring_quest_base):
        var Objective<override>:(/Verse.org:)Progression.objective = external {}

        var Collection<override>:(/Verse.org:)Progression.quest_collection = external {}

    @experimental
    @hide_in_editor
    sched_test_sticky_quest<epic_internal> := class<concrete>((/UnrealEngine.com:)QuestSchedulingTests.sched_test_quest):
        CanRemove<override>(Manager:(/Verse.org:)Progression.quest_manager_component)<decides><reads>:void = external {}

    @experimental
    @hide_in_editor
    sched_test_remove_throwing_quest<epic_internal> := class<concrete>((/UnrealEngine.com:)QuestSchedulingTests.sched_test_quest):
        CanRemove<override>(Manager:(/Verse.org:)Progression.quest_manager_component)<decides><reads>:void = external {}

    @experimental
    SchedTestObservingQuestType<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestNoExpirationQuestType<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestSelfBundledQuestType<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestBasicExpiringQuestType<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestStickyQuestType<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestRemoveThrowingQuestType<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    @hide_in_editor
    sched_test_daily_event<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.daily_calendar_event):
        ResetTimeOfDaySeconds<override>:int = external {}

    @experimental
    @hide_in_editor
    sched_test_window_event<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.calendar_event):
        StartTimeSeconds<override>:int = external {}

        EndTimeSeconds<override>:int = external {}

    @experimental
    @hide_in_editor
    sched_test_override_event<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.calendar_event):
        GetStartTime<override>()<reads>:int = external {}

        GetEndTime<override>()<reads>:int = external {}

    @experimental
    @hide_in_editor
    sched_test_side_bundle_a<epic_internal> := class<concrete>((/Verse.org:)Progression.quest_bundle):
        var Icon<override>:texture = external {}

        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

        Quests<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    @hide_in_editor
    sched_test_side_bundle_b<epic_internal> := class<concrete>((/Verse.org:)Progression.quest_bundle):
        var Icon<override>:texture = external {}

        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

        Quests<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    @hide_in_editor
    sched_test_window_bundle<epic_internal> := class<concrete>((/Verse.org:)Progression.quest_bundle):
        var Icon<override>:texture = external {}

        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

        Quests<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    @hide_in_editor
    sched_test_override_bundle<epic_internal> := class<concrete>((/Verse.org:)Progression.quest_bundle):
        var Icon<override>:texture = external {}

        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

        Quests<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    @hide_in_editor
    sched_test_surface_bundle<epic_internal> := class<concrete>((/Verse.org:)Progression.quest_bundle):
        var Icon<override>:texture = external {}

        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

        Quests<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestSideBundleAType<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest_bundle) = external {}

    @experimental
    SchedTestSideBundleBType<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest_bundle) = external {}

    @experimental
    @hide_in_editor
    sched_test_side_schedule<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.quest_schedule):
        Event<override>:concrete_subtype((/UnrealEngine.com:)Progression.calendar_event) = external {}

        Bundles<override>:[]concrete_subtype((/Verse.org:)Progression.quest_bundle) = external {}

    @experimental
    @hide_in_editor
    sched_test_window_schedule<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.quest_schedule):
        Event<override>:concrete_subtype((/UnrealEngine.com:)Progression.calendar_event) = external {}

        Bundles<override>:[]concrete_subtype((/Verse.org:)Progression.quest_bundle) = external {}

    @experimental
    @hide_in_editor
    sched_test_override_schedule<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.quest_schedule):
        Event<override>:concrete_subtype((/UnrealEngine.com:)Progression.calendar_event) = external {}

        Bundles<override>:[]concrete_subtype((/Verse.org:)Progression.quest_bundle) = external {}

    @experimental
    @hide_in_editor
    sched_test_surface_schedule<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.quest_schedule):
        Event<override>:concrete_subtype((/UnrealEngine.com:)Progression.calendar_event) = external {}

        Bundles<override>:[]concrete_subtype((/Verse.org:)Progression.quest_bundle) = external {}

    @experimental
    SchedTestSideScheduleType<epic_internal>:concrete_subtype((/UnrealEngine.com:)Progression.quest_schedule) = external {}

    @experimental
    SchedTestWindowScheduleType<epic_internal>:concrete_subtype((/UnrealEngine.com:)Progression.quest_schedule) = external {}

    @experimental
    SchedTestOverrideScheduleType<epic_internal>:concrete_subtype((/UnrealEngine.com:)Progression.quest_schedule) = external {}

    @experimental
    @hide_in_editor
    sched_test_observing_granter<native><epic_internal> := class<final_super>((/UnrealEngine.com:)Progression.scheduled_quest_granter_component):
        OnGrant<override><native>(Manager:(/Verse.org:)Progression.quest_manager_component, Quest:(/Verse.org:)Progression.quest):void

    @experimental
    @hide_in_editor
    sched_test_resolution_granter<epic_internal> := class(sched_test_observing_granter):
        QuestsToGrant<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

        SchedulesToGrant<override>:[]concrete_subtype((/UnrealEngine.com:)Progression.quest_schedule) = external {}

    @experimental
    @hide_in_editor
    sched_test_window_granter<epic_internal> := class((/UnrealEngine.com:)Progression.scheduled_quest_granter_component):
        QuestsToGrant<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

        SchedulesToGrant<override>:[]concrete_subtype((/UnrealEngine.com:)Progression.quest_schedule) = external {}

    @experimental
    @hide_in_editor
    sched_test_surface_granter<epic_internal> := class((/UnrealEngine.com:)Progression.scheduled_quest_granter_component):
        QuestsToGrant<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

        SchedulesToGrant<override>:[]concrete_subtype((/UnrealEngine.com:)Progression.quest_schedule) = external {}

    @experimental
    @hide_in_editor
    quest_scheduling_feature_test_component<native><epic_internal> := class<final_super>(component):
        AddResolutionGranter<native_callable><epic_internal>():sched_test_observing_granter = external {}

        AddWindowGranter<native_callable><epic_internal>():(/UnrealEngine.com:)Progression.scheduled_quest_granter_component = external {}

        AddSurfaceGranter<native_callable><epic_internal>():(/UnrealEngine.com:)Progression.scheduled_quest_granter_component = external {}

        var GrantEventCount<epic_internal>:int = external {}

        var RevokeEventCount<epic_internal>:int = external {}

        WatchEvents<native_callable><epic_internal>(Granter:(/UnrealEngine.com:)Progression.scheduled_quest_granter_component, Manager:(/Verse.org:)Progression.quest_manager_component):logic = external {}

        CountGrantEvent<epic_internal>(Quest:(/Verse.org:)Progression.quest):void = external {}

        CountRevokeEvent<epic_internal>(Quest:(/Verse.org:)Progression.quest):void = external {}

        GetGrantEventCount<native_callable><epic_internal>()<transacts>:int = external {}

        GetRevokeEventCount<native_callable><epic_internal>()<transacts>:int = external {}

@available {MinUploadedAtFNVersion := 4300}
# Module import path: /UnrealEngine.com/QuestSchedulingTests
QuestSchedulingTests<public> := module:
    using {/Verse.org/SceneGraph}
    using {/Verse.org/Assets}
    using {/Verse.org/Simulation}
    using {/Verse.org}
    using {/UnrealEngine.com}
    @experimental
    @hide_in_editor
    sched_test_quest<epic_internal> := class<abstract>((/UnrealEngine.com:)Progression.modular_quest):
        var Objective<override>:(/Verse.org:)Progression.objective = external {}

        var Collection<override>:(/Verse.org:)Progression.quest_collection = external {}

        var QuestExtensions<override>:[](/UnrealEngine.com:)Progression.quest_extension = external {}

    @experimental
    @hide_in_editor
    sched_test_quest_01<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_02<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_03<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_04<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_05<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_06<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_07<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_08<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_09<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_10<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_11<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_12<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_13<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_14<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_15<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_16<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_17<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_18<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_19<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_quest_20<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_refusing_quest<epic_internal> := class<concrete>(sched_test_quest):
        CanAdd<override>(Manager:(/Verse.org:)Progression.quest_manager_component)<decides><reads>:void = external {}

    @experimental
    @hide_in_editor
    sched_test_throwing_quest<epic_internal> := class<concrete>(sched_test_quest):
        CanAdd<override>(Manager:(/Verse.org:)Progression.quest_manager_component)<decides><reads>:void = external {}

    @experimental
    @hide_in_editor
    sched_test_flat_quest_a<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    @hide_in_editor
    sched_test_flat_quest_b<epic_internal> := class<concrete>(sched_test_quest):


    @experimental
    SchedTestQuest01Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest02Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest03Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest04Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest05Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest06Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest07Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest08Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest09Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest10Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest11Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest12Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest13Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest14Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest15Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest16Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest17Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest18Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest19Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestQuest20Type<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestRefusingQuestType<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestThrowingQuestType<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestFlatQuestAType<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    SchedTestFlatQuestBType<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    @hide_in_editor
    sched_test_event<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.calendar_event):
        StartTimeSeconds<override>:int = external {}

        EndTimeSeconds<override>:int = external {}

    @experimental
    @hide_in_editor
    sched_test_twenty_bundle<epic_internal> := class<concrete>((/Verse.org:)Progression.quest_bundle):
        var Icon<override>:texture = external {}

        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

        Quests<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    @hide_in_editor
    sched_test_refusal_bundle<epic_internal> := class<concrete>((/Verse.org:)Progression.quest_bundle):
        var Icon<override>:texture = external {}

        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

        Quests<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    @hide_in_editor
    sched_test_throwing_bundle<epic_internal> := class<concrete>((/Verse.org:)Progression.quest_bundle):
        var Icon<override>:texture = external {}

        var Name<override>:message = external {}

        var Description<override>:message = external {}

        var ShortDescription<override>:message = external {}

        Quests<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

    @experimental
    @hide_in_editor
    sched_test_twenty_schedule<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.quest_schedule):
        Event<override>:concrete_subtype((/UnrealEngine.com:)Progression.calendar_event) = external {}

        Bundles<override>:[]concrete_subtype((/Verse.org:)Progression.quest_bundle) = external {}

    @experimental
    @hide_in_editor
    sched_test_refusal_schedule<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.quest_schedule):
        Event<override>:concrete_subtype((/UnrealEngine.com:)Progression.calendar_event) = external {}

        Bundles<override>:[]concrete_subtype((/Verse.org:)Progression.quest_bundle) = external {}

    @experimental
    @hide_in_editor
    sched_test_throwing_schedule<epic_internal> := class<concrete>((/UnrealEngine.com:)Progression.quest_schedule):
        Event<override>:concrete_subtype((/UnrealEngine.com:)Progression.calendar_event) = external {}

        Bundles<override>:[]concrete_subtype((/Verse.org:)Progression.quest_bundle) = external {}

    @experimental
    @hide_in_editor
    sched_test_twenty_granter<epic_internal> := class((/UnrealEngine.com:)Progression.scheduled_quest_granter_component):
        QuestsToGrant<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

        SchedulesToGrant<override>:[]concrete_subtype((/UnrealEngine.com:)Progression.quest_schedule) = external {}

    @experimental
    @hide_in_editor
    sched_test_refusal_granter<epic_internal> := class((/UnrealEngine.com:)Progression.scheduled_quest_granter_component):
        QuestsToGrant<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

        SchedulesToGrant<override>:[]concrete_subtype((/UnrealEngine.com:)Progression.quest_schedule) = external {}

    @experimental
    @hide_in_editor
    sched_test_throwing_granter<epic_internal> := class((/UnrealEngine.com:)Progression.scheduled_quest_granter_component):
        QuestsToGrant<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

        SchedulesToGrant<override>:[]concrete_subtype((/UnrealEngine.com:)Progression.quest_schedule) = external {}

    @experimental
    @hide_in_editor
    sched_test_counting_granter<native><epic_internal> := class<final_super>((/UnrealEngine.com:)Progression.scheduled_quest_granter_component):
        CanGrant<override><native>(Manager:(/Verse.org:)Progression.quest_manager_component)<decides><reads>:void

    @experimental
    @hide_in_editor
    sched_test_mixed_granter<epic_internal> := class(sched_test_counting_granter):
        QuestsToGrant<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

        SchedulesToGrant<override>:[]concrete_subtype((/UnrealEngine.com:)Progression.quest_schedule) = external {}

    @experimental
    @hide_in_editor
    sched_test_flat_chain_granter<epic_internal> := class((/UnrealEngine.com:)Progression.scheduled_quest_granter_component):
        QuestsToGrant<override>:[]concrete_subtype((/Verse.org:)Progression.quest) = external {}

        SchedulesToGrant<override>:[]concrete_subtype((/UnrealEngine.com:)Progression.quest_schedule) = external {}

        var GrantedChainedQuest<epic_internal>:logic = external {}

        OnGrant<override>(Manager:(/Verse.org:)Progression.quest_manager_component, Quest:(/Verse.org:)Progression.quest):void = external {}

    @experimental
    @hide_in_editor
    quest_scheduling_test_component<native><epic_internal> := class<final_super>(component):
        AddTwentyTypeGranter<native_callable><epic_internal>():(/UnrealEngine.com:)Progression.scheduled_quest_granter_component = external {}

        AddRefusalGranter<native_callable><epic_internal>():(/UnrealEngine.com:)Progression.scheduled_quest_granter_component = external {}

        AddThrowingGranter<native_callable><epic_internal>():(/UnrealEngine.com:)Progression.scheduled_quest_granter_component = external {}

        AddMixedGranter<native_callable><epic_internal>():sched_test_counting_granter = external {}

        AddFlatChainGranter<native_callable><epic_internal>():(/UnrealEngine.com:)Progression.scheduled_quest_granter_component = external {}

        ClassifyScheduleResult<native_callable><epic_internal>(Result:result([](/Verse.org:)Progression.quest, [](/UnrealEngine.com:)Progression.schedule_quest_error))<transacts>:int = external {}

        var LastScheduleOutcome<epic_internal>:int = external {}

        var LastScheduleQuests<epic_internal>:[](/Verse.org:)Progression.quest = external {}

        SpawnScheduleQuests<native_callable><epic_internal>(Granter:(/UnrealEngine.com:)Progression.scheduled_quest_granter_component, Manager:(/Verse.org:)Progression.quest_manager_component):logic = external {}

        AwaitScheduleQuests<epic_internal>(Granter:(/UnrealEngine.com:)Progression.scheduled_quest_granter_component, Manager:(/Verse.org:)Progression.quest_manager_component)<suspends>:void = external {}

        CallScheduleQuests<native_callable><epic_internal>(Granter:(/UnrealEngine.com:)Progression.scheduled_quest_granter_component, Manager:(/Verse.org:)Progression.quest_manager_component)<transacts>:int = external {}

        GetLastScheduleOutcome<native_callable><epic_internal>()<transacts>:int = external {}

        GetLastScheduleQuests<native_callable><epic_internal>()<transacts>:[](/Verse.org:)Progression.quest = external {}