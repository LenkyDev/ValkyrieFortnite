# Verse path: /Fortnite.com/Abilities
using {/Fortnite.com/Animation/PlayAnimation}
using {/Verse.org/Assets}
using {/Verse.org}
using {/Verse.org/SpatialMath}
using {/Verse.org/Simulation}
using {/UnrealEngine.com/Abilities}
using {/Verse.org/SceneGraph}
using {/Verse.org/Temporary/EpicGamesRestricted/Network}
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4200}
@replicatable
@import_as("/Script/VerseFortniteAbilities.FFortItemAbilityComponentData")
fort_item_ability_component_data<native><public> := struct<concrete>:


@available {MinUploadedAtFNVersion := 4200}
@class_and_subclass_group_names("item")
fort_item_ability_component<native><public> := class<final><final_super>(component):
    @editable {}
    @replicated("RepNotify")
    var<private> ItemAbilities<native><public>:[]?ability(ability_context, ability_effect) = external {}

    AddItemAbility<native><public>(InAbility:ability(ability_context, ability_effect))<transacts>:void

    @editable {}
    @replicated("RepNotify")
    var<private> ItemEquippedAbilities<native><public>:[]?ability(ability_context, ability_effect) = external {}

    AddItemEquippedAbility<native><public>(InAbility:ability(ability_context, ability_effect))<transacts>:void

    @replicated("RepNotify")
    var<private> ComponentData<native><public>:fort_item_ability_component_data = external {}

    @replicated("RepNotify")
    var<private> Equipped<native><public>:logic = external {}

@available {MinUploadedAtFNVersion := 4200}
# Result payload for a projectile impact.
projectile_impact_result<native><public> := struct<concrete>:
    # World-space location of the impact.
    Location<native><public>:(/Verse.org/SpatialMath:)vector3 = external {}

    # World-space surface normal at the impact point.
    Normal<native><public>:(/Verse.org/SpatialMath:)vector3 = external {}

    # The entity that was hit, if the impact was against one (false for world geometry).
    HitEntity<native><public>:?entity = external {}

@available {MinUploadedAtFNVersion := 4200}
# The base projectile component defining its behavior.
fort_projectile_component<native><public> := class<final_super>(component):
    # The entity that fired this projectile.
    GetInstigator<native><public>()<transacts><decides>:entity

    # The entity this projectile originated from (e.g. the weapon/launcher or ability effect).
    GetSource<native><public>()<transacts><decides>:entity

    @editable_number(float) {MinValue := option {0.000000}}
    # Speed the projectile travels (cm/s).
    var<private> Speed<native><public>:float = external {}

    SetSpeed<native><public>(Val:float):void

    @editable_number(float) {MinValue := option {0.000000}}
    # Distance before the projectile is cleared from the scene (cm).
    var<private> Range<native><public>:float = external {}

    SetRange<native><public>(Val:float):void

    @editable_number(float) {}
    # Fall rate (cm/s^2). 0 = no gravity.
    var<private> Gravity<native><public>:float = external {}

    SetGravity<native><public>(Val:float):void

    @editable_number(float) {MinValue := option {0.000000}}
    # How long (seconds) the projectile stays in the world after it stops before it despawns.
    var<private> LifetimeAfterStop<native><public>:float = external {}

    SetLifetimeAfterStop<native><public>(Val:float):void

    # Method to tell the component a collision happened
    HandleCollision<native><public>(Result:projectile_impact_result):void

    # Event that is signaled upon impact
    OnImpactEvent<native><final><public>:listenable(projectile_impact_result) = external {}

@available {MinUploadedAtFNVersion := 4200}
# Base entity for a spawnable projectile.
projectile_template<native><public> := class<concrete>(entity):
    @field("Components")
    # Projectile component required to define the behavior of the projectile. Can be changed in derived entities.
    ProjectileComponent<native><public>:?fort_projectile_component = external {}

@available {MinUploadedAtFNVersion := 4200}
@replicatable
@import_as("/Script/GameplayAbilities.FGameplayAbilitySpecHandle")
fort_ability_spec_handle<native><public> := struct<concrete>:


@available {MinUploadedAtFNVersion := 4200}
# Prefab to provide a central location for handling desired ability and gameplay logic.
fort_template_ability_effect<native><public> := class<concrete>(ability_effect):
    @field("Components")
    AbilityComponent<override>:ability_effect_component = external {}

