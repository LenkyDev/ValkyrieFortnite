# Verse path: /Verse.org
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4300}
# Module import path: /Verse.org/Progression
Progression<public> := module:
    using {/Verse.org/SceneGraph}
    composite_progression_reward<epic_internal> := class(progression_reward):
        Rewards<epic_internal>:[]progression_reward = external {}

        OnGrant<override>(Context:progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:progression_reward_grant_context)<transacts>:void = external {}

    has_progression_rewards<epic_internal> := interface:
        var Rewards<epic_internal>:[]progression_reward = external {}

        GrantRewards<final><epic_internal>(Recipients:[]progression_reward_recipient, Source:progression_reward_source)<transacts>:[]progression_reward_grant = external {}

        PreviewRecipients<final><epic_internal>(Recipients:[]progression_reward_recipient)<reads>:[]tuple(progression_reward, []progression_reward_recipient) = external {}

        PreviewGrants<final><epic_internal>(Recipient:progression_reward_recipient, Source:progression_reward_source)<transacts>:[]progression_reward_grant = external {}

        CanReceive<epic_internal>(Recipient:progression_reward_recipient, Reward:progression_reward)<reads>:result(void, []progression_reward_error) = external {}

        AcceptedRecipients<final><epic_internal>(Reward:progression_reward, Recipients:[]progression_reward_recipient)<reads>:[]progression_reward_recipient = external {}

    grant_progression_reward_error<native><epic_internal> := class<epic_internal>(progression_reward_error):


    progression_reward<native><epic_internal> := class<abstract><unique><castable>:
        Grant<native><final><epic_internal>(Recipient:progression_reward_recipient, Source:progression_reward_source)<transacts>:result(progression_reward_grant, []progression_reward_error)

        GrantAll<native><final><epic_internal>(Recipients:[]progression_reward_recipient, Source:progression_reward_source)<transacts>:result([]progression_reward_grant, []progression_reward_error)

        PreviewGrant<native><final><epic_internal>(Recipient:progression_reward_recipient, Source:progression_reward_source)<transacts>:result(progression_reward_grant, []progression_reward_error)

        PreviewRecipients<native><final><epic_internal>(Recipients:[]progression_reward_recipient)<reads>:result([]progression_reward_recipient, []progression_reward_error)

        CanGrant<native_callable><epic_internal>()<reads>:result(void, []progression_reward_error) = external {}

        CanReceive<native_callable><epic_internal>(Recipient:progression_reward_recipient)<reads>:result(void, []progression_reward_error) = external {}

        OnGrant<native_callable><protected>(Context:progression_reward_grant_context)<transacts>:void

        OnPreview<native_callable><protected>(Context:progression_reward_grant_context)<transacts>:void

        RewardGrantedEvent<native><final><epic_internal>:listenable(progression_reward_grant) = external {}

    progression_reward_error<native><epic_internal> := class<abstract><computes><castable>:


    receive_progression_reward_error<native><epic_internal> := class<epic_internal>(progression_reward_error):


    record_progression_reward_error<native><epic_internal> := class<epic_internal>(progression_reward_error):


    progression_reward_grant<native><epic_internal> := class<abstract><unique><castable>:
        Recipient<native><epic_internal>:progression_reward_recipient

        var<private> bIsPreview<native><epic_internal>:logic = external {}

        var<private> Parent<native><epic_internal>:?nested_progression_reward_grant = external {}

        var<private> RecordId<native><epic_internal>:?string = external {}

        GetReward<final><epic_internal>()<reads>:progression_reward = external {}

        GetSource<final><epic_internal>()<reads>:progression_reward_source = external {}

        GetGrantedAtUnixSeconds<native><final><epic_internal>()<reads>:int

        GetLeaves<native><final><epic_internal>()<reads>:[]progression_reward_grant

        GetRoot<native><final><epic_internal>()<reads>:progression_reward_grant

        CanRecordGrants<native><final><epic_internal>()<reads>:result(void, []progression_reward_error)

    nested_progression_reward_grant<native><epic_internal> := class<final>(progression_reward_grant):
        var<private> Children<native><epic_internal>:[]progression_reward_grant = external {}

    unknown_progression_reward_grant<native><epic_internal> := class<final>(progression_reward_grant):


    progression_reward_grant_context<native><epic_internal> := class<final>:
        Recipients<native><epic_internal>:[]progression_reward_recipient

        Source<native><epic_internal>:progression_reward_source

        bIsPreview<native><epic_internal>:logic = external {}

        GetEntity<native><final><epic_internal>()<reads>:?entity

        AddGrant<native><final><epic_internal>(Grant:progression_reward_grant)<transacts>:void

        NestReward<native><final><epic_internal>(Nested:progression_reward)<transacts>:void

    progression_reward_log<native><epic_internal> := class<final>:
        ReportGrantRefused<native><final><epic_internal>(Reward:progression_reward)<transacts>:void

        ReportNothingToPay<native><final><epic_internal>(Reward:progression_reward)<transacts>:void

        ReportOwnerHasNoRewards<native><final><epic_internal>()<transacts>:void

        ReportAlternateWithoutRequirement<native><final><epic_internal>(Reward:progression_reward)<transacts>:void

        ReportReactionFailed<native><final><epic_internal>(Reward:progression_reward, Index:int, Count:int)<transacts>:void

        ReportNoRecipientEntity<native><final><epic_internal>(Reward:progression_reward)<transacts>:void

        ReportNoReactions<native><final><epic_internal>(Reward:progression_reward)<transacts>:void

    progression_reward_recipient<native><epic_internal> := class<abstract><unique><castable>:
        MaxReceivedGrants<native><epic_internal>:int = external {}

        GetEntity<native_callable><epic_internal>()<reads>:?entity = external {}

        CanReceive<native_callable><epic_internal>(Reward:progression_reward)<reads>:result(void, []progression_reward_error) = external {}

        var<private> ReceivedGrants<native><epic_internal>:[]progression_reward_grant = external {}

        RewardsReceivedEvent<native><final><epic_internal>:listenable([]progression_reward_grant) = external {}

        GetUnrecordedGrantIds<native><final><epic_internal>()<reads>:[]string

    entity_progression_reward_recipient<native><epic_internal> := class(progression_reward_recipient):
        Owner<native><epic_internal>:entity

        GetEntity<override><final>()<reads>:?entity = external {}

    RegisterRewardRecipient<native><epic_internal>(Recipient:entity_progression_reward_recipient):void

    UnregisterRewardRecipient<native><epic_internal>(Recipient:entity_progression_reward_recipient):void

    FindRewardRecipient<native><epic_internal>(Owner:entity)<decides><reads>:entity_progression_reward_recipient

    FindRewardRecipients<native><epic_internal>(Reward:progression_reward, Entities:[]entity)<reads>:[]progression_reward_recipient

    GrantRewardToEntities<epic_internal>(Reward:progression_reward, Entities:[]entity, Source:progression_reward_source)<transacts>:result([]progression_reward_grant, []progression_reward_error) = external {}

    # Module import path: /Verse.org/Progression/ProgressionRewardResults
    ProgressionRewardResults<epic_internal> := module:
        MakeRewardSuccessResult<native_callable><epic_internal>():result(void, []progression_reward_error) = external {}

        MakeGrantRefusedResult<native_callable><epic_internal>():result(void, []progression_reward_error) = external {}

        MakeReceiveRefusedResult<native_callable><epic_internal>():result(void, []progression_reward_error) = external {}

        MakeRecordRefusedResult<native_callable><epic_internal>():result(void, []progression_reward_error) = external {}

        MakeRewardGrantSuccessResult<native_callable><epic_internal>(Grant:progression_reward_grant):result(progression_reward_grant, []progression_reward_error) = external {}

        MakeRewardGrantsSuccessResult<native_callable><epic_internal>(Grants:[]progression_reward_grant):result([]progression_reward_grant, []progression_reward_error) = external {}

        MakeRewardRecipientsSuccessResult<native_callable><epic_internal>(Recipients:[]progression_reward_recipient):result([]progression_reward_recipient, []progression_reward_error) = external {}

    progression_reward_source<native><epic_internal> := class<abstract><unique><castable>:
        GetSourceId<native_callable><epic_internal>()<reads>:string

        GetEntity<native_callable><epic_internal>()<reads>:?entity = external {}

    entity_progression_reward_source<native><epic_internal> := class<final>(progression_reward_source):
        Entity<native><epic_internal>:entity

        GetSourceId<override><native>()<reads>:string

        GetEntity<override>()<reads>:?entity = external {}

    weighted_progression_reward_pick_mode<native><epic_internal> := enum:
        ByWeight
        Uniform
        All

    progression_reward_requirement<epic_internal> := class<abstract><castable>:
        IsMet<epic_internal>(Owner:?entity)<decides><reads>:void

    has_progression_reward_weight<epic_internal> := interface:
        Weight<epic_internal>:float = external {}

        Requirement<epic_internal>:?progression_reward_requirement = external {}

    progression_reward_weight<epic_internal> := class<final>(has_progression_reward_weight):


    weighted_progression_reward_entry<native><epic_internal> := class<final>(has_progression_reward_weight):
        Reward<native><epic_internal>:progression_reward

        AlternateWeights<epic_internal>:[]has_progression_reward_weight = external {}

    weighted_progression_reward<native><epic_internal> := class(progression_reward):
        Entries<native><epic_internal>:[]weighted_progression_reward_entry = external {}

        PickMode<native><epic_internal>:weighted_progression_reward_pick_mode = external {}

        MinPicks<native><epic_internal>:int = external {}

        MaxPicks<native><epic_internal>:int = external {}

        bAllowDuplicatePicks<native><epic_internal>:logic = external {}

        OnGrant<override>(Context:progression_reward_grant_context)<transacts>:void = external {}

        OnPreview<override>(Context:progression_reward_grant_context)<transacts>:void = external {}

        PickIndices<native><final><protected>(Weights:[]float)<transacts>:[]int

    weighted_progression_reward_preview_grant<native><epic_internal> := class<final>(progression_reward_grant):
        Entries<native><epic_internal>:[]weighted_progression_reward_entry

        PickMode<native><epic_internal>:weighted_progression_reward_pick_mode

        MinPicks<native><epic_internal>:int

        MaxPicks<native><epic_internal>:int

        EffectiveWeights<native><epic_internal>:[]float

        Previews<native><epic_internal>:[]?progression_reward_grant