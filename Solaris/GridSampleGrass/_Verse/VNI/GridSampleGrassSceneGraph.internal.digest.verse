# Verse path: /UnrealEngine.com
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4400}
# Module import path: /UnrealEngine.com/GridSampleGrass
GridSampleGrass<epic_internal> := module:
    using {/Verse.org/SceneGraph}
    using {/Verse.org/Temporary/EpicGamesRestricted/Network}
    using {/Verse.org/Native}
    using {/Verse.org/Assets}
    # A reusable asset containing Grid Sample Grass appearance settings.
    grid_sample_grass_preset<native><epic_internal> := class<computes><final><epic_internal>(asset):


    @import_as("/Script/GridSampleGrass.FGridSampleGrassTuning")
    # Editor-authored grass settings. Runtime Verse code changes appearance by assigning Preset.
    grid_sample_grass_tuning<native><epic_internal> := struct<concrete>:


    MakeDefaultTuning<native><epic_internal>()<converges>:grid_sample_grass_tuning

    @replicatable
    @import_as("/Script/GridSampleGrassSceneGraph.FGridSampleGrassEntityOutline")
    # Editor-authored coverage points. Runtime Verse construction or editing of this outline is not exposed.
    grid_sample_grass_outline<native><epic_internal> := struct<concrete>:


    # Grows grass inside an entity outline or rectangle. Patches with matching settings share one grass field.
    grid_sample_grass_component<native><epic_internal> := class<final_super>(component, enableable):
        OnInitializedInternal<native><override>():void

        OnUninitializingInternal<native><override>():void

        OnAddedToSceneInternal<native><override>():void

        OnRemovingFromSceneInternal<native><override>():void

        # Shared grass appearance. Assign a preset to change appearance at runtime. Clearing it restores editor-authored local tuning.
        var Preset<epic_internal>:?grid_sample_grass_preset = external {}

        # Fits an empty outline to descendant mesh bounds. Manual dimensions apply when no usable meshes exist.
        var UseOwnerBounds<epic_internal>:logic = external {}

        # Shows this grass patch.
        Enable<native><override>():void

        # Hides this grass patch without removing its settings or outline.
        Disable<native><override>():void

        # Succeeds when this patch is enabled. Scene membership also determines whether it can render.
        IsEnabled<native><override>()<transacts><decides>:void

        # Half the manual width in centimeters, before entity scale. Used when no outline or owner bounds apply.
        var HalfWidthCm<epic_internal>:float = external {}

        # Half the manual depth in centimeters, before entity scale. Used when no outline or owner bounds apply.
        var HalfDepthCm<epic_internal>:float = external {}

        # Uses Landscape terrain heights instead of the entity plane. Shown as Enable Heightmap in the editor.
        var UseLandscapeHeight<epic_internal>:logic = external {}

        # Hides this patch for any camera below the field, for example a replay camera under a pitch. Ignored on Landscape terrain.
        var HideBelowField<epic_internal>:logic = external {}

        # The grass hides once the camera drops below this height, in centimeters, above the nearest grass surface. Negative lets the camera dip under the surface first.
        var HideBelowFieldOffsetCm<epic_internal>:float = external {}

    # Where a grass exclusion gets its shape from.
    grid_sample_grass_exclusion_shape<native><epic_internal> := enum<open>:
        # Computes the shape from the visible meshes of the entity and everything below it, whenever they change. Use this for anything that tumbles, like a ball.
        MeshFootprint
        # Uses the authored outline, which moves with the entity. Use this for props that slide and turn on the ground.
        CustomOutline

    # Clears every Grid Sample Grass field beneath this entity's meshes, regardless of preset. Descendant meshes can cover a whole prefab.
    grid_sample_grass_exclusion_component<native><epic_internal> := class<final_super>(component, enableable):
        OnAddedToSceneInternal<native><override>():void

        OnRemovingFromSceneInternal<native><override>():void

        # Enables grass exclusion beneath the selected meshes.
        Enable<native><override>():void

        # Stops excluding grass without removing this component's settings.
        Disable<native><override>():void

        # Succeeds when this exclusion is enabled.
        IsEnabled<native><override>()<transacts><decides>:void

        @deprecated {Message := "Exclusions always use the visible meshes of the entity and everything below it. This setting has no effect."}
        # Includes meshes on all descendant entities, so one exclusion can cover a whole prefab.
        var IncludeDescendantMeshes<epic_internal>:logic = external {}

        # Expands the footprint in centimeters. Negative values shrink it. At zero the grass stops at the shape itself.
        var EdgeOffset<epic_internal>:float = external {}

        @deprecated {Message := "Mesh footprints always use the tight shape. This setting has no effect."}
        # Uses simple collision outlines when available, otherwise mesh bounds. Only applies when `Shape` is `MeshFootprint`.
        var UseTightFootprint<epic_internal>:logic = external {}

        # Selects whether the exclusion shape comes from the meshes (`MeshFootprint`) or the authored outline (`CustomOutline`).
        var Shape<epic_internal>:grid_sample_grass_exclusion_shape = external {}

        # Keeps grass under elevated meshes whose bottom is farther than MaxGroundGap from the grass surface.
        var OnlyAffectNearGround<epic_internal>:logic = external {}

        # Maximum distance in centimeters from the grass surface to the mesh bottom. Used when OnlyAffectNearGround is enabled.
        var MaxGroundGap<epic_internal>:float = external {}