@available {MinUploadedAtFNVersion := 4200}
@replicatable
fort_ability_cosmetic_event<native><epic_internal> := struct<concrete>:
    AssetPath<native><public>:string = external {}

    Location<native><public>:(/Verse.org/SpatialMath:)vector3 = external {}

    IsSound<native><public>:logic = external {}

    InstanceID<native><public>:int = external {}

    IsRemoval<native><public>:logic = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_template_ability_effect_component<native><public> := class(ability_effect_component):
    OnBeginUse<override><native><final>()<transacts>:void

    OnEndUse<override><native><final>(Reason:?cancel_reason)<transacts>:void

    CanCancel<override>(Reason:cancel_reason)<transacts><decides>:void = external {}

    @available {MinUploadedAtFNVersion := 4400}
    OnReceive<override>(SceneEvent:scene_event):logic = external {}

@available {MinUploadedAtFNVersion := 4400}
fort_ability_element_interrupted_event<native><epic_internal> := class(scene_event):
    Effect<native><public>:fort_template_ability_effect_component

    Element<native><public>:(/Verse.org:)Timeline.timeline_element

@available {MinUploadedAtFNVersion := 4200}
fort_template_ability<native><public> := class(ability(ability_context, fort_template_ability_effect)):
    var ActiveEffects<override>:[]fort_template_ability_effect = external {}

    MakeContext<override>()<transacts>:ability_context = external {}

    MakeAbility<override>()<transacts>:fort_template_ability_effect = external {}

    @editable {}
    @replicated("")
    var InputTrigger<native><public>:?input_action(logic) = external {}

    @editable {}
    @replicated("")
    var TargetQuery<native><public>:?ability_target_query = external {}

    @editable {}
    @replicated("")
    var AbilityElements<native><public>:[](/Verse.org:)Timeline.timeline_element = external {}

    @replicated("RepNotify")
    var SpecHandle<native><public>:fort_ability_spec_handle = external {}

    OnRep_SpecHandle<native><public>():void

    @available {MinUploadedAtFNVersion := 4400}
    OnElementInterrupted<epic_internal>(Effect:fort_template_ability_effect_component, Element:(/Verse.org:)Timeline.timeline_element)<transacts>:void = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_ability_attach_socket<native><public> := enum<open>:
    Root
    LeftHand
    RightHand
    Head
    Chest
    LeftFoot
    RightFoot

@available {MinUploadedAtFNVersion := 4200}
fort_cancel_reason_ended<native><public> := class<final><castable>(cancel_reason):


@available {MinUploadedAtFNVersion := 4200}
fort_cancel_reason_canceled<native><public> := class<final><castable>(cancel_reason):


@available {MinUploadedAtFNVersion := 4200}
fort_cancel_reason_invalid<native><public> := class<final><castable>(cancel_reason):


@available {MinUploadedAtFNVersion := 4400}
fort_cancel_reason_interrupted<native><epic_internal> := class<final><castable>(cancel_reason):


@available {MinUploadedAtFNVersion := 4310}
@hide_in_editor
# Runs custom Verse logic at one moment of the ability timeline, on the server. Subclass it and override AbilityPoint, then add the subclass to an ability. Do not add fort_ability_point itself: it does nothing on its own.
fort_ability_point<native><public> := class(fort_ability_timeline_element_point):
    # Called once when the timeline reaches Time. Canceled when the ability ends if it is still running; work started with `spawn` keeps running.
    AbilityPoint<native_callable><public>(AbilityEffect:ability_effect_component)<suspends>:void = external {}

@available {MinUploadedAtFNVersion := 4310}
@hide_in_editor
# Runs custom Verse logic over a window of the ability timeline, on the server. Subclass it and override AbilitySpanStarted and AbilitySpanStopped, then add the subclass to an ability. Do not add fort_ability_span itself: it does nothing on its own.
fort_ability_span<native><public> := class(fort_ability_timeline_element_span):
    # Called when the timeline reaches BeginTime. Canceled when the span stops if it is still running; work started with `spawn` keeps running.
    AbilitySpanStarted<native_callable><public>(AbilityEffect:ability_effect_component)<suspends>:void = external {}

    # Called when the timeline reaches EndTime, or when the ability ends first (including for an EndTime of Inf). Canceled when the ability ends if it is still running; work started with `spawn` keeps running.
    AbilitySpanStopped<native_callable><public>(AbilityEffect:ability_effect_component)<suspends>:void = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_ability_attribute<native><public> := enum<open>:
    MaxHealth
    MaxShields
    Speed
    Gravity

