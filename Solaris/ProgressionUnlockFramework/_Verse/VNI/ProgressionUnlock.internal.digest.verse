# Verse path: /Verse.org
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4300}
# Module import path: /Verse.org/Progression
Progression<public> := module:
    using {/Verse.org/Simulation}
    using {/Verse.org/SceneGraph}
    has_unlocks<native><epic_internal> := interface:
        var<protected> Unlocks<native><epic_internal>:[]unlock = external {}

        FindUnlock<epic_internal>(UnlockClass:subtype(unlock))<decides><reads>:unlock

    unlock<native><epic_internal> := class<abstract><unique><castable>:
        UnlockChangedEvent<native><final><epic_internal>:listenable(unlock_changed_event) = external {}

        var<private> UnlockedTime<native><epic_internal>:?int = external {}

        IsUnlocked<native><final><epic_internal>()<decides><reads>:void

        Unlock<native><final><epic_internal>():void

        UnlockFrom<native><final><epic_internal>(Source:?entity):void

        Lock<native><final><epic_internal>():void

        LockFrom<native><final><epic_internal>(Source:?entity):void

        GetClassPath<native><final><epic_internal>()<reads>:string

        RestoreState<native><final><epic_internal>(UnixSeconds:int):void

    unlock_changed_event<native><epic_internal> := class(scene_event):
        Unlock<native><epic_internal>:?unlock = external {}

        OldUnlockedTime<native><epic_internal>:int = external {}

        NewUnlockedTime<native><epic_internal>:int = external {}

        Source<native><epic_internal>:?entity = external {}

    unlock_collection<native><epic_internal> := class<unique>(has_unlocks):
        UnlockAddedEvent<native><final><epic_internal>:listenable(unlock) = external {}

        UnlockRemovedEvent<native><final><epic_internal>:listenable(unlock) = external {}

        UnlockChangedEvent<native><final><epic_internal>:listenable(unlock_changed_event) = external {}

        FindUnlock<override><native>(UnlockClass:subtype(unlock))<decides><reads>:unlock

        AddUnlock<native><epic_internal>(Unlock:unlock):logic

        RemoveUnlock<native><epic_internal>(Unlock:unlock):logic

    GetUnlocksOwnedBy<native><epic_internal>(Owner:entity, HostClass:subtype(has_unlocks))<reads>:[]unlock

    FindUnlockOwnedBy<native><epic_internal>(Owner:entity, UnlockClass:subtype(unlock))<decides><reads>:unlock

    RegisterUnlockCollection<native><epic_internal>(Collection:unlock_collection, Owner:entity):void

    UnregisterUnlockCollection<native><epic_internal>(Collection:unlock_collection):void

    SetUnlockCollectionObservers<native><epic_internal>(Collection:unlock_collection, Observers:[]agent):void