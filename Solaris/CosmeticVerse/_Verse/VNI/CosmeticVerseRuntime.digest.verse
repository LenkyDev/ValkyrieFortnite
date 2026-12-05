# Verse path: /Fortnite.com/Characters
using {/Verse.org/SceneGraph}
using {/Verse.org/Presentation}
using {/Verse.org/Native}
using {/UnrealEngine.com}
@available {MinUploadedAtFNVersion := 4400}
# The Fortnite cosmetic component. Takes the place of cosmetic_component on an entity. Subclasses such as fort_outfit_cosmetic_component add the data for a kind of cosmetic.
fort_cosmetic_component<native><public> := class<epic_internal>((/UnrealEngine.com:)Characters.Cosmetics.cosmetic_component):


@available {MinUploadedAtFNVersion := 4400}
# Dresses the Fortnite character linked to this entity with the loadout's outfit, using the full Fortnite character customization.
# Players are re-dressed in place on top of their own loadout, which is left untouched.
# NPCs spawned by fort_npc_component are re-dressed in place, and their later spawns wear the outfit.
# This component requires linking to a Fortnite character.
fort_cosmetic_loadout_component<native><public> := class<final><epic_internal>((/UnrealEngine.com:)Characters.Cosmetics.cosmetic_loadout_component):


@available {MinUploadedAtFNVersion := 4400}
# The entity prefab for a Fortnite cosmetic: a cosmetic_prefab whose cosmetic component is a fort_cosmetic_component.
fort_cosmetic_prefab<native><public> := class<concrete><epic_internal>((/UnrealEngine.com:)Characters.Cosmetics.cosmetic_prefab):
    CosmeticComponent<override>:fort_cosmetic_component = external {}

@available {MinUploadedAtFNVersion := 4400}
# A Fortnite outfit. A fort_cosmetic_loadout_component dresses the Fortnite character linked to its entity in it. To make one, subclass it and map DefaultCosmeticStyle in Styles to a prefab made in the editor based on a body type template such as masculine_medium_outfit_template. The template the prefab is based on sets the body type.
fort_outfit_cosmetic<native><public> := class<abstract>((/UnrealEngine.com:)Characters.Cosmetics.cosmetic):


@available {MinUploadedAtFNVersion := 4400}
# The Fortnite Creative mannequin outfit. To dress a Fortnite character in it, call SetCosmetic(OutfitCosmeticCategory, creative_mannequin_outfit) on the fort_cosmetic_loadout_component of the character's entity.
creative_mannequin_outfit<public> := class<concrete><final>(fort_outfit_cosmetic):
    Styles<override>:[(/UnrealEngine.com:)Characters.Cosmetics.cosmetic_style]castable_concrete_subtype((/UnrealEngine.com:)Characters.Cosmetics.cosmetic_prefab) = external {}

@available {MinUploadedAtFNVersion := 4400}
# The prefab for the masculine medium body type. To make an outfit with this body type, make a prefab in the editor based on it, remove its existing mesh component (a placeholder cube), add a mesh component with your mesh, then subclass fort_outfit_cosmetic in Verse and map DefaultCosmeticStyle to your prefab in Styles. An entity has only one component of each type, so the placeholder has to be removed before the new mesh component is added.
masculine_medium_outfit_template<public> := class<concrete>(fort_outfit_cosmetic_prefab):
    DescriptionComponent<override>:description_component = external {}

@available {MinUploadedAtFNVersion := 4400}
# The prefab for the feminine medium body type. To make an outfit with this body type, make a prefab in the editor based on it, remove its existing mesh component (a placeholder cube), add a mesh component with your mesh, then subclass fort_outfit_cosmetic in Verse and map DefaultCosmeticStyle to your prefab in Styles. An entity has only one component of each type, so the placeholder has to be removed before the new mesh component is added.
feminine_medium_outfit_template<public> := class<concrete>(fort_outfit_cosmetic_prefab):
    DescriptionComponent<override>:description_component = external {}

@available {MinUploadedAtFNVersion := 4400}
# The prefab for the masculine large body type. To make an outfit with this body type, make a prefab in the editor based on it, remove its existing mesh component (a placeholder cube), add a mesh component with your mesh, then subclass fort_outfit_cosmetic in Verse and map DefaultCosmeticStyle to your prefab in Styles. An entity has only one component of each type, so the placeholder has to be removed before the new mesh component is added.
masculine_large_outfit_template<public> := class<concrete>(fort_outfit_cosmetic_prefab):
    DescriptionComponent<override>:description_component = external {}

@available {MinUploadedAtFNVersion := 4400}
# The prefab for the feminine large body type. To make an outfit with this body type, make a prefab in the editor based on it, remove its existing mesh component (a placeholder cube), add a mesh component with your mesh, then subclass fort_outfit_cosmetic in Verse and map DefaultCosmeticStyle to your prefab in Styles. An entity has only one component of each type, so the placeholder has to be removed before the new mesh component is added.
feminine_large_outfit_template<public> := class<concrete>(fort_outfit_cosmetic_prefab):
    DescriptionComponent<override>:description_component = external {}

@available {MinUploadedAtFNVersion := 4400}
# The Fortnite cosmetic component of an outfit. Also stores the outfit's face for native code.
fort_outfit_cosmetic_component<native><public> := class<final><epic_internal>(fort_cosmetic_component):


@available {MinUploadedAtFNVersion := 4400}
# The entity prefab for a Fortnite outfit: a fort_cosmetic_prefab whose cosmetic component is a fort_outfit_cosmetic_component.
fort_outfit_cosmetic_prefab<native><public> := class<concrete><epic_internal>(fort_cosmetic_prefab):
    MeshComponent<native><public>:mesh_component = external {}

    CosmeticComponent<override>:fort_outfit_cosmetic_component = external {}