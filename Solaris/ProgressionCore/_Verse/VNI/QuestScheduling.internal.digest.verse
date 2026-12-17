# Verse path: /UnrealEngine.com
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4300}
# Module import path: /UnrealEngine.com/Progression
(/UnrealEngine.com:)Progression<public> := module:
    using {/Verse.org}
    @experimental
    bundle_quest_extension<native><epic_internal> := class<final_super><epic_internal>(quest_extension, (/Verse.org:)Progression.has_quest_bundle):


    @experimental
    expiration_quest_extension<native><epic_internal> := class<final_super><epic_internal>(quest_extension, (/Verse.org:)Progression.has_quest_expiration):


    @experimental
    quest_schedule<native><epic_internal> := class<abstract><unique><castable><epic_internal>:
        Event<native><epic_internal>:concrete_subtype(calendar_event)

        Bundles<native><epic_internal>:[]concrete_subtype((/Verse.org:)Progression.quest_bundle)

    @experimental
    schedule_quest_error<native><epic_internal> := class<abstract><computes><castable><epic_internal>:


    @experimental
    schedule_quest_vetoed_error<native><epic_internal> := class<epic_internal>(schedule_quest_error):


    @experimental
    schedule_quest_failed_error<native><epic_internal> := class<epic_internal>(schedule_quest_error):


    @experimental
    scheduled_quest_granter_component<native><epic_internal> := class<final_super><epic_internal>((/Verse.org:)Progression.quest_granter_component):
        SchedulesToGrant<native><epic_internal>:[]concrete_subtype(quest_schedule)

        ScheduleQuests<native><final><epic_internal>(Manager:(/Verse.org:)Progression.quest_manager_component)<transacts>:result([](/Verse.org:)Progression.quest, []schedule_quest_error)

        ScheduleQuestsOverFrames<final><epic_internal>(Manager:(/Verse.org:)Progression.quest_manager_component)<suspends>:result([](/Verse.org:)Progression.quest, []schedule_quest_error) = external {}

    @experimental
    MakeScheduleQuestsSuccessResult<native_callable><epic_internal>(Quests:[](/Verse.org:)Progression.quest):result([](/Verse.org:)Progression.quest, []schedule_quest_error) = external {}

    @experimental
    MakeScheduleQuestErrorResultFrom<native_callable><epic_internal>(Error:schedule_quest_error):result([](/Verse.org:)Progression.quest, []schedule_quest_error) = external {}