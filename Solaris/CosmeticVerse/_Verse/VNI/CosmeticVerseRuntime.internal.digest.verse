# Verse path: /Fortnite.com/Characters
using {/Verse.org/Presentation}
using {/UnrealEngine.com/Itemization}
using {/Verse.org/SceneGraph}
using {/Verse.org/Native}
using {/UnrealEngine.com}
using {/Verse.org/Simulation}
using {/Verse.org/Assets}
@predicts_compatible
# Verse identity for a Fortnite item definition, such as a vehicle cosmetic.
cosmetic_definition<native><epic_internal> := class<concrete>(asset):
    # Display name, read from the item definition.
    GetName<native><public>()<reads>:message

    # Internal-only. Succeeds if this cosmetic and `OtherCosmetic` resolve to the same item definition. Nothing is loaded.
    # Use this instead of `=`, which compares objects.
    IsSame<native><epic_internal>(OtherCosmetic:cosmetic_definition)<decides><reads>:void

    # Full description, read from the item definition.
    GetDescription<native><public>()<reads>:message

    # Short description, read from the item definition.
    GetShortDescription<native><public>()<reads>:message

    # Icon, if the item definition has one.
    GetIcon<native><public>()<reads>:?texture

# Internal-only way to check whether a player has a given cosmetic equipped.
# `InAgent` must have a player controller, since the loadout is read from that controller.
# Intended for Epic-internal Verse code only; do not expose this to creator-facing APIs.
# Succeeds if `InAgent` has `Cosmetic` equipped.
# Fails if:
#  * `InAgent` has no player controller.
#  * `Cosmetic` does not resolve to a known item definition.
#  * `Cosmetic` is not equipped in any of the agent's loadout slots.
IsCosmeticEquipped<native><epic_internal>(InAgent:agent, Cosmetic:cosmetic_definition)<decides><reads>:void

# Internal-only way to check whether a player owns a given cosmetic.
# `InAgent` must have a player controller, since ownership is read from that player's account profile.
# Intended for Epic-internal Verse code only; do not expose this to creator-facing APIs.
# Succeeds if `InAgent` owns `Cosmetic`.
# Fails if:
#  * `InAgent` has no player controller.
#  * The account profile is not available.
#  * `Cosmetic` does not resolve to a known item definition.
#  * `InAgent` does not own `Cosmetic`.
IsCosmeticOwned<native><epic_internal>(InAgent:agent, Cosmetic:cosmetic_definition)<decides><reads>:void

@experimental
# Internal-only way to get the cosmetic a player has equipped in a loadout slot. Nothing is loaded.
# `SlotTagName` must be the exact slot tag, such as `LoadoutSlot.Vehicle.Body.Coronado`.
# Returns a new object on each call; compare it with `cosmetic_definition.IsSame`, not `=`.
# Fails if `InAgent` has no player controller, the tag is unknown, or the slot is missing or empty.
GetEquippedCosmeticForSlot<native><epic_internal>(InAgent:agent, SlotTagName:string)<decides><reads>:cosmetic_definition

@available {MinUploadedAtFNVersion := 4400}
# The Fortnite cosmetic component. Takes the place of cosmetic_component on an entity. Subclasses such as fort_outfit_cosmetic_component add the data for a kind of cosmetic.
fort_cosmetic_component<native><public> := class<epic_internal>((/UnrealEngine.com:)Characters.Cosmetics.cosmetic_component):


@available {MinUploadedAtFNVersion := 4400}
# Dresses the Fortnite character linked to this entity with the loadout's outfit, using the full Fortnite character customization.
# Players are re-dressed in place on top of their own loadout, which is left untouched.
# NPCs spawned by fort_npc_component are re-dressed in place, and their later spawns wear the outfit.
# This component requires linking to a Fortnite character.
fort_cosmetic_loadout_component<native><public> := class<final><epic_internal>((/UnrealEngine.com:)Characters.Cosmetics.cosmetic_loadout_component, pawn_controller_interop_interface, bounded):
    HandlePawnControllerChanged<override><native>(Info:pawn_linked_info):void

    # Returns the bounds of the editor preview of the outfit, in world space. Not valid in game worlds.
    GetBoundedGlobalBox<override><native>()<reads>:bounded_box

    # Returns the bounds of the editor preview of the outfit, in local space. Not valid in game worlds.
    GetBoundedLocalBox<override><native>()<reads>:bounded_box

