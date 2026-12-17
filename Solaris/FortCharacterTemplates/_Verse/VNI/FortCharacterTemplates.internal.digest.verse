# Verse path: /Fortnite.com/Characters
using {/UnrealEngine.com}
using {/Verse.org/Presentation}
using {/Verse.org/Native}
using {/Verse.org/Simulation}
using {/Verse.org/SceneGraph}
@available {MinUploadedAtFNVersion := 4300}
# Component encapsulating an amplified launch impulse when jumping from a ledge while sprinting
fort_boosted_jump_component<native><public> := class<final_super><epic_internal>(component, enableable):
    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Vertical jump velocity during a boosted jump, in cm/s.
    var<private> VerticalVelocity<native><public>:float = external {}

    SetVerticalVelocity<native><public>(NewVerticalVelocity:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Horizontal velocity the character is instantly boosted to when performing a boosted jump, in cm/s.
    var<private> HorizontalVelocity<native><public>:float = external {}

    SetHorizontalVelocity<native><public>(NewHorizontalVelocity:float)<transacts>:void

    BoostedJumpEvent<native><public>:listenable(entity) = external {}

    Enable<native><override>():void

    Disable<native><override>():void

    IsEnabled<native><override>()<transacts><decides>:void

@available {MinUploadedAtFNVersion := 4300}
# Component encapsulating crouch settings to drive Fortnite crouched movement
fort_crouch_component<native><public> := class<final_super><epic_internal>(component, enableable, fort_strafeable):
    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Ground speed while walking crouched, in cm/s.
    var<private> CrouchWalkSpeed<native><public>:float = external {}

    SetCrouchWalkSpeed<native><public>(NewCrouchWalkSpeed:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Ground speed while jogging crouched, in cm/s. The character is always running when moving forward, so this applies when it isn't, such as backward.
    var<private> CrouchJogSpeed<native><public>:float = external {}

    SetCrouchJogSpeed<native><public>(NewCrouchJogSpeed:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Ground speed while running crouched, in cm/s. By default, the character is always considered to be running when moving forward, so this is the forward crouched speed.
    var<private> CrouchRunSpeed<native><public>:float = external {}

    SetCrouchRunSpeed<native><public>(NewCrouchRunSpeed:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {1.000000}}
    # Ground speed multiplier, from 0.0 to 1.0, while moving sideways crouched.
    var SidewaysSpeedModifier<override><native>:float = external {}

    SetSidewaysSpeedModifier<native><override>(NewSidewaysSpeedModifier:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {1.000000}}
    # Ground speed multiplier, from 0.0 to 1.0, while moving backwards crouched.
    var BackwardSpeedModifier<override><native>:float = external {}

    SetBackwardSpeedModifier<native><override>(NewBackwardSpeedModifier:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {180.000000}}
    # Angle in degrees between the movement direction and the facing from which SidewaysSpeedModifier applies while crouched.
    var SidewaysAngle<override><native>:float = external {}

    SetSidewaysAngle<native><override>(NewSidewaysAngle:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {180.000000}}
    # Angle in degrees between the movement direction and the facing from which BackwardSpeedModifier applies while crouched. Raised to SidewaysAngle if lower.
    var BackwardAngle<override><native>:float = external {}

    SetBackwardAngle<native><override>(NewBackwardAngle:float)<transacts>:void

    EnterCrouchEvent<native><public>:listenable(entity) = external {}

    ExitCrouchEvent<native><public>:listenable(entity) = external {}

    Enable<native><override>():void

    Disable<native><override>():void

    IsEnabled<native><override>()<transacts><decides>:void

@available {MinUploadedAtFNVersion := 4300}
# Component encapsulating Down But Not Out settings for a Fortnite character
fort_down_but_not_out_component<native><public> := class<final_super><epic_internal>(component, enableable):
    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Maximum movement speed while in the downed state, in cm/s.
    var<private> MaxSpeed<native><public>:float = external {}

    SetMaxSpeed<native><public>(NewMaxSpeed:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {100.000000}}
    # Percentage of maximum health restored by a successful revive.
    var<private> PercentageHealthAfterRevive<native><public>:float = external {}

    SetPercentageHealthAfterRevive<native><public>(NewPercentageHealthAfterRevive:float)<transacts>:void

    @editable {}
    # Whether the character can be revived by interaction while downed.
    var<private> Revivable<native><public>:logic = external {}

    SetRevivable<native><public>(NewRevivable:logic)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {3600.000000}}
    # Seconds a reviver must hold the revive interaction to complete it.
    var<private> TimeToRevive<native><public>:float = external {}

    SetTimeToRevive<native><public>(NewTimeToRevive:float)<transacts>:void

    EnterDBNOEvent<native><public>:listenable(entity) = external {}

    ExitDBNOEvent<native><public>:listenable(entity) = external {}

    Enable<native><override>():void

    Disable<native><override>():void

    IsEnabled<native><override>()<transacts><decides>:void

@available {MinUploadedAtFNVersion := 4300}
# Component encapsulating a deployable glider providing steerable, speed-limited descent
fort_glide_component<native><public> := class<final_super><epic_internal>(component, enableable):
    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {100.000000}}
    # Horizontal friction applied while gliding, damping lateral drift.
    var<private> LateralFriction<native><public>:float = external {}

    SetLateralFriction<native><public>(NewLateralFriction:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Maximum horizontal speed while gliding, in cm/s.
    var<private> MaxLateralSpeed<native><public>:float = external {}

    SetMaxLateralSpeed<native><public>(NewMaxLateralSpeed:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Maximum downward speed while gliding, in cm/s.
    var<private> TerminalVelocity<native><public>:float = external {}

    SetTerminalVelocity<native><public>(NewTerminalVelocity:float)<transacts>:void

    @editable {}
    # If true, the glider can be redeployed mid-air when the character is at a sufficient height.
    var<private> GliderRedeploy<native><public>:logic = external {}

    SetGliderRedeploy<native><public>(NewGliderRedeploy:logic)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {100000.000000}}
    # Minimum height above the ground at which the glider can be deployed, in cm.
    var<private> MinimumDeployHeight<native><public>:float = external {}

    SetMinimumDeployHeight<native><public>(NewMinimumDeployHeight:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {100000.000000}}
    # Height above the ground at which the glider deploys automatically, in cm.
    var<private> AutoDeployHeight<native><public>:float = external {}

    SetAutoDeployHeight<native><public>(NewAutoDeployHeight:float)<transacts>:void

    EnterGlideEvent<native><public>:listenable(entity) = external {}

    ExitGlideEvent<native><public>:listenable(entity) = external {}

    Enable<native><override>():void

    Disable<native><override>():void

    IsEnabled<native><override>()<transacts><decides>:void

@available {MinUploadedAtFNVersion := 4300}
# Component encapsulating traversal over low obstacles at full forward speed
fort_hurdle_component<native><public> := class<final_super><epic_internal>(component, enableable):
    @editable {}
    # Whether the character automatically hurdles.
    var<private> AutoHurdle<native><public>:logic = external {}

    SetAutoHurdle<native><public>(NewAutoHurdle:logic)<transacts>:void

    @editable {}
    # Whether the character can hurdle over low obstacles when they can be jumped over.
    var<private> HurdleOverJumpableObjects<native><public>:logic = external {}

    SetHurdleOverJumpableObjects<native><public>(NewHurdleOverJumpableObjects:logic)<transacts>:void

    HurdleEvent<native><public>:listenable(entity) = external {}

    Enable<native><override>():void

    Disable<native><override>():void

    IsEnabled<native><override>()<transacts><decides>:void

@available {MinUploadedAtFNVersion := 4300}
# Component encapsulating jumping settings to drive Fortnite movement settings
fort_jump_component<native><public> := class<final_super><epic_internal>(component, enableable):
    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Initial vertical velocity applied when the pawn jumps, in cm/s.
    var<private> JumpVelocity<native><public>:float = external {}

    SetJumpVelocity<native><public>(NewJumpVelocity:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {3600.000000}}
    # The max time between jumps, sequencing through values in the JumpChainVelocityScalars.
    var<private> JumpChainInterval<native><public>:float = external {}

    SetJumpChainInterval<native><public>(NewJumpChainInterval:float)<transacts>:void

    @editable
    # Penalty applied to the `JumpVelocity` when jumping in quick succession. Index 0 is the first jump.
    var<private> JumpChainVelocityScalars<native><public>:[]float = external {}

    SetJumpChainVelocityScalars<native><public>(NewJumpChainVelocityScalars:[]float)<transacts>:void

    JumpEvent<native><public>:listenable(entity) = external {}

    Enable<native><override>():void

    Disable<native><override>():void

    IsEnabled<native><override>()<transacts><decides>:void

@available {MinUploadedAtFNVersion := 4300}
# Component encapsulating base movement capability: ground speeds and airborne directional control
fort_locomotion_component<native><public> := class<final_super><epic_internal>(component, fort_strafeable, enableable):
    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Minimum movement speed (cm/s) the character can move. Clamps at 0.0.
    var<private> WalkSpeed<native><public>:float = external {}

    SetWalkSpeed<native><public>(NewWalkSpeed:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Ground speed while jogging, in cm/s. The character is always running when moving forward, so this applies when it isn't, such as backward.
    var<private> JogSpeed<native><public>:float = external {}

    SetJogSpeed<native><public>(NewJogSpeed:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Ground speed while running, in cm/s. By default, the character is always considered to be running when moving forward, so this is the forward speed.
    var<private> RunSpeed<native><public>:float = external {}

    SetRunSpeed<native><public>(NewRunSpeed:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {100000.000000}}
    # Sets the maximum acceleration, which is the rate of change of velocity.
    var<private> Acceleration<native><public>:float = external {}

    SetAcceleration<native><public>(NewAcceleration:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {1.000000}}
    # Degree of horizontal control, from 0.0 to 1.0, the character has while airborne.
    var<private> AirControl<native><public>:float = external {}

    SetAirControl<native><public>(NewAirControl:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {1.000000}}
    # Ground speed multiplier, from 0.0 to 1.0, while moving sideways.
    var SidewaysSpeedModifier<override><native>:float = external {}

    SetSidewaysSpeedModifier<native><override>(NewSidewaysSpeedModifier:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {1.000000}}
    # Ground speed multiplier, from 0.0 to 1.0, while moving backwards.
    var BackwardSpeedModifier<override><native>:float = external {}

    SetBackwardSpeedModifier<native><override>(NewBackwardSpeedModifier:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {180.000000}}
    # Angle in degrees between the movement direction and the facing from which SidewaysSpeedModifier applies.
    var SidewaysAngle<override><native>:float = external {}

    SetSidewaysAngle<native><override>(NewSidewaysAngle:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {180.000000}}
    # Angle in degrees between the movement direction and the facing from which BackwardSpeedModifier applies. Raised to SidewaysAngle if lower.
    var BackwardAngle<override><native>:float = external {}

    SetBackwardAngle<native><override>(NewBackwardAngle:float)<transacts>:void

    EnterInAirEvent<native><public>:listenable(entity) = external {}

    ExitInAirEvent<native><public>:listenable(entity) = external {}

    Enable<native><override>():void

    Disable<native><override>():void

    IsEnabled<native><override>()<transacts><decides>:void

@available {MinUploadedAtFNVersion := 4300}
# Component encapsulating traversal onto ledges above hurdle height
fort_mantle_component<native><public> := class<final_super><epic_internal>(component, enableable):
    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Minimum ledge height the character can mantle onto, in cm.
    var<private> MinLedgeHeight<native><public>:float = external {}

    SetMinLedgeHeight<native><public>(NewMinLedgeHeight:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Minimum ledge height the character can mantle onto while in water, in cm.
    var<private> MinLedgeHeightInWater<native><public>:float = external {}

    SetMinLedgeHeightInWater<native><public>(NewMinLedgeHeightInWater:float)<transacts>:void

    MantleEvent<native><public>:listenable(entity) = external {}

    Enable<native><override>():void

    Disable<native><override>():void

    IsEnabled<native><override>()<transacts><decides>:void

@available {MinUploadedAtFNVersion := 4300}
# Component encapsulating free-fall descent with lateral steering and a capped fall speed
fort_skydive_component<native><public> := class<final_super><epic_internal>(component, enableable):
    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {100000.000000}}
    # Maximum acceleration achievable while skydiving, in cm/s^2.
    var<private> MaxAcceleration<native><public>:float = external {}

    SetMaxAcceleration<native><public>(NewMaxAcceleration:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {100.000000}}
    # Horizontal friction applied while diving, damping lateral drift.
    var<private> DivingLateralFriction<native><public>:float = external {}

    SetDivingLateralFriction<native><public>(NewDivingLateralFriction:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Maximum horizontal speed while diving, in cm/s.
    var<private> DivingMaxLateralSpeed<native><public>:float = external {}

    SetDivingMaxLateralSpeed<native><public>(NewDivingMaxLateralSpeed:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Maximum downward speed while diving straight down, in cm/s. Blended with FreeFallTerminalVelocity by dive angle.
    var<private> DivingTerminalVelocity<native><public>:float = external {}

    SetDivingTerminalVelocity<native><public>(NewDivingTerminalVelocity:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {100.000000}}
    # Horizontal friction applied while free falling without diving, damping lateral drift.
    var<private> FreeFallLateralFriction<native><public>:float = external {}

    SetFreeFallLateralFriction<native><public>(NewFreeFallLateralFriction:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Maximum horizontal speed while free falling without diving, in cm/s.
    var<private> FreeFallMaxLateralSpeed<native><public>:float = external {}

    SetFreeFallMaxLateralSpeed<native><public>(NewFreeFallMaxLateralSpeed:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Maximum downward speed while free falling without diving, in cm/s.
    var<private> FreeFallTerminalVelocity<native><public>:float = external {}

    SetFreeFallTerminalVelocity<native><public>(NewFreeFallTerminalVelocity:float)<transacts>:void

    EnterSkydiveEvent<native><public>:listenable(entity) = external {}

    ExitSkydiveEvent<native><public>:listenable(entity) = external {}

    Enable<native><override>():void

    Disable<native><override>():void

    IsEnabled<native><override>()<transacts><decides>:void

@available {MinUploadedAtFNVersion := 4300}
# Component encapsulating a momentum-preserving slide with optional slide-kick functionality
fort_slide_component<native><public> := class<final_super><epic_internal>(component, enableable):
    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Maximum speed the character can reach while sliding, in cm/s. At or below the minimum slide speed (400 by default), the character cannot slide.
    var<private> MaxSlideSpeed<native><public>:float = external {}

    SetMaxSlideSpeed<native><public>(NewMaxSlideSpeed:float)<transacts>:void

    @editable {}
    # If true, the character's slide impacts enemies, performing Slide Kick damage.
    var<private> SlideKick<native><public>:logic = external {}

    SetSlideKick<native><public>(NewSlideKick:logic)<transacts>:void

    EnterSlideEvent<native><public>:listenable(entity) = external {}

    ExitSlideEvent<native><public>:listenable(entity) = external {}

    Enable<native><override>():void

    Disable<native><override>():void

    IsEnabled<native><override>()<transacts><decides>:void

@available {MinUploadedAtFNVersion := 4300}
# Component encapsulating sprint settings to drive Fortnite sprinting movement
fort_sprint_component<native><public> := class<final_super><epic_internal>(component, enableable):
    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Ground speed while sprinting, in cm/s.
    var<private> SprintSpeed<native><public>:float = external {}

    SetSprintSpeed<native><public>(NewSprintSpeed:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {100000.000000}}
    # Sets the maximum acceleration, which is the rate of change of velocity.
    var<private> SprintAcceleration<native><public>:float = external {}

    SetSprintAcceleration<native><public>(NewAcceleration:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Energy consumption per second, when actively Sprinting.
    var<private> SprintEnergyCost<native><public>:float = external {}

    SetSprintEnergyCost<native><public>(NewSprintEnergyCost:float)<transacts>:void

    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Energy consumed each time the character jumps while sprinting.
    var<private> SprintJumpEnergyCost<native><public>:float = external {}

    SetSprintJumpEnergyCost<native><public>(NewSprintJumpEnergyCost:float)<transacts>:void

    @editable {}
    # Determines if a character can shoulder bash through closed doors while sprinting.
    var<private> ShoulderBash<native><public>:logic = external {}

    SetShoulderBash<native><public>(NewShoulderBash:logic)<transacts>:void

    EnterSprintEvent<native><public>:listenable(entity) = external {}

    ExitSprintEvent<native><public>:listenable(entity) = external {}

    Enable<native><override>():void

    Disable<native><override>():void

    IsEnabled<native><override>()<transacts><decides>:void

@available {MinUploadedAtFNVersion := 4400}
@experimental
# Module import path: /Fortnite.com/Characters/Debug
Debug<epic_internal> := module:
    using {/Verse.org/Simulation}
    IsTacticalSprintEnabled<native><epic_internal>(Agent:agent)<decides><reads>:void

@available {MinUploadedAtFNVersion := 4400}
# Without this component, characters rotate toward their movement direction. When enabled, a possessed character faces its owner's camera direction, or a valid TargetLock when one is set.
fort_strafe_component<native><public> := class<final_super><epic_internal>(component, enableable):
    @editable
    # When set to an entity with a transform_component, faces that entity while strafing. Otherwise, uses the owner's camera direction if possessed.
    var<private> TargetLock<native><public>:?entity = external {}

    SetTargetLock<native><public>(NewTargetLock:?entity)<transacts>:void

    Enable<native><override>():void

    Disable<native><override>():void

    IsEnabled<native><override>()<transacts><decides>:void

@available {MinUploadedAtFNVersion := 4300}
# Implemented by movement components whose ground speed depends on the angle between the movement direction and the character's facing. Applies while jogging or running; walking keeps full speed.
fort_strafeable<native><public> := interface<epic_internal>:
    var<private> SidewaysSpeedModifier<public>:float

    SetSidewaysSpeedModifier<public>(NewSidewaysSpeedModifier:float)<transacts>:void

    var<private> BackwardSpeedModifier<public>:float

    SetBackwardSpeedModifier<public>(NewBackwardSpeedModifier:float)<transacts>:void

    var<private> SidewaysAngle<epic_internal>:float

    SetSidewaysAngle<epic_internal>(NewSidewaysAngle:float)<transacts>:void

    var<private> BackwardAngle<epic_internal>:float

    SetBackwardAngle<epic_internal>(NewBackwardAngle:float)<transacts>:void

@available {MinUploadedAtFNVersion := 4300}
# Component encapsulating surface water traversal with a dedicated movement speed
fort_swim_component<native><public> := class<final_super><epic_internal>(component, enableable):
    @editable_number(float) {MinValue := option {0.000000}; MaxValue := option {10000.000000}}
    # Maximum speed while swimming, in cm/s.
    var<private> SwimSpeed<native><public>:float = external {}

    SetSwimSpeed<native><public>(NewSwimSpeed:float)<transacts>:void

    EnterSwimEvent<native><public>:listenable(entity) = external {}

    ExitSwimEvent<native><public>:listenable(entity) = external {}

    Enable<native><override>():void

    Disable<native><override>():void

    IsEnabled<native><override>()<transacts><decides>:void

@available {MinUploadedAtFNVersion := 4400}
# Internal test support. Sets the island's character template for players and NPCs spawned after the call; existing pawns keep theirs.
# Returns false if `Agent` has no controller, the island has no settings actor, or the island has physics enabled.
SetIslandCharacterTemplate<native><epic_internal>(Agent:agent, Template:concrete_subtype(fort_player_character)):logic

@available {MinUploadedAtFNVersion := 4400}
# Internal test support. Clears the island's character template for players and NPCs spawned after the call; existing pawns keep theirs.
# Returns false if `Agent` has no controller, the island has no settings actor, or the island has physics enabled.
ClearIslandCharacterTemplate<native><epic_internal>(Agent:agent):logic

@available {MinUploadedAtFNVersion := 4300}
@preload
@hide_in_editor
# Internal base for the player character prefab
fort_player_character_base<native><epic_internal> := class<concrete><epic_internal>(entity, transform_bridge_offset_interface):
    GetTransformOrigin<override>()<reads>:?transform_bridge_origin = external {}

@available {MinUploadedAtFNVersion := 4300}
@preload
# The entity prefab to customize a player character
fort_player_character<native><public> := class<concrete>(fort_player_character_base):
    @field("Components")
    # Provides the icon representing this character in developer-facing UI.
    IconComponent<native><public>:icon_component = external {}

    @field("Components")
    # Provides the name and descriptions representing this character in developer-facing UI.
    DescriptionComponent<native><public>:description_component = external {}

    @field("Components")
    # Enables possession and control of this character.
    PossessableComponent<native><public>:possessable_component = external {}

    @field("Components")
    # Core locomotion for the character, which includes ground movement and falling.
    LocomotionComponent<native><public>:fort_locomotion_component = external {}

    @field("Components")
    # Grants the character the ability to traverse water at the surface.
    SwimComponent<native><public>:fort_swim_component = external {}

    @field("Components")
    # Grants a vertical launch.
    JumpComponent<native><public>:fort_jump_component = external {}

    @field("Components")
    # Grants Sprint: a raised movement speed sustained by energy.
    SprintComponent<native><public>:fort_sprint_component = external {}

    @available {MinUploadedAtFNVersion := 4400}
    @field("Components")
    # Faces the owner's camera direction, or a target when locked. Remove to face the movement direction.
    StrafeComponent<native><public>:fort_strafe_component = external {}

    @field("Components")
    # Grants a crouched stance with a reduced movement speed and collision profile.
    CrouchComponent<native><public>:fort_crouch_component = external {}

    @field("Components")
    # Grants a momentum-preserving slide out of a run.
    SlideComponent<native><public>:fort_slide_component = external {}

    @field("Components")
    # Grants an amplified vertical and horizontal launch when jumping from a ledge while sprinting.
    BoostedJumpComponent<native><public>:fort_boosted_jump_component = external {}

    @field("Components")
    # Grants traversal over low obstacles without loss of forward speed.
    HurdleComponent<native><public>:fort_hurdle_component = external {}

    @field("Components")
    # Grants traversal onto ledges above hurdle height.
    MantleComponent<native><public>:fort_mantle_component = external {}

    @field("Components")
    # Grants a deployable glider providing steerable, speed-limited descent.
    GlideComponent<native><public>:fort_glide_component = external {}

    @field("Components")
    # Grants controlled free-fall.
    SkydiveComponent<native><public>:fort_skydive_component = external {}

    @available {MinUploadedAtFNVersion := 4400}
    @field("Components")
    # Grants a downed state in place of elimination, providing reduced-speed crawling and a revive window for teammates.
    DownButNotOutComponent<native><public>:fort_down_but_not_out_component = external {}

    @available {MinUploadedAtFNVersion := 4400}
    @field("Components")
    # Holds the cosmetics applied to the character, one per cosmetic category. Without a cosmetic, the character keeps the player's own look.
    CosmeticLoadoutComponent<native><public>:(/UnrealEngine.com:)Characters.Cosmetics.cosmetic_loadout_component = external {}