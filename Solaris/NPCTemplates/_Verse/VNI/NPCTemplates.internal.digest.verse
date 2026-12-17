# Verse path: /Fortnite.com/Characters
using {/UnrealEngine.com/HealthPipeline}
using {/Fortnite.com/Animation/PlayAnimation}
using {/Verse.org/Presentation}
using {/Fortnite.com/AI}
using {/Verse.org/SceneGraph}
using {/Verse.org/Native}
using {/UnrealEngine.com}
using {/Verse.org/Simulation}
@available {MinUploadedAtFNVersion := 4400}
@experimental
# The base entity prefab for a creator customizable NPC that moves like a player character
humanoid_template<native><epic_internal> := class<concrete>(npc_template):
    @field("Components")
    # Grants the character the ability to traverse water at the surface.
    SwimComponent<native><epic_internal>:fort_swim_component = external {}

    @field("Components")
    # Grants a vertical launch.
    JumpComponent<native><epic_internal>:fort_jump_component = external {}

    @field("Components")
    # Grants Sprint: a raised movement speed sustained by energy.
    SprintComponent<native><epic_internal>:fort_sprint_component = external {}

    @field("Components")
    # Grants a crouched stance with a reduced movement speed and collision profile.
    CrouchComponent<native><epic_internal>:fort_crouch_component = external {}

    @field("Components")
    # Grants a momentum-preserving slide out of a run.
    SlideComponent<native><epic_internal>:fort_slide_component = external {}

    @field("Components")
    # Grants an amplified vertical and horizontal launch when jumping from a ledge while sprinting.
    BoostedJumpComponent<native><epic_internal>:fort_boosted_jump_component = external {}

    @field("Components")
    # Grants traversal over low obstacles without loss of forward speed.
    HurdleComponent<native><epic_internal>:fort_hurdle_component = external {}

    @field("Components")
    # Grants traversal onto ledges above hurdle height.
    MantleComponent<native><epic_internal>:fort_mantle_component = external {}

    @field("Components")
    # Grants a deployable glider providing steerable, speed-limited descent.
    GlideComponent<native><epic_internal>:fort_glide_component = external {}

    @field("Components")
    # Grants controlled free-fall.
    SkydiveComponent<native><epic_internal>:fort_skydive_component = external {}

    @field("Components")
    # Grants a downed state on lethal damage, from which the character can be revived before elimination.
    DownButNotOutComponent<native><epic_internal>:fort_down_but_not_out_component = external {}

    @field("Components")
    # Holds the cosmetics applied to the character, one per cosmetic category.
    CosmeticLoadoutComponent<native><epic_internal>:(/UnrealEngine.com:)Characters.Cosmetics.cosmetic_loadout_component = external {}

@available {MinUploadedAtFNVersion := 4300}
@experimental
# The base entity prefab for a creator customizable NPC
npc_template<native><epic_internal> := class<concrete>(entity, transform_bridge_offset_interface):
    GetTransformOrigin<override>()<reads>:?transform_bridge_origin = external {}

    @field("Components")
    NPCComponent<native><epic_internal>:fort_npc_component = external {}

    @field("Components")
    PossessableComponent<native><epic_internal>:possessable_component = external {}

    @field("Components")
    IconComponent<native><epic_internal>:icon_component = external {}

    @field("Components")
    DescriptionComponent<native><epic_internal>:description_component = external {}

    @field("Components")
    PlayAnimationComponent<native><epic_internal>:fort_play_animation_component = external {}

    @field("Components")
    ActionsComponent<native><epic_internal>:npc_actions_component = external {}

    @field("Components")
    AwarenessComponent<native><epic_internal>:npc_awareness_component = external {}

    @field("Components")
    LocomotionComponent<native><epic_internal>:fort_locomotion_component = external {}

    @field("Components")
    HealthComponent<native><epic_internal>:health_component = external {}

@available {MinUploadedAtFNVersion := 4300}
@experimental
# The entity cosmetic prefab for a creator customizable wildlife
wildlife_cosmetic_template<native><epic_internal> := class<concrete>(entity):
    @field("Components")
    TransformComponent<native><epic_internal>:transform_component = external {}

    @field("Components")
    MeshComponent<native><epic_internal>:mesh_component = external {}

@available {MinUploadedAtFNVersion := 4400}
@experimental
# The saddle entity prefab that lets a character ride a creator customizable wildlife
wildlife_saddle_template<native><epic_internal> := class<concrete>(entity):
    @field("Components")
    RideableComponent<native><epic_internal>:fort_rideable_component = external {}

@available {MinUploadedAtFNVersion := 4300}
@experimental
# The entity prefab for a creator customizable wildlife
wildlife_template<native><epic_internal> := class<concrete>(npc_template):
    @field("OwnedEntities")
    @available {MinUploadedAtFNVersion := 4400}
    # Set to make this wildlife rideable.
    Saddle<native><epic_internal>:?wildlife_saddle_template = external {}

    @field("Components")
    TameableComponent<native><epic_internal>:?fort_tameable_component = external {}

    @field("OwnedEntities")
    Cosmetic<native><epic_internal>:entity = external {}