@available {MinUploadedAtFNVersion := 4400}
# The entity prefab for a Fortnite cosmetic: a cosmetic_prefab whose cosmetic component is a fort_cosmetic_component.
fort_cosmetic_prefab<native><public> := class<concrete><epic_internal>((/UnrealEngine.com:)Characters.Cosmetics.cosmetic_prefab):
    CosmeticComponent<override>:fort_cosmetic_component = external {}

@available {MinUploadedAtFNVersion := 4400}
# The Fortnite style for cosmetics.
FortniteCosmeticStyle<epic_internal>:(/UnrealEngine.com:)Characters.Cosmetics.cosmetic_style = external {}

@available {MinUploadedAtFNVersion := 4400}
# A Fortnite outfit. A fort_cosmetic_loadout_component dresses the Fortnite character linked to its entity in it. To make one, subclass it and map DefaultCosmeticStyle in Styles to a prefab made in the editor based on a body type template such as masculine_medium_outfit_template. The template the prefab is based on sets the body type.
fort_outfit_cosmetic<native><public> := class<abstract>((/UnrealEngine.com:)Characters.Cosmetics.cosmetic):
    CharacterItemDefinition<native><epic_internal>:?item_definition = external {}

@available {MinUploadedAtFNVersion := 4400}
creative_mannequin_outfit_prefab<epic_internal> := class<concrete><final><epic_internal>(fort_outfit_cosmetic_prefab):
    IconComponent<override>:icon_component = external {}

    DescriptionComponent<override>:description_component = external {}

@available {MinUploadedAtFNVersion := 4400}
# The Fortnite Creative mannequin outfit. To dress a Fortnite character in it, call SetCosmetic(OutfitCosmeticCategory, creative_mannequin_outfit) on the fort_cosmetic_loadout_component of the character's entity.
creative_mannequin_outfit<public> := class<concrete><final>(fort_outfit_cosmetic):
    CharacterItemDefinition<override>:?item_definition = external {}

    Styles<override>:[(/UnrealEngine.com:)Characters.Cosmetics.cosmetic_style]castable_concrete_subtype((/UnrealEngine.com:)Characters.Cosmetics.cosmetic_prefab) = external {}

@available {MinUploadedAtFNVersion := 4400}
# The prefab for the masculine medium body type. To make an outfit with this body type, make a prefab in the editor based on it, remove its existing mesh component (a placeholder cube), add a mesh component with your mesh, then subclass fort_outfit_cosmetic in Verse and map DefaultCosmeticStyle to your prefab in Styles. An entity has only one component of each type, so the placeholder has to be removed before the new mesh component is added.
masculine_medium_outfit_template<public> := class<concrete>(fort_outfit_cosmetic_prefab):
    CharacterItemDefinition<override>:?item_definition = external {}

    DescriptionComponent<override>:description_component = external {}

@available {MinUploadedAtFNVersion := 4400}
# The prefab for the feminine medium body type. To make an outfit with this body type, make a prefab in the editor based on it, remove its existing mesh component (a placeholder cube), add a mesh component with your mesh, then subclass fort_outfit_cosmetic in Verse and map DefaultCosmeticStyle to your prefab in Styles. An entity has only one component of each type, so the placeholder has to be removed before the new mesh component is added.
feminine_medium_outfit_template<public> := class<concrete>(fort_outfit_cosmetic_prefab):
    CharacterItemDefinition<override>:?item_definition = external {}

    DescriptionComponent<override>:description_component = external {}

@available {MinUploadedAtFNVersion := 4400}
# The prefab for the masculine large body type. To make an outfit with this body type, make a prefab in the editor based on it, remove its existing mesh component (a placeholder cube), add a mesh component with your mesh, then subclass fort_outfit_cosmetic in Verse and map DefaultCosmeticStyle to your prefab in Styles. An entity has only one component of each type, so the placeholder has to be removed before the new mesh component is added.
masculine_large_outfit_template<public> := class<concrete>(fort_outfit_cosmetic_prefab):
    CharacterItemDefinition<override>:?item_definition = external {}

    DescriptionComponent<override>:description_component = external {}

