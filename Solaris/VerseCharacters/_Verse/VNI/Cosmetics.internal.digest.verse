# Verse path: /UnrealEngine.com
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4400}
# Module import path: /UnrealEngine.com/Characters
Characters<public> := module:
    # Module import path: /UnrealEngine.com/Characters/Cosmetics
    Cosmetics<public> := module:
        using {/Verse.org/Presentation}
        using {/Verse.org/Temporary/EpicGamesRestricted/Network}
        using {/Verse.org/SceneGraph}
        using {/Verse.org/Assets}
        using {/Verse.org/Simulation}
        using {/Verse.org/Native}
        @available {MinUploadedAtFNVersion := 4300}
        # A slot in a cosmetic loadout. Categories are unique, named, module-level instances compared by identity.
        cosmetic_category<native><public> := class<unique><final><allocates>:
            # The display name of this category.
            Name<public>:message

            # The full description of this category.
            Description<public>:message

        @available {MinUploadedAtFNVersion := 4400}
        # A style a cosmetic can be presented in, such as Fortnite or LEGO. Styles are unique, named, module-level instances compared by identity.
        cosmetic_style<native><public> := class<unique><final><allocates><epic_internal>:
            # The display name of this style.
            Name<public>:message

            # The full description of this style.
            Description<public>:message

        @available {MinUploadedAtFNVersion := 4400}
        # The style every cosmetic provides. Its prefab is the cosmetic's display data, and the fallback for styles the cosmetic does not provide.
        DefaultCosmeticStyle<public>:cosmetic_style = external {}

        @available {MinUploadedAtFNVersion := 4400}
        InternalGetDefaultCosmeticStyle<native_callable><epic_internal>()<computes>:cosmetic_style = external {}

        cosmetic<native><public> := class<abstract><unique><castable>:
            @available {MinUploadedAtFNVersion := 4400}
            @editable
            # The prefab that presents this cosmetic in each style. The DefaultCosmeticStyle prefab's description_component and icon_component are the cosmetic's display data.
            Styles<native><public>:[cosmetic_style]castable_concrete_subtype(cosmetic_prefab) = external {}

            # Display name, read from the default style's prefab.
            GetName<native><public>()<reads>:message

            # Full description, read from the default style's prefab.
            GetDescription<native><public>()<reads>:message

            # Short description, read from the default style's prefab.
            GetShortDescription<native><public>()<reads>:message

            # Icon, if the default style's prefab has one.
            GetIcon<native><public>()<reads>:?texture

        @available {MinUploadedAtFNVersion := 4300}
        # Lives on the base character entity
        cosmetic_loadout_component<native><public> := class<final_super><epic_internal>(component):
            @editable
            var<private> CosmeticLoadout<native><public>:[cosmetic_category]castable_concrete_subtype(cosmetic) = external {}

            # Put NewCosmetic in Category, replacing whatever occupied it.
            SetCosmetic<final><native><public>(Category:cosmetic_category, NewCosmetic:castable_concrete_subtype(cosmetic)):void

            @available {MinUploadedAtFNVersion := 4400}
            @replicated("")
            var<private> ReplicatedPrefabInstances<native><epic_internal>:[]cosmetic_prefab = external {}

            # Applies the authored loadout through the same path a runtime change takes.
            OnAddedToScene<override>():void = external {}

        @available {MinUploadedAtFNVersion := 4400}
        # Marks an entity as a cosmetic. A cosmetic_prefab pairs it with the icon_component and description_component that present the cosmetic.
        cosmetic_component<native><public> := class<final_super>(component):


        @available {MinUploadedAtFNVersion := 4400}
        # The entity prefab for a cosmetic. Its icon_component and description_component provide the cosmetic's icon, name and descriptions.
        cosmetic_prefab<native><public> := class<concrete>(entity):
            @field("Components")
            # Marks the entity as a cosmetic.
            CosmeticComponent<native><public>:cosmetic_component = external {}

            @field("Components")
            # Provides the icon representing this cosmetic.
            IconComponent<native><public>:icon_component = external {}

            @field("Components")
            # Provides the name and descriptions of this cosmetic.
            DescriptionComponent<native><public>:description_component = external {}

        # Module import path: /UnrealEngine.com/Characters/Cosmetics/Outfits
        Outfits<public> := module:
            using {/Verse.org/Native}
            @available {MinUploadedAtFNVersion := 4300}
            OutfitCosmeticCategory<public>:cosmetic_category = external {}

            @available {MinUploadedAtFNVersion := 4400}
            InternalGetOutfitCosmeticCategory<native_callable><epic_internal>()<computes>:cosmetic_category = external {}