@available {MinUploadedAtFNVersion := 4200}
fort_ability_attribute_modifier<native><public> := enum<open>:
    Add
    Multiply
    Override

@available {MinUploadedAtFNVersion := 4200}
fort_attribute_modifier<native><public> := struct<concrete>:
    @editable {}
    Attribute<native><public>:fort_ability_attribute = external {}

    @editable {}
    Modifier<native><public>:fort_ability_attribute_modifier = external {}

    @editable {}
    Value<native><public>:float = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_ability_attribute_modifier_span<native><public> := class<concrete><final>(fort_ability_timeline_element_span):
    @editable {}
    AttributeModifiers<native><public>:[]fort_attribute_modifier = external {}

    @editable {}
    ApplyToInstigator<native><public>:logic = external {}

    @editable {}
    ApplyToTargets<native><public>:logic = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_ability_attribute_modifier_point<native><public> := class<concrete><final>(fort_ability_timeline_element_point):
    @editable {}
    AttributeModifiers<native><public>:[]fort_attribute_modifier = external {}

    @editable {}
    ApplyToInstigator<native><public>:logic = external {}

    @editable {}
    ApplyToTargets<native><public>:logic = external {}

    @editable_number(float) {MinValue := option {0.000000}}
    Duration<native><public>:float = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_damage_behavior<native><public> := enum<open>:
    EffectiveDamage
    Health
    Shield

@available {MinUploadedAtFNVersion := 4200}
fort_ability_damage_point<native><public> := class<concrete>(fort_ability_timeline_element_point):
    @editable_number(float) {MinValue := option {0.000000}}
    Amount<native><public>:float = external {}

    @editable {}
    Behavior<native><public>:fort_damage_behavior = external {}

@available {MinUploadedAtFNVersion := 4300}
@experimental
fort_ability_damage_span<native><epic_internal> := class<concrete>(fort_ability_timeline_element_span):
    @editable {}
    Amount<native><public>:float = external {}

    @editable {}
    Interval<native><public>:float = external {}

    @editable {}
    Behavior<native><public>:fort_damage_behavior = external {}

@available {MinUploadedAtFNVersion := 4200}
@hide_in_editor
fort_ability_timeline_element_point<native><public> := class<concrete>((/Verse.org:)Timeline.timeline_element_point):
    @replicated("")
    var Time<override>:float = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_ability_particle_system_element_point<native><public> := class(fort_ability_timeline_element_point):
    @editable {}
    ParticleSystem<native><public>:particle_system = external {}

    @editable {}
    var ParticleAttachment<native><public>:fort_ability_attach_socket = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_ability_sound_element_point<native><public> := class(fort_ability_timeline_element_point):
    @editable {}
    Sound<native><public>:sound_wave = external {}

@available {MinUploadedAtFNVersion := 4200}
@hide_in_editor
fort_ability_status_effect_point<native><public> := class(fort_ability_timeline_element_point):
    @editable_number(float) {MinValue := option {0.000000}}
    var StatusEffectDuration<native><public>:float = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_ability_status_effect_icy_feet_point<native><public> := class<final>(fort_ability_status_effect_point):


@available {MinUploadedAtFNVersion := 4200}
fort_ability_status_effect_slap_point<native><public> := class<final>(fort_ability_status_effect_point):


@available {MinUploadedAtFNVersion := 4200}
fort_ability_status_effect_pepper_point<native><public> := class<final>(fort_ability_status_effect_point):


@available {MinUploadedAtFNVersion := 4200}
fort_ability_status_effect_burn_point<native><public> := class<final>(fort_ability_status_effect_point):
    @editable_number(float) {MinValue := option {0.000000}}
    var DamagePerSecond<native><public>:float = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_ability_status_effect_removal_point<native><public> := class<final>(fort_ability_timeline_element_point):
    @editable {}
    StatusEffects<native><public>:[]concrete_subtype(fort_ability_status_effect_point) = external {}

