# Verse path: /Fortnite.com/UI
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4400}
# Module import path: /Fortnite.com/UI/Map
Map<public> := module:
    using {/Verse.org/Assets}
    using {/Verse.org/SpatialMath}
    using {/Verse.org/SceneGraph}
    using {/Verse.org/Simulation}
    using {/Verse.org/Native}
    using {/Verse.org/AgentGroup}
    @available {MinUploadedAtFNVersion := 4400}
    # Per member settings for a `map_layer`.
    has_map_member_info<native><public> := interface(member_info_interface):
        @available {MinUploadedAtFNVersion := 4400}
        # Appearance for this member instead of the layer appearance. Unset uses the layer appearance. An appearance with a `NaN`, `Inf` or `-Inf` value, or with a zoom factor that is not greater than `0.0`, is ignored, the member gets the layer appearance.
        Appearance<public>:?map_appearance = external {}

        GetAppearanceEpicInternal<epic_internal>()<reads>:?map_appearance = external {}

    @available {MinUploadedAtFNVersion := 4400}
    # A map shown to the members of a group in place of the island map: what it shows - `View`, how it looks - `Appearance` and its rank - `Priority`. Layers do not stack. Each agent sees one layer, the enabled one with the highest `Priority` whose group holds them.
    map_layer<native><public>(member_info:subtype(has_map_member_info)) := class<final><unique>(enableable):
        (/Fortnite.com/UI/Map/map_layer:)UI_Map_map_layer_Variance<private>():tuple(member_info) = external {}

        # Allows this layer to apply.
        Enable<override><native>():void

        # Stops this layer applying without unregistering it.
        Disable<override><native>():void

        # Succeeds if this layer is enabled. Fails if it is disabled.
        IsEnabled<override><native>()<transacts><decides>:void

        @available {MinUploadedAtFNVersion := 4400}
        # Who sees this map.
        Group<public>:agent_group_interface(member_info)

        @available {MinUploadedAtFNVersion := 4400}
        # The image and the area it covers. Every layer supplies one. Setting a view with a `NaN`, `Inf` or `-Inf` center component, or with a width that is `NaN`, `Inf`, `-Inf`, zero or negative, is ignored.
        var View<public>:map_source = external {}

        @available {MinUploadedAtFNVersion := 4400}
        # Appearance for the whole group. Setting an appearance with a `NaN`, `Inf` or `-Inf` opacity, walking opacity or zoom factor, or with a zoom factor that is zero or negative, is ignored.
        var Appearance<public>:map_appearance = external {}

        @available {MinUploadedAtFNVersion := 4400}
        # Highest priority wins. Between equal priorities the source that most recently became active for the agent wins: registered, enabled or holding the agent later. Map Controller devices take part in the same ordering. Setting it to `NaN`, `Inf` or `-Inf` is ignored.
        var Priority<public>:float = external {}

        @available {MinUploadedAtFNVersion := 4400}
        # Succeeds when this layer supplies the map the agent sees. Fails if another source or the island map does.
        IsActiveFor<native><public>(Agent:agent)<decides><reads>:void

        GetMemberAgents<native_callable><epic_internal>()<reads>:[]agent = external {}

        GetAppearanceOverrideForMember<native_callable><epic_internal>(Agent:agent)<reads>:?map_appearance = external {}

        OnAddMemberEvent<native><epic_internal>(Agent:agent, MemberInfo:has_map_member_info)<transacts>:void

        OnRemoveMemberEvent<native><epic_internal>(Agent:agent, MemberInfo:has_map_member_info)<transacts>:void

        OnMemberInfoChangeEvent<native><epic_internal>(Agent:agent, MemberInfo:has_map_member_info)<transacts>:void

        var MapLayerSubscriptions<epic_internal>:[]cancelable = external {}

        SetupSubscriptions<epic_internal>():void = external {}

        CancelSubscriptions<native_callable><epic_internal>():void = external {}

    @available {MinUploadedAtFNVersion := 4400}
    # Adds a `map_layer` to the simulation entity. Registered layers are dropped when the round ends, add them again for the next round. Returns an error if the layer is already registered or the entity is not in a world.
    (Entity:entity).AddMapLayer<native><public>(Layer:map_layer(has_map_member_info)):result(void, add_map_layer_error)

    @available {MinUploadedAtFNVersion := 4400}
    # Removes a `map_layer` from the simulation entity. Returns an error if the layer is not registered.
    (Entity:entity).RemoveMapLayer<native><public>(Layer:map_layer(has_map_member_info)):result(void, remove_map_layer_error)

    @available {MinUploadedAtFNVersion := 4400}
    # Returns the registered map layers on the simulation entity. They are the live layers, only the concrete `member_info` is erased.
    (Entity:entity).GetMapLayers<native><public>()<reads>:[]map_layer(has_map_member_info)

    @available {MinUploadedAtFNVersion := 4400}
    # Error returned when a layer cannot be added.
    add_map_layer_error<public> := class<computes>:


    @available {MinUploadedAtFNVersion := 4400}
    # Error returned when a layer cannot be removed.
    remove_map_layer_error<public> := class<computes>:


    @available {MinUploadedAtFNVersion := 4400}
    MakeAddLayerResult<native_callable><epic_internal>(InSuccess:logic):result(void, add_map_layer_error) = external {}

    @available {MinUploadedAtFNVersion := 4400}
    MakeRemoveLayerResult<native_callable><epic_internal>(InSuccess:logic):result(void, remove_map_layer_error) = external {}

    @available {MinUploadedAtFNVersion := 4400}
    map_layer_manager_component<native><epic_internal> := class<final_super>(component):
        var MapLayersOnSimulation<native><epic_internal>:[]map_layer(has_map_member_info) = external {}

        AddMapLayer<native_callable><epic_internal>(MapLayer:map_layer(has_map_member_info))<decides>:void = external {}

        RemoveMapLayer<native_callable><epic_internal>(MapLayer:map_layer(has_map_member_info))<decides>:void = external {}

    @available {MinUploadedAtFNVersion := 4400}
    # Base for the places a map image can come from, and the area it covers.
    map_source<native><public> := class<abstract><epic_internal>:
        @available {MinUploadedAtFNVersion := 4400}
        # Center of the area in world space. A view with a `NaN`, `Inf` or `-Inf` component in its center is ignored when set on a layer.
        Center<native><public>:(/Verse.org/SpatialMath:)vector3

        @available {MinUploadedAtFNVersion := 4400}
        # Length and width (in centimeters) of the square area the map covers. Must be greater than `0.0`. A view with a `NaN`, `Inf`, `-Inf`, zero or negative width is ignored when set on a layer.
        Width<native><public>:float = external {}

    @available {MinUploadedAtFNVersion := 4400}
    # Map image rendered live from the world.
    map_capture_source<native><public> := class<final>(map_source):


    @available {MinUploadedAtFNVersion := 4400}
    # Map image taken from a texture.
    map_texture_source<native><public> := class<final>(map_source):
        @available {MinUploadedAtFNVersion := 4400}
        # Texture to show as the map.
        Image<native><public>:texture

    @available {MinUploadedAtFNVersion := 4400}
    # Map image taken from a material.
    map_material_source<native><public> := class<final>(map_source):
        @available {MinUploadedAtFNVersion := 4400}
        # Material to show as the map.
        Material<native><public>:material

    @available {MinUploadedAtFNVersion := 4400}
    @import_as("/*.Emap_shape")
    # Shape of the minimap panel.
    map_shape<native><public> := enum<open>:
        # Leaves the shape to the player setting.
        Default
        # Square panel.
        Square
        # Circular panel.
        Circular

    @available {MinUploadedAtFNVersion := 4400}
    @import_as("/*.Emap_rotation_mode")
    # Whether the minimap rotates with the player.
    map_rotation_mode<native><public> := enum<open>:
        # Leaves the rotation to the player setting.
        Default
        # The minimap rotates to match the player's facing direction.
        On
        # The minimap keeps a fixed orientation.
        Off

    @available {MinUploadedAtFNVersion := 4400}
    # Base for the ways of expressing zoom.
    map_zoom<native><public> := class<abstract><computes><epic_internal>:


    @available {MinUploadedAtFNVersion := 4400}
    # Zoom by an explicit multiplier. A larger number means a higher level of zoom.
    map_zoom_fixed<native><public> := class<concrete><computes><final>(map_zoom):
        @available {MinUploadedAtFNVersion := 4400}
        # Zoom multiplier. Must be greater than `0.0`. An appearance with a `NaN`, `Inf`, `-Inf`, zero or negative factor is ignored when set on a layer.
        Factor<native><public>:float = external {}

    @available {MinUploadedAtFNVersion := 4400}
    # Zoom so the entire map fits the minimap panel.
    map_zoom_full_frame<native><public> := class<concrete><computes><final>(map_zoom):


    @available {MinUploadedAtFNVersion := 4400}
    # Complete appearance of the map. The winning layer supplies all of it.
    map_appearance<native><public> := struct<concrete><computes>:
        @available {MinUploadedAtFNVersion := 4400}
        # How zoomed in the minimap is.
        Zoom<native><public>:map_zoom = external {}

        @available {MinUploadedAtFNVersion := 4400}
        # Shape of the minimap panel.
        Shape<native><public>:map_shape = external {}

        @available {MinUploadedAtFNVersion := 4400}
        # Whether the minimap rotates with the player.
        RotationMode<native><public>:map_rotation_mode = external {}

        @available {MinUploadedAtFNVersion := 4400}
        # Opacity of the map. The valid range is between `0.0` and `1.0`, other values are clamped. An appearance with a `NaN`, `Inf` or `-Inf` opacity is ignored when set on a layer.
        Opacity<native><public>:float = external {}

        @available {MinUploadedAtFNVersion := 4400}
        # Whether the game info panel on the full screen map is shown.
        ShowInfoPanel<native><public>:logic = external {}

        @available {MinUploadedAtFNVersion := 4400}
        # Opacity of the map while the character is moving. The valid range is between `0.0` and `1.0`, other values are clamped. An appearance with a `NaN`, `Inf` or `-Inf` walking opacity is ignored when set on a layer. Unset keeps the default opacity.
        WalkingOpacity<native><public>:?float = external {}

        @available {MinUploadedAtFNVersion := 4400}
        # Material masking the map image. Unset applies no mask. The live capture ignores it.
        MaskedMaterial<native><public>:?material = external {}