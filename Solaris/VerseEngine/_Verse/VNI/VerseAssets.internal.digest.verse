# Verse path: /Verse.org
# Module import path: /Verse.org/Assets
Assets<public> := module:
    using {/Verse.org/Colors}
    using {/Verse.org/Simulation}
    using {/Verse.org/Native}
    @attribscope_class
    @customattribhandler
    asset_proxy_attribute<epic_internal> := class<computes><internal>(attribute):


    asset_proxy<constructor><epic_internal>(AssetProxy:string)<computes>:asset_proxy_attribute = external {}

    @attribscope_class
    @attribscope_struct
    @attribscope_data
    asset_locus<epic_internal> := class<computes>(attribute):
        Whence<epic_internal>:string

    # Create an asset reference to the given internal asset path
    MakeAsset<native><epic_internal>(asset_type:subtype(asset), AssetPath:string)<converges>:asset_type

    # Create a texture asset reference with dimensions sourced at manifest-generation time
    MakeTextureAsset<native><epic_internal>(AssetPath:string, Width:float, Height:float)<converges>:texture

    @predicts_compatible
    asset<native><epic_internal> := class<computes><epic_internal>:
        GetAssetType<native><epic_internal>()<transacts><decides>:subtype(asset)

        InitializeNetworkReplication<native><epic_internal>()<transacts>:void

        SetPath<native><epic_internal>(InPath:string)<transacts>:void

    @predicts_compatible
    client_asset<native><epic_internal> := class<abstract><computes><epic_internal>(asset):


    animation_asset<native><epic_internal> := interface<computes><epic_internal>:


    @predicts_compatible
    animation_sequence<native><public> := class<computes><final><epic_internal>(asset, animation_asset):


    material_like<native><epic_internal> := interface<computes><epic_internal>:


    @predicts_compatible
    material<native><public> := class<epic_internal>(asset, property_changed_interface, material_like):
        @transient
        MaterialPath<native><epic_internal>:string = external {}

        OnPropertyChangedFromVerse<native><override>(PropertyName:string)<transacts>:void

        SetFloatProperty<native><epic_internal>(PropertyName:string, NewFloat:float)<transacts>:void

        SetColorProperty<native><epic_internal>(PropertyName:string, NewColor:color)<transacts>:void

        SetColorPropertyPreservingAlpha<native><epic_internal>(PropertyName:string, NewColor:color)<transacts>:void

        SetTextureProperty<native><epic_internal>(PropertyName:string, NewTexture:texture)<transacts>:void

    @available {MinUploadedAtFNVersion := 4100}
    @predicts_compatible
    control_rig<native><epic_internal> := class<final><epic_internal>(asset, animation_asset):


    @available {MinUploadedAtFNVersion := 4100}
    @predicts_compatible
    control_rig_blueprint<native><epic_internal> := class<final><epic_internal>(asset, animation_asset):


    @available {MinUploadedAtFNVersion := 4220}
    @predicts_compatible
    uaf_system<native><epic_internal> := class<final><epic_internal>(asset, animation_asset):


    @available {MinUploadedAtFNVersion := 4240}
    @predicts_compatible
    uaf_shared_variables<native><epic_internal> := class<epic_internal>(asset, animation_asset):


    @predicts_compatible
    particle_system<native><public> := class<computes><final><epic_internal>(client_asset):


    @predicts_compatible
    particle_data_channel<native><epic_internal> := class<computes><epic_internal>(client_asset):


    @predicts_compatible
    skeletal_mesh<native><epic_internal> := class<computes><final><epic_internal>(mesh):


    @predicts_compatible
    landscape_mesh<native><epic_internal> := class<computes><final><epic_internal>(mesh):


    @predicts_compatible
    mesh<native><public> := class<computes><epic_internal>(asset):


    @predicts_compatible
    sound<native><epic_internal> := class<computes><final><epic_internal>(client_asset):


    @predicts_compatible
    sound_wave<native><public> := class<computes><final><epic_internal>(client_asset):


    @predicts_compatible
    metasound<native><epic_internal> := class<computes><final><epic_internal>(client_asset):


    @predicts_compatible
    font<native><epic_internal> := class<computes><final><epic_internal>(client_asset):


    @predicts_compatible
    level<native><epic_internal> := class<computes><final><epic_internal>(asset):


    image_dimensions<native><epic_internal> := interface<computes>:
        Height<epic_internal>:float

        Width<epic_internal>:float

    @predicts_compatible
    texture_base<native><epic_internal> := class<computes><epic_internal>(asset):


    @predicts_compatible
    texture<native><public> := class<computes><final><epic_internal>(texture_base, material_like, image_dimensions):
        @validator_ignore_access_specifiers
        Height<native><override>:float = external {}

        @validator_ignore_access_specifiers
        Width<native><override>:float = external {}

    input_action<native><public>(t:type) := class<allocates><unique><computes><epic_internal>(asset):
        (/Verse.org/Assets/input_action:)Assets_input_action_Variance<private>():tuple(t) = external {}

        @validator_ignore_access_specifiers
        Path<native><epic_internal>:string = external {}

        RequiredByCompiler<epic_internal>:?t = external {}

    @predicts_compatible
    input_mapping<native><public> := class<computes><epic_internal>(asset):


    @predicts_compatible
    camera_rig_asset<native><epic_internal> := class<computes><epic_internal>(asset):


    @predicts_compatible
    network_physics_settings_data<native><epic_internal> := class<computes><epic_internal>(asset):


    # Interface that provides an icon.
    has_icon<native><public> := interface:
        @editable
        # A texture used as the 2D visual representation of this entity (e.g. an icon or portrait).
        var Icon<public>:texture

    WriteToDataChannelFromVerseInternal<native><epic_internal>((Asset:particle_data_channel, Payload:t) where t:type)<transacts>:void

    @predicts_compatible
    # The UClass generated by the PropertyInterface asset. It represents the property_interface verse class but with UE5 properties.
    property_interface_UE5_definition<native><epic_internal> := class<computes><final>(asset):


    # property_interface that will be generated in the digest from the Editable
    parameterized_property_interface<native><epic_internal> := class<unique>(property_changed_interface):
        UE5Class<native><epic_internal>:property_interface_UE5_definition

        OnPropertyChangedFromVerse<native><override>(PropertyName:string)<transacts>:void

        @experimental
        # Implementation detail of the generated SetPredicts<PropertyName> functions; prefer those, which add compile-time name and type checking.
        SetPredicts<native><epic_internal>(PropertyName:string, NewValue:any)<transacts><predicts>:void

    replicated_property_bundle<native><epic_internal> := class(property_changed_interface):
        OnPropertyChangedFromVerse<native><override>(PropertyName:string)<transacts>:void

    @predicts_compatible
    material_with_property_bundle<native><epic_internal> := class(material):
        LinkSharedPropertyBundles<native><epic_internal>()<transacts>:void