# Verse path: /UnrealEngine.com
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4300}
# Module import path: /UnrealEngine.com/Progression
(/UnrealEngine.com:)Progression<public> := module:
    using {/Verse.org/StateMachine}
    using {/UnrealEngine.com/Marketplace}
    using {/Verse.org/SceneGraph}
    using {/Verse.org/Simulation}
    using {/Verse.org}
    @experimental
    calendar_event<native><epic_internal> := class<concrete><epic_internal>:
        StartTimeSeconds<native><epic_internal>:int = external {}

        EndTimeSeconds<native><epic_internal>:int = external {}

        GetStartTime<native><native_callable><epic_internal>()<reads>:int

        GetEndTime<native><native_callable><epic_internal>()<reads>:int

    @experimental
    daily_calendar_event<native><epic_internal> := class<concrete><epic_internal>(calendar_event):
        ResetTimeOfDaySeconds<native><epic_internal>:int = external {}

    @experimental
    weekly_calendar_event<native><epic_internal> := class<concrete><epic_internal>(calendar_event):
        ResetDayOfWeek<native><epic_internal>:int = external {}

        ResetTimeOfDaySeconds<native><epic_internal>:int = external {}

    # An objective composed of sub-objectives, complete when at least RequiredCount of them are; RequiredCount 0, the default, means all of them.
    # Completion is derived from the sub-objectives on every read, so subscribe to CompleteEvent rather than polling State.
    composite_objective<native><epic_internal> := class<epic_internal>((/Verse.org:)Progression.objective, (/Verse.org:)Progression.has_objective_contributors):
        GetProgress<override><native><native_callable>()<reads>:message

        OnActivate<override><native><native_callable>()<transacts>:void

        OnDeactivate<override><native><native_callable>()<transacts>:void

        AddContributor<override><final>(Agent:agent)<transacts>:void = external {}

        RemoveContributor<override><final>(Agent:agent)<transacts>:void = external {}

        RouteAddContributor<native_callable><epic_internal>(Child:(/Verse.org:)Progression.objective, Agent:agent)<transacts>:void = external {}

        RouteRemoveContributor<native_callable><epic_internal>(Child:(/Verse.org:)Progression.objective, Agent:agent)<transacts>:void = external {}

        var Objectives<native><epic_internal>:[](/Verse.org:)Progression.objective = external {}

        var<private> RequiredCount<native><epic_internal>:int = external {}

    conditional_objective<native><epic_internal> := class<epic_internal>(progress_objective, (/Verse.org:)Progression.has_objective_contributors, has_gameplay_conditionals):
        OnActivate<override>()<transacts>:void = external {}

        OnDeactivate<override>()<transacts>:void = external {}

        AddContributor<override>(Agent:agent)<transacts>:void = external {}

        RemoveContributor<override>(Agent:agent)<transacts>:void = external {}

        OnConditionalExecuted<override>(Context:gameplay_conditional_context):void = external {}

        var RegisteredHandles<epic_internal>:[]gameplay_conditional_listener_handle = external {}

    contextual_reactions_cache<epic_internal> := class<unique><epic_internal>:
        OnGameplayConditionalTriggered<epic_internal>(Context:gameplay_conditional_context):void = external {}

        Invalidate<epic_internal>():void = external {}

        var Handle<epic_internal>:?gameplay_conditional_listener_handle = external {}

        Reactions<epic_internal>:[]gameplay_reaction

        OwningComponent<epic_internal>:contextual_reactions_component

    contextual_reactions_component<native><epic_internal> := class<final_super><epic_internal>(component):
        OnBeginSimulation<override>():void = external {}

        OnEndSimulation<override>():void = external {}

        Events<epic_internal>:[]tuple(concrete_subtype(gameplay_conditional), []gameplay_reaction)

        var Caches<epic_internal>:[]contextual_reactions_cache = external {}

    ecosystem_entitlement<native><epic_internal> := class(entitlement):
        PaidRandomItem<override><final>:logic = external {}

        PaidArea<override><final>:logic = external {}

    # Grants an entitlement to each eligible participant.
    entitlement_quest_reward<native><public> := class(quest_reward):
        # The entitlement type to grant.
        Entitlement<native><public>:concrete_subtype(entitlement)

        # Quantity per participant; `1` by default, not clamped or validated.
        Quantity<native><public>:int = external {}

        # Skips memberships whose participant is not a player agent.
        OnGrant<override><native><final>(Memberships:[](/Verse.org:)Progression.quest_membership)<transacts>:void

    verb_conditional_context<epic_internal> := class(gameplay_conditional_context):
        Event<epic_internal>:scene_event

    gameplay_conditional_verbs<epic_internal> := class(gameplay_conditional):
        OnInitialization<override>(ContextAnchor:entity):void = external {}

        OnInvalidation<override>():void = external {}

        OnParticipantAdded<override>(Participant:entity):void = external {}

        OnParticipantRemoved<override>(Participant:entity):void = external {}

        OnVerbMessageReceived<protected>(Author:entity, SceneEvent:scene_event):void = external {}

        OnVerbMessageReceivedWithDelta<protected>(Author:entity, SceneEvent:scene_event, Delta:float):void = external {}

        VerbFilterTypes<epic_internal>:[]concrete_subtype(any_verb_filter) = external {}

        VerbMessageTypes<epic_internal>:[]subtype(scene_event) = external {}

    has_xp_amount<epic_internal> := interface:
        GetXPAmount<epic_internal>()<reads>:int

    locker_entitlement<native><epic_internal> := class(ecosystem_entitlement):
        Consumable<override><final>:logic = external {}

        MaxCount<override><final>:int = external {}

    objective_machine_state<native><epic_internal> := class<final_super><epic_internal>(state, (/Verse.org:)Progression.has_objective):
        OnEnter<override><native><native_callable>():void

        OnExit<override><native><native_callable>():void

    # Module import path: /UnrealEngine.com/Progression/ProgressionCoreRewardBuilders
    ProgressionCoreRewardBuilders<epic_internal> := module:
        using {/UnrealEngine.com}
        using {/Verse.org}
        MakeXPRewardFor<native_callable><epic_internal>(ProgressionLevel:(/Verse.org:)Progression.progression_level, Amount:int)<transacts>:xp_progression_reward = external {}

        MakeUnlockRewardFor<native_callable><epic_internal>(TargetUnlock:(/Verse.org:)Progression.unlock, IsLockOperation:logic)<transacts>:(/UnrealEngine.com:)Progression.Unlocks.unlock_progression_reward = external {}

    progression_level_changed_mode<epic_internal> := enum:
        PerChange
        LevelsGained

    CountedLevelDelta<epic_internal>(Event:(/Verse.org:)Progression.progression_level_changed_event, Mode:progression_level_changed_mode)<computes>:int = external {}

    progression_level_changed_verb_filter<epic_internal> := class<concrete>(verb_filter((/Verse.org:)Progression.progression_level_changed_event)):
        Level<epic_internal>:?(/Verse.org:)Progression.has_progression_level = external {}

        Mode<epic_internal>:progression_level_changed_mode = external {}

        GetEventType<override>()<computes>:subtype(scene_event) = external {}

        Evaluate<override>(Event:(/Verse.org:)Progression.progression_level_changed_event)<decides><reads>:void = external {}

        GetDelta<override>(Event:(/Verse.org:)Progression.progression_level_changed_event)<reads>:float = external {}

    progression_level_condition_type<epic_internal> := enum:
        ReachedTarget
        ExactLevel
        AnyChange

    progression_level_changed_verb_conditional<epic_internal> := class<concrete>(gameplay_conditional_verbs):
        ConditionType<epic_internal>:progression_level_condition_type = external {}

        TargetLevel<epic_internal>:int = external {}

        Mode<epic_internal>:progression_level_changed_mode = external {}

        LevelClass<epic_internal>:?subtype((/Verse.org:)Progression.has_progression_level) = external {}

        VerbFilterTypes<override>:[]concrete_subtype(any_verb_filter) = external {}

        OnVerbMessageReceivedWithDelta<override>(Author:entity, SceneEvent:scene_event, Delta:float):void = external {}

    progression_level_quest_objective<epic_internal> := class(conditional_objective):
        Level<epic_internal>:?(/Verse.org:)Progression.has_progression_level = external {}

        LevelClass<epic_internal>:?subtype((/Verse.org:)Progression.has_progression_level) = external {}

        TargetLevel<epic_internal>:int = external {}

        var RequiredProgress<override>:float = external {}

        var RegisteredVerbHandles<epic_internal>:[]verb_listener_handle = external {}

        OnActivate<override>()<transacts>:void = external {}

        OnLevelChangedVerb<epic_internal>(Author:entity, SceneEvent:scene_event, Delta:float):void = external {}

        AddContributor<override>(Agent:agent)<transacts>:void = external {}

        RemoveContributor<override>(Agent:agent)<transacts>:void = external {}

        OnDeactivate<override>()<transacts>:void = external {}

    ResolveTargetLevels<epic_internal>(Level:?(/Verse.org:)Progression.has_progression_level, LevelClass:?subtype((/Verse.org:)Progression.has_progression_level), Participant:?entity)<reads>:[](/Verse.org:)Progression.progression_level = external {}

    MatchesLevelClass<epic_internal>(Author:entity, Changed:?(/Verse.org:)Progression.progression_level, LevelClass:?subtype((/Verse.org:)Progression.has_progression_level))<decides><reads>:void = external {}

    progression_level_target_log<native><epic_internal> := class<final>:
        ReportTargetLevelConflict<native><final><epic_internal>(PartName:string, Level:(/Verse.org:)Progression.progression_level, LevelClass:subtype((/Verse.org:)Progression.has_progression_level))<transacts>:void

        ReportNoTarget<native><final><epic_internal>(PartName:string)<transacts>:void

        ReportObjectiveNoTarget<native><final><epic_internal>(PartName:string)<transacts>:void

        ReportZeroAmount<native><final><epic_internal>(PartName:string)<transacts>:void

        ReportLevelAlreadyPaid<native><final><epic_internal>(PartName:string, Level:(/Verse.org:)Progression.progression_level, First:?entity, Later:?entity)<transacts>:void

        ReportRecipientOwnsNoLevel<native><final><epic_internal>(PartName:string, Recipient:entity, MissingClass:subtype((/Verse.org:)Progression.has_progression_level))<transacts>:void

        ReportSourceFiredOnOwnLevel<native><final><epic_internal>(Level:(/Verse.org:)Progression.progression_level, Condition:subtype(gameplay_conditional))<transacts>:void

        ReportSourceRegistrationFailed<native><final><epic_internal>(Level:(/Verse.org:)Progression.progression_level, Condition:subtype(gameplay_conditional))<transacts>:void

        ReportFilterRegistrationFailed<native><final><epic_internal>(PartName:string)<transacts>:void

        ReportLevelNotOwned<native><final><epic_internal>(PartName:string, LevelClass:subtype((/Verse.org:)Progression.has_progression_level), Author:entity, Level:(/Verse.org:)Progression.progression_level)<transacts>:void

    # Module import path: /UnrealEngine.com/Progression/Levels
    Levels<epic_internal> := module:
        using {/Verse.org/SceneGraph}
        using {/Verse.org}
        xp_source<native><epic_internal> := class:
            Condition<native><epic_internal>:concrete_subtype(gameplay_conditional)

            XP<native><epic_internal>:int = external {}

        xp_source_listener<native><epic_internal> := class:
            Source<epic_internal>:xp_source

            Owner<epic_internal>:progression_level_track

            OnConditionalExecuted<epic_internal>(Context:gameplay_conditional_context):void = external {}

        progression_level_track_progress_data<epic_internal> := class<final><persistable><computes>:
            LevelClassPath<epic_internal>:string = external {}

            XP<epic_internal>:int = external {}

            LifetimeXP<epic_internal>:int = external {}

            FractionalLevel<epic_internal>:float = external {}

            HighestLevelRewarded<epic_internal>:int = external {}

            Extensions<epic_internal>:(/Verse.org:)Progression.progression_level_extension_progress_data = external {}

        progression_level_track<native><epic_internal> := class<abstract>((/Verse.org:)Progression.has_progression_level):
            Level<native><epic_internal>:(/Verse.org:)Progression.progression_level

            GetLevel<override>()<reads>:(/Verse.org:)Progression.progression_level = external {}

            XPSources<native><epic_internal>:[]xp_source = external {}

            LevelRewards<epic_internal>:[int](/Verse.org:)Progression.progression_reward = external {}

            LevelGates<epic_internal>:[int][]progression_level_track_requirement = external {}

            RepeatingLevelReward<epic_internal>:?(/Verse.org:)Progression.progression_reward = external {}

            OnActivate<epic_internal>(ContextAnchor:entity):void = external {}

            OnDeactivate<epic_internal>():void = external {}

            GetClassPath<native><final><epic_internal>()<reads>:string

            SnapshotProgress<epic_internal>()<reads>:progression_level_track_progress_data = external {}

            RestoreProgress<epic_internal>(Data:progression_level_track_progress_data, Policy:(/Verse.org:)Progression.progression_level_sanitize_policy):logic = external {}

            AdoptProgress<epic_internal>(Data:progression_level_track_progress_data)<reads>:progression_level_track_progress_data = external {}

            AddParticipant<epic_internal>(Participant:entity):void = external {}

            RemoveParticipant<epic_internal>(Participant:entity):void = external {}

            AddParticipant<epic_internal>(QuestParticipant:(/Verse.org:)Progression.quest_participant):void = external {}

            RemoveParticipant<epic_internal>(QuestParticipant:(/Verse.org:)Progression.quest_participant):void = external {}

            SyncReplicationObservers<native><epic_internal>(Observers:[]entity):void

            RegisterLevel<native><epic_internal>(Owner:entity):void

            UnregisterLevel<native><epic_internal>():void

            ReportDroppedExtensionState<native><epic_internal>(Policy:string):void

            ReportRefusedRecord<native><epic_internal>(SavedClassPath:string):void

            ReportRestoreWhileActive<native><epic_internal>():void

            ReportUnreachableRewardLevel<native><final><protected>(HighestKey:int, MaxLevel:int)<transacts>:void

            ReportRewardLevelBelowOne<native><final><protected>(LowestKey:int)<transacts>:void

            ReportCrossingsCapReached<native><final><protected>(CurrentLevel:int, PaidLevel:int)<transacts>:void

            ReportLevelPaidWithoutRecipient<native><final><protected>(RewardLevel:int, MissingCount:int)<transacts>:void

            ReportQuestParticipantNotEnrolled<native><final><protected>(QuestParticipant:(/Verse.org:)Progression.quest_participant)<transacts>:void

            NotifyGatesChanged<epic_internal>():void = external {}

            HandleXPSourceFired<epic_internal>(Source:xp_source, Context:gameplay_conditional_context):void = external {}

            MakeRewardSourceForLevel<final><native_callable><protected>(RewardLevel:int)<transacts>:(/Verse.org:)Progression.progression_reward_source = external {}

            CheatFindRewardForLevel<final><native_callable><protected>(RewardLevel:int)<transacts>:?(/Verse.org:)Progression.progression_reward = external {}

            CheatFindEnrolledRewardRecipients<final><native_callable><protected>(Reward:(/Verse.org:)Progression.progression_reward)<reads>:[](/Verse.org:)Progression.progression_reward_recipient = external {}

        basic_level<epic_internal> := class<abstract>(progression_level_track):


        progression_level_track_progression_reward_source<native><epic_internal> := class<final><internal>((/Verse.org:)Progression.progression_reward_source):
            Entity<epic_internal>:?entity = external {}

            Track<native><epic_internal>:progression_level_track

            RewardLevel<native><epic_internal>:int

            GetSourceId<override><native>()<reads>:string

            GetEntity<override>()<reads>:?entity = external {}

        progression_level_track_requirement<native><epic_internal> := class<abstract>:
            Evaluate<epic_internal>()<decides><reads>:void

            GetReason<epic_internal>()<reads>:message

        basic_level_requirement<epic_internal> := class<abstract>(progression_level_track_requirement):


    progression_reward_quest_reward<epic_internal> := class(quest_reward):
        Reward<epic_internal>:(/Verse.org:)Progression.progression_reward

        CanGrant<override>()<reads>:result(void, []quest_reward_error) = external {}

        CanReceive<override>(Membership:(/Verse.org:)Progression.quest_membership)<reads>:result(void, []quest_reward_error) = external {}

        OnGrant<override>(Memberships:[](/Verse.org:)Progression.quest_membership)<transacts>:void = external {}

    progression_reward_reaction<epic_internal> := class(reward_gameplay_reaction):
        Reward<epic_internal>:(/Verse.org:)Progression.progression_reward

        OnGrant<override>(Context:reward_gameplay_reaction_context)<transacts>:void = external {}

    # Tracks numeric progress toward a required threshold; complete when `Progress >= RequiredProgress`.
    # A commanded `Complete()` succeeds at any progress and does not advance it.
    progress_objective<native><public> := class((/Verse.org:)Progression.objective):
        # Returns progress in `"X / Y"` format.
        GetProgress<override><native><final>()<reads>:message

        AddProgress<native><final><epic_internal>(Amount:float)<transacts>:void

        # Sets current progress, clamped to `[0, RequiredProgress]`.
        SetProgress<native><final><public>(InProgress:float)<transacts>:void

        # Sets the target progress; a negative or NaN value becomes `0`.
        # Lowering it below `Progress` re-clamps `Progress` to the new target and fires `ProgressEvent`.
        SetRequiredProgress<native><final><public>(InRequiredProgress:float)<transacts>:void

        # Current progress toward `RequiredProgress`; an authored value is clamped to `[0, RequiredProgress]` at activation.
        # Write it with `SetProgress`.
        var<private> Progress<native><public>:float = external {}

        # Target progress for completion; an authored value is not clamped, and `0` reads complete from activation.
        # Write it with `SetRequiredProgress`.
        var<private> RequiredProgress<native><public>:float

    quest_progression_reward<native><epic_internal> := class((/Verse.org:)Progression.progression_reward):
        QuestClass<epic_internal>:concrete_subtype((/Verse.org:)Progression.quest)

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        GrantQuestTo<protected>(Owner:entity)<transacts>:?(/Verse.org:)Progression.quest = external {}

        ReportNoAgentWithQuestManager<native><final><protected>(Owner:entity)<transacts>:void

        ReportQuestRefused<native><final><protected>(Owner:entity)<transacts>:void

        ReportRevokeRefused<native><final><protected>(Owner:entity)<transacts>:void

    quest_progression_reward_grant<native><epic_internal> := class((/Verse.org:)Progression.progression_reward_grant):
        QuestClass<native><epic_internal>:concrete_subtype((/Verse.org:)Progression.quest)

        Quest<native><epic_internal>:?(/Verse.org:)Progression.quest = external {}

    quest_progression_reward_source<native><epic_internal> := class<final><internal>((/Verse.org:)Progression.progression_reward_source):
        Quest<native><epic_internal>:(/Verse.org:)Progression.quest

        QuestReward<native><epic_internal>:quest_reward

        GetSourceId<override><native>()<reads>:string

    reaction_progression_reward<epic_internal> := class((/Verse.org:)Progression.progression_reward):
        Reactions<epic_internal>:[]gameplay_reaction = external {}

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

    reaction_progression_reward_grant<native><epic_internal> := class((/Verse.org:)Progression.progression_reward_grant):
        Reactions<native><epic_internal>:[]gameplay_reaction

    reaction_quest_reward<native><epic_internal> := class(quest_reward):
        Reactions<epic_internal>:[]gameplay_reaction = external {}

        GetReactions<epic_internal>()<transacts>:[]gameplay_reaction = external {}

        OnGrant<override>(Memberships:[](/Verse.org:)Progression.quest_membership)<transacts>:void = external {}

        ReportNoReactions<native><final><protected>()<transacts>:void

        ReportReactionFailed<native><final><protected>(Index:int, Count:int)<transacts>:void

        ReportRecipientWithoutAgent<native><final><protected>()<transacts>:void

    claim_reward_error<native><epic_internal> := class<abstract><castable><epic_internal>:


    not_ready_to_claim_error<native><epic_internal> := class<epic_internal>(claim_reward_error):


    already_claimed_error<native><epic_internal> := class<epic_internal>(claim_reward_error):


    reward_claim_quest_extension<native><epic_internal> := class<final_super><epic_internal>(quest_extension):
        CanGrantRewards<override><native><native_callable>(Memberships:[](/Verse.org:)Progression.quest_membership)<reads>:result(void, []quest_reward_error)

        # Pays the owning quest's live roster at claim time; members who abandoned (or were revoked) after completion are not paid, and the claim still latches.
        ClaimRewards<native><native_callable><epic_internal>()<transacts>:result(void, []claim_reward_error)

        IsReadyToClaim<native><native_callable><epic_internal>()<decides><reads>:void

        var<private> PendingClaim<native><epic_internal>:logic = external {}

        var<private> Claimed<native><epic_internal>:logic = external {}

        RewardsReadyEvent<native><final><epic_internal>:listenable(reward_claim_quest_extension) = external {}

        RewardsClaimedEvent<native><final><epic_internal>:listenable(reward_claim_quest_extension) = external {}

    MakeClaimRewardErrorResultFrom<native_callable><epic_internal>(Error:claim_reward_error):result(void, []claim_reward_error) = external {}

    MakeClaimRewardSuccessResult<native_callable><epic_internal>():result(void, []claim_reward_error) = external {}

    reward_gameplay_reaction_context<epic_internal> := class<final>(gameplay_reaction_context):
        Recipients<epic_internal>:[]entity = external {}

    reward_gameplay_reaction<native><epic_internal> := class<abstract>(gameplay_reaction):
        OnGrant<protected>(Context:reward_gameplay_reaction_context)<transacts>:void

        Execute<override><final>(Context:gameplay_reaction_context)<transacts>:result(void, []execute_gameplay_reaction_error) = external {}

    # An objective that requires completing a sequence of sub-objectives in order, advancing to the next sub-objective when the current one is complete.
    # The stage cursor advances only while the sequence is active; sub-objectives completed while it is inactive are skipped at the next Activate; a finished sequence reads Complete on restore without activation.
    sequential_objective<native><epic_internal> := class<epic_internal>((/Verse.org:)Progression.objective, (/Verse.org:)Progression.has_objective_contributors):
        GetProgress<override><native><native_callable>()<reads>:message

        OnActivate<override><native><native_callable>()<transacts>:void

        OnDeactivate<override><native><native_callable>()<transacts>:void

        AddContributor<override><final>(Agent:agent)<transacts>:void = external {}

        RemoveContributor<override><final>(Agent:agent)<transacts>:void = external {}

        RouteAddContributor<native_callable><epic_internal>(Child:(/Verse.org:)Progression.objective, Agent:agent)<transacts>:void = external {}

        RouteRemoveContributor<native_callable><epic_internal>(Child:(/Verse.org:)Progression.objective, Agent:agent)<transacts>:void = external {}

        var Objectives<native><epic_internal>:[](/Verse.org:)Progression.objective

        var<private> CurrentStageIndex<native><epic_internal>:int = external {}

    # An objective driven by a state machine, where each state holds an objective and the machine transitions as those objectives complete; complete when a completion state is reached.
    # Complete derives from the live machine's active leaves; an unwired machine reads not-complete and the persisted state id is diagnostic only.
    state_machine_objective<native><epic_internal> := class<epic_internal>((/Verse.org:)Progression.objective, (/Verse.org:)Progression.has_objective_contributors):
        GetProgress<override><native><native_callable>()<reads>:message

        AddContributor<override><final>(Agent:agent)<transacts>:void = external {}

        RemoveContributor<override><final>(Agent:agent)<transacts>:void = external {}

        RouteAddContributor<native_callable><epic_internal>(Child:(/Verse.org:)Progression.objective, Agent:agent)<transacts>:void = external {}

        RouteRemoveContributor<native_callable><epic_internal>(Child:(/Verse.org:)Progression.objective, Agent:agent)<transacts>:void = external {}

        var (/UnrealEngine.com/Progression/state_machine_objective:)StateMachine<native><epic_internal>:state_machine

        var CompletionStates<native><epic_internal>:[]state

        var States<native><epic_internal>:[]objective_machine_state = external {}

        var<private> CurrentState<native><epic_internal>:?objective_machine_state = external {}

        UpdateCurrentState<native><final><epic_internal>():void

    timed_objective<native><epic_internal> := class<epic_internal>((/Verse.org:)Progression.objective, (/Verse.org:)Progression.has_objective_contributors):
        GetProgress<override><native><native_callable>()<reads>:message

        AddContributor<override><final>(Agent:agent)<transacts>:void = external {}

        RemoveContributor<override><final>(Agent:agent)<transacts>:void = external {}

        RouteAddContributor<native_callable><epic_internal>(Child:(/Verse.org:)Progression.objective, Agent:agent)<transacts>:void = external {}

        RouteRemoveContributor<native_callable><epic_internal>(Child:(/Verse.org:)Progression.objective, Agent:agent)<transacts>:void = external {}

        UpdateTimeRemaining<native><final><epic_internal>(DeltaSeconds:float)<transacts>:void

        var Objective<native><epic_internal>:(/Verse.org:)Progression.objective

        var TimeLimit<native><epic_internal>:float

        var<private> TimeRemaining<native><epic_internal>:float

        TimeExpiredEvent<native><final><epic_internal>:listenable(timed_objective) = external {}

    # Module import path: /UnrealEngine.com/Progression/Unlocks
    Unlocks<epic_internal> := module:
        using {/Verse.org/Simulation}
        using {/Verse.org/SceneGraph}
        using {/Verse.org}
        unlock_changed_mode<epic_internal> := enum:
            PerChange
            Unlocked
            Locked

        MeetsChangedMode<epic_internal>(Event:(/Verse.org:)Progression.unlock_changed_event, Mode:unlock_changed_mode)<computes><decides>:void = external {}

        unlock_changed_verb_filter<epic_internal> := class<concrete>(verb_filter((/Verse.org:)Progression.unlock_changed_event)):
            Unlock<epic_internal>:?(/Verse.org:)Progression.unlock = external {}

            Mode<epic_internal>:unlock_changed_mode = external {}

            GetEventType<override>()<computes>:subtype(scene_event) = external {}

            Evaluate<override>(Event:(/Verse.org:)Progression.unlock_changed_event)<decides><reads>:void = external {}

        unlock_condition_type<epic_internal> := enum:
            Unlocked
            Locked

        unlock_changed_verb_conditional<epic_internal> := class<concrete>(gameplay_conditional_verbs):
            ConditionType<epic_internal>:unlock_condition_type = external {}

            UnlockClass<epic_internal>:?subtype((/Verse.org:)Progression.unlock) = external {}

            VerbFilterTypes<override>:[]concrete_subtype(any_verb_filter) = external {}

            OnVerbMessageReceivedWithDelta<override>(Author:entity, SceneEvent:scene_event, Delta:float):void = external {}

        unlock_collection_progress_data<epic_internal> := class<final><persistable><computes>:
            UnlockedTimes<epic_internal>:[string]int = external {}

        SnapshotUnlockCollection<epic_internal>(Collection:(/Verse.org:)Progression.unlock_collection)<reads>:unlock_collection_progress_data = external {}

        RestoreUnlockCollection<epic_internal>(Collection:(/Verse.org:)Progression.unlock_collection, Data:unlock_collection_progress_data):void = external {}

        unlock_persistence_log<native><epic_internal> := class<final>:
            ReportUnrestoredUnlock<native><final><epic_internal>(UnlockClassPath:string)<transacts>:void

        unlock_progression_reward<native><epic_internal> := class((/Verse.org:)Progression.progression_reward):
            Unlock<epic_internal>:?(/Verse.org:)Progression.unlock = external {}

            UnlockClass<epic_internal>:?subtype((/Verse.org:)Progression.unlock) = external {}

            Operation<native><epic_internal>:unlock_operation = external {}

            OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

            OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

            ApplyOperationToUnlock<native><final><protected>(Target:(/Verse.org:)Progression.unlock, Source:?entity)<transacts>:void

        unlock_progression_reward_grant<native><epic_internal> := class((/Verse.org:)Progression.progression_reward_grant):
            Unlock<native><epic_internal>:(/Verse.org:)Progression.unlock

            Operation<native><epic_internal>:unlock_operation

        unlock_quest_objective<epic_internal> := class(conditional_objective):
            Unlock<epic_internal>:?(/Verse.org:)Progression.unlock = external {}

            UnlockClass<epic_internal>:?subtype((/Verse.org:)Progression.unlock) = external {}

            var RequiredProgress<override>:float = external {}

            var<private> RegisteredVerbHandles<epic_internal>:[]verb_listener_handle = external {}

            OnActivate<override>()<transacts>:void = external {}

            OnUnlockChangedVerb<epic_internal>(Author:entity, SceneEvent:scene_event, Delta:float):void = external {}

            AddContributor<override>(Agent:agent)<transacts>:void = external {}

            RemoveContributor<override>(Agent:agent)<transacts>:void = external {}

            OnDeactivate<override>()<transacts>:void = external {}

        unlock_quest_reward<epic_internal> := class(reaction_quest_reward):
            Unlock<epic_internal>:?(/Verse.org:)Progression.unlock = external {}

            UnlockClass<epic_internal>:?subtype((/Verse.org:)Progression.unlock) = external {}

            Operation<epic_internal>:unlock_operation = external {}

            GetReactions<override>()<transacts>:[]gameplay_reaction = external {}

        unlock_operation<native><epic_internal> := enum:
            Unlock
            Lock

        unlock_reaction<native><epic_internal> := class(reward_gameplay_reaction):
            Unlock<epic_internal>:?(/Verse.org:)Progression.unlock = external {}

            UnlockClass<epic_internal>:?subtype((/Verse.org:)Progression.unlock) = external {}

            Operation<native><epic_internal>:unlock_operation = external {}

            OnGrant<override>(Context:reward_gameplay_reaction_context)<transacts>:void = external {}

            ApplyOperationToUnlock<native><final><protected>(Target:(/Verse.org:)Progression.unlock, Source:?entity)<transacts>:void

        ResolveTargetUnlocks<epic_internal>(Unlock:?(/Verse.org:)Progression.unlock, UnlockClass:?subtype((/Verse.org:)Progression.unlock), Participant:entity)<reads>:[](/Verse.org:)Progression.unlock = external {}

        MatchesUnlockClass<epic_internal>(Author:entity, Changed:(/Verse.org:)Progression.unlock, UnlockClass:subtype((/Verse.org:)Progression.unlock))<decides><reads>:void = external {}

        unlock_target_log<native><epic_internal> := class<final>:
            ReportTargetUnlockConflict<native><final><epic_internal>(PartName:string, Unlock:(/Verse.org:)Progression.unlock, UnlockClass:subtype((/Verse.org:)Progression.unlock))<transacts>:void

            ReportNoTarget<native><final><epic_internal>(PartName:string)<transacts>:void

            ReportObjectiveNoTarget<native><final><epic_internal>(PartName:string)<transacts>:void

            ReportFilterRegistrationFailed<native><final><epic_internal>(PartName:string)<transacts>:void

            ReportUnlockNotOwned<native><final><epic_internal>(PartName:string, UnlockClass:subtype((/Verse.org:)Progression.unlock), Author:entity, Unlock:(/Verse.org:)Progression.unlock)<transacts>:void

            ReportRecipientOwnsNoUnlock<native><final><epic_internal>(PartName:string, Recipient:entity, MissingClass:subtype((/Verse.org:)Progression.unlock))<transacts>:void

    xp_changed_mode<epic_internal> := enum:
        LifetimeXPDelta
        XPDelta

    CountedXPDelta<epic_internal>(Event:(/Verse.org:)Progression.xp_changed_event, Mode:xp_changed_mode)<computes>:int = external {}

    xp_changed_verb_filter<epic_internal> := class<concrete>(verb_filter((/Verse.org:)Progression.xp_changed_event)):
        Level<epic_internal>:?(/Verse.org:)Progression.has_progression_level = external {}

        Mode<epic_internal>:xp_changed_mode = external {}

        GetEventType<override>()<computes>:subtype(scene_event) = external {}

        Evaluate<override>(Event:(/Verse.org:)Progression.xp_changed_event)<decides><reads>:void = external {}

        GetDelta<override>(Event:(/Verse.org:)Progression.xp_changed_event)<reads>:float = external {}

    xp_gain_verb_filter<epic_internal> := class<concrete>(verb_filter((/Verse.org:)Progression.xp_changed_event)):
        GetEventType<override>()<computes>:subtype(scene_event) = external {}

        Evaluate<override>(Event:(/Verse.org:)Progression.xp_changed_event)<decides><reads>:void = external {}

        GetDelta<override>(Event:(/Verse.org:)Progression.xp_changed_event)<reads>:float = external {}

    xp_changed_verb_conditional<epic_internal> := class<concrete>(gameplay_conditional_verbs):
        Mode<epic_internal>:xp_changed_mode = external {}

        LevelClass<epic_internal>:?subtype((/Verse.org:)Progression.has_progression_level) = external {}

        VerbFilterTypes<override>:[]concrete_subtype(any_verb_filter) = external {}

        OnVerbMessageReceivedWithDelta<override>(Author:entity, SceneEvent:scene_event, Delta:float):void = external {}

    xp_entitlement<native><epic_internal> := class(ecosystem_entitlement):
        Consumable<override><final>:logic = external {}

    xp_amount_progression_reward_error<epic_internal> := class((/Verse.org:)Progression.progression_reward_error):


    xp_progression_reward<native><epic_internal> := class((/Verse.org:)Progression.progression_reward):
        Level<epic_internal>:?(/Verse.org:)Progression.has_progression_level = external {}

        LevelClass<epic_internal>:?subtype((/Verse.org:)Progression.has_progression_level) = external {}

        Amount<native><epic_internal>:int = external {}

        CanGrant<override>()<reads>:result(void, [](/Verse.org:)Progression.progression_reward_error) = external {}

        OnGrant<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:(/Verse.org:)Progression.progression_reward_grant_context)<transacts>:void = external {}

        GrantXPToLevel<native><final><protected>(Target:(/Verse.org:)Progression.progression_level, Source:?entity)<transacts>:void

        ReportAmountBelowOne<native><final><protected>()<reads>:void

    xp_progression_reward_grant<native><epic_internal> := class((/Verse.org:)Progression.progression_reward_grant):
        Level<native><epic_internal>:(/Verse.org:)Progression.progression_level

        Amount<native><epic_internal>:int

    xp_quest_objective<native><epic_internal> := class(progress_objective, (/Verse.org:)Progression.has_objective_contributors):
        Level<epic_internal>:?(/Verse.org:)Progression.has_progression_level = external {}

        LevelClass<epic_internal>:?subtype((/Verse.org:)Progression.has_progression_level) = external {}

        RequiredXP<epic_internal>:int = external {}

        Mode<epic_internal>:xp_changed_mode = external {}

        var RequiredProgress<override>:float = external {}

        var<private> RegisteredVerbHandles<epic_internal>:[]verb_listener_handle = external {}

        OnActivate<override>()<transacts>:void = external {}

        AddContributor<override>(Agent:agent)<transacts>:void = external {}

        RemoveContributor<override>(Agent:agent)<transacts>:void = external {}

        OnDeactivate<override>()<transacts>:void = external {}

    xp_quest_reward<native><epic_internal> := class(reaction_quest_reward):
        Level<epic_internal>:?(/Verse.org:)Progression.has_progression_level = external {}

        LevelClass<epic_internal>:?subtype((/Verse.org:)Progression.has_progression_level) = external {}

        Amount<native><epic_internal>:int = external {}

        GetReactions<override>()<transacts>:[]gameplay_reaction = external {}

    xp_reaction<native><epic_internal> := class(reward_gameplay_reaction):
        Level<epic_internal>:?(/Verse.org:)Progression.has_progression_level = external {}

        LevelClass<epic_internal>:?subtype((/Verse.org:)Progression.has_progression_level) = external {}

        Amount<native><epic_internal>:int = external {}

        OnGrant<override>(Context:reward_gameplay_reaction_context)<transacts>:void = external {}

        GrantXPToLevel<native><final><protected>(Target:(/Verse.org:)Progression.progression_level, Source:?entity)<transacts>:void