@available {MinUploadedAtFNVersion := 4200}
@hide_in_editor
fort_ability_timeline_element_span<native><public> := class<concrete>((/Verse.org:)Timeline.timeline_element_span):
    @editable_number(float) {MinValue := option {0.000000}}
    @replicated("")
    var BeginTime<override>:float = external {}

    @editable_number(float) {MinValue := option {0.000000}}
    @replicated("")
    var EndTime<override>:float = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_ability_animation_element_span<native><public> := class<concrete>(fort_ability_timeline_element_span):
    @editable {}
    AnimationSequence<native><public>:animation_sequence = external {}

    @editable {}
    AnimationLayer<native><public>:play_animation_layer = external {}

    @editable_number(float) {MinValue := option {0.000000}}
    (/Fortnite.com/Abilities/fort_ability_animation_element_span:)EaseIn<native><public>:float = external {}

    @editable_number(float) {MinValue := option {0.000000}}
    (/Fortnite.com/Abilities/fort_ability_animation_element_span:)EaseOut<native><public>:float = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_ability_particle_system_element_span<native><public> := class<concrete>(fort_ability_timeline_element_span):
    @editable {}
    ParticleSystem<native><public>:particle_system = external {}

    @editable {}
    var ParticleAttachment<native><public>:fort_ability_attach_socket = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_ability_sound_element_span<native><public> := class<concrete>(fort_ability_timeline_element_span):
    @editable {}
    Sound<native><public>:sound_wave = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_heal_behavior<native><public> := enum<open>:
    EffectiveHealth
    Health
    Shield

@available {MinUploadedAtFNVersion := 4200}
fort_ability_heal_point<native><public> := class<concrete>(fort_ability_timeline_element_point):
    @editable_number(float) {MinValue := option {0.000000}}
    Amount<native><public>:float = external {}

    @editable {}
    Behavior<native><public>:fort_heal_behavior = external {}

@available {MinUploadedAtFNVersion := 4300}
@experimental
fort_ability_heal_span<native><epic_internal> := class<concrete>(fort_ability_timeline_element_span):
    @editable {}
    Amount<native><public>:float = external {}

    @editable {}
    Interval<native><public>:float = external {}

    @editable {}
    Behavior<native><public>:fort_heal_behavior = external {}

@available {MinUploadedAtFNVersion := 4200}
# Fires a projectile defined by a projectile_template.
fort_ability_projectile_point<native><public> := class<concrete>(fort_ability_timeline_element_point):
    @editable {}
    # Which projectile to spawn (class handle; defaults to the base template).
    Projectile<native><public>:concrete_subtype(projectile_template) = external {}

    @editable {}
    # Local offset from the spawn socket. Use to nudge the muzzle position/rotation.
    SpawnOffset<native><public>:(/Verse.org/SpatialMath:)transform = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_ability_remove_item_participant_point<native><public> := class<concrete>(fort_ability_timeline_element_point):


@available {MinUploadedAtFNVersion := 4200}
@hide_in_editor
ability_target_query<native><public> := class:


@available {MinUploadedAtFNVersion := 4200}
fort_self_ability_target_query<native><public> := class(ability_target_query):


@available {MinUploadedAtFNVersion := 4200}
@deprecated {Message := "Use `fort_self_ability_target_query` instead."; DiscontinuedAtFNVersion := 4400}
self_ability_target_query<public> := fort_self_ability_target_query

@available {MinUploadedAtFNVersion := 4200}
fort_target_query_affiliation<native><public> := enum<open>:
    Friendly
    Neutral
    Hostile

@available {MinUploadedAtFNVersion := 4200}
fort_reticle_ability_target_query<native><public> := class<concrete>(ability_target_query):
    @editable {}
    @replicated("")
    Targets<native><public>:[]fort_target_query_affiliation = external {}

    @editable_number(float) {MinValue := option {0.000000}}
    @replicated("")
    Range<native><public>:float = external {}

@available {MinUploadedAtFNVersion := 4200}
fort_wedge_ability_target_query<native><public> := class<concrete>(ability_target_query):
    @editable {}
    @replicated("")
    Targets<native><public>:[]fort_target_query_affiliation = external {}

    @editable_number(float) {MinValue := option {0.000000}}
    @replicated("")
    Radius<native><public>:float = external {}

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {6.283185}}
    @units("Radians")
    @replicated("")
    Angle<native><public>:float = external {}

    @available {MinUploadedAtFNVersion := 4300}
    @editable_number(float) {MinValue := option {0.000000}}
    @replicated("")
    Height<native><public>:float = external {}

    @available {MinUploadedAtFNVersion := 4300}
    @editable {}
    @replicated("")
    HeightOffset<native><public>:float = external {}