# Verse path: /UnrealEngine.com
# Module import path: /UnrealEngine.com/VerseCameraTestSuite
VerseCameraTestSuite<public> := module:
    using {/Verse.org/Temporary/EpicGamesRestricted/Network}
    using {/Verse.org/Simulation}
    using {/Verse.org/Native}
    using {/Verse.org/SceneGraph}
    @available {MinUploadedAtFNVersion := 4110}
    @experimental
    @hide_in_editor
    # Camera modifier designed to test base class properties of camera_component.
    base_camera_test_modifier<native><epic_internal> := class(camera_modifier):


    @available {MinUploadedAtFNVersion := 4110}
    @experimental
    @hide_in_editor
    # Component that stores test results.
    camera_system_test_results_component<native><epic_internal> := class<final_super>(component):
        OnAddedToSceneInternal<native><override>():void

    @available {MinUploadedAtFNVersion := 4110}
    @experimental
    @hide_in_editor
    # Camera modifier designed to test orthographic_camera_component.
    orthographic_camera_test_modifier<native><epic_internal> := class(base_camera_test_modifier):


    @available {MinUploadedAtFNVersion := 4110}
    @experimental
    @hide_in_editor
    # Camera modifier designed to test perspective_camera_component.
    perspective_camera_test_modifier<native><epic_internal> := class(base_camera_test_modifier):


    @available {MinUploadedAtFNVersion := 4110}
    @experimental
    @hide_in_editor
    # Camera modifier designed to test physical_camera_component.
    physical_camera_test_modifier<native><epic_internal> := class(base_camera_test_modifier):


    @available {MinUploadedAtFNVersion := 4110}
    @experimental
    @hide_in_editor
    # Camera modifier that sets the physical camera weight to exactly the threshold where exposure switches to manual.
    half_physical_camera_weight_test_modifier<native><epic_internal> := class(internal_camera_modifier):
        Evaluate<override>(InValue:camera_state)<reads>:camera_state = external {}

    @available {MinUploadedAtFNVersion := 4110}
    @experimental
    @hide_in_editor
    # Camera modifier that raises the camera, written as a camera_modifier subclass.
    server_only_offset_test_modifier<native><epic_internal> := class(camera_modifier):
        Evaluate<override>(InValue:camera_state)<reads>:camera_state = external {}

    @available {MinUploadedAtFNVersion := 4110}
    @experimental
    @hide_in_editor
    # Camera modifier that raises the camera by a smaller amount, written in Verse but allowed to evaluate on the client.
    client_offset_test_modifier<native><epic_internal> := class(internal_camera_modifier):
        Evaluate<override>(InValue:camera_state)<reads>:camera_state = external {}

    @available {MinUploadedAtFNVersion := 4110}
    @experimental
    @hide_in_editor
    # Camera modifier that raises the camera, implementing modifier(camera_state) directly instead of deriving from camera_modifier.
    interface_offset_test_modifier<native><epic_internal> := class(modifier(camera_state)):
        Evaluate<override>(InValue:camera_state)<reads>:camera_state = external {}

        AddToCamera<native_callable><epic_internal>(Camera:camera_component):cancelable = external {}

    @available {MinUploadedAtFNVersion := 4110}
    @experimental
    @hide_in_editor
    # Component that associates an entity with a unique ID - For testing purposes
    test_identifier_component<native><epic_internal> := class<final_super>(component):
        @experimental
        @replicated("")
        CameraID<native><public>:int = external {}