@available {MinUploadedAtFNVersion := 4400}
# The prefab for the feminine large body type. To make an outfit with this body type, make a prefab in the editor based on it, remove its existing mesh component (a placeholder cube), add a mesh component with your mesh, then subclass fort_outfit_cosmetic in Verse and map DefaultCosmeticStyle to your prefab in Styles. An entity has only one component of each type, so the placeholder has to be removed before the new mesh component is added.
feminine_large_outfit_template<public> := class<concrete>(fort_outfit_cosmetic_prefab):
    CharacterItemDefinition<override>:?item_definition = external {}

    DescriptionComponent<override>:description_component = external {}

@available {MinUploadedAtFNVersion := 4400}
@deprecated {Message := "Use masculine_medium_outfit_template instead."}
Body_Type_A_Template_Prefab<epic_internal> := class<concrete>(masculine_medium_outfit_template):


@available {MinUploadedAtFNVersion := 4400}
@deprecated {Message := "Subclass fort_outfit_cosmetic with a prefab based on masculine_medium_outfit_template instead."}
Body_Type_A_Template<epic_internal> := class<concrete><epic_internal>(fort_outfit_cosmetic):
    Styles<override>:[(/UnrealEngine.com:)Characters.Cosmetics.cosmetic_style]castable_concrete_subtype((/UnrealEngine.com:)Characters.Cosmetics.cosmetic_prefab) = external {}

@available {MinUploadedAtFNVersion := 4400}
@deprecated {Message := "Use feminine_medium_outfit_template instead."}
Body_Type_B_Template_Prefab<epic_internal> := class<concrete>(feminine_medium_outfit_template):


@available {MinUploadedAtFNVersion := 4400}
@deprecated {Message := "Subclass fort_outfit_cosmetic with a prefab based on feminine_medium_outfit_template instead."}
Body_Type_B_Template<epic_internal> := class<concrete><epic_internal>(fort_outfit_cosmetic):
    Styles<override>:[(/UnrealEngine.com:)Characters.Cosmetics.cosmetic_style]castable_concrete_subtype((/UnrealEngine.com:)Characters.Cosmetics.cosmetic_prefab) = external {}

@available {MinUploadedAtFNVersion := 4400}
@deprecated {Message := "Use masculine_large_outfit_template instead."}
Body_Type_C_Template_Prefab<epic_internal> := class<concrete>(masculine_large_outfit_template):


@available {MinUploadedAtFNVersion := 4400}
@deprecated {Message := "Subclass fort_outfit_cosmetic with a prefab based on masculine_large_outfit_template instead."}
Body_Type_C_Template<epic_internal> := class<concrete><epic_internal>(fort_outfit_cosmetic):
    Styles<override>:[(/UnrealEngine.com:)Characters.Cosmetics.cosmetic_style]castable_concrete_subtype((/UnrealEngine.com:)Characters.Cosmetics.cosmetic_prefab) = external {}

@available {MinUploadedAtFNVersion := 4400}
@deprecated {Message := "Use feminine_large_outfit_template instead."}
Body_Type_D_Template_Prefab<epic_internal> := class<concrete>(feminine_large_outfit_template):


@available {MinUploadedAtFNVersion := 4400}
@deprecated {Message := "Subclass fort_outfit_cosmetic with a prefab based on feminine_large_outfit_template instead."}
Body_Type_D_Template<epic_internal> := class<concrete><epic_internal>(fort_outfit_cosmetic):
    Styles<override>:[(/UnrealEngine.com:)Characters.Cosmetics.cosmetic_style]castable_concrete_subtype((/UnrealEngine.com:)Characters.Cosmetics.cosmetic_prefab) = external {}

@available {MinUploadedAtFNVersion := 4400}
# The Fortnite cosmetic component of an outfit. Also stores the outfit's face for native code.
fort_outfit_cosmetic_component<native><public> := class<final><epic_internal>(fort_cosmetic_component):


@available {MinUploadedAtFNVersion := 4400}
@hide_in_editor
# The entity prefab for a Fortnite outfit: a fort_cosmetic_prefab whose cosmetic component is a fort_outfit_cosmetic_component.
fort_outfit_cosmetic_prefab<native><public> := class<concrete><epic_internal>(fort_cosmetic_prefab):
    @field("Components")
    MeshComponent<native><public>:mesh_component = external {}

    CosmeticComponent<override>:fort_outfit_cosmetic_component = external {}

    CharacterItemDefinition<native><epic_internal>:?item_definition = external {}