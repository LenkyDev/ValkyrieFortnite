# Verse path: /UnrealEngine.com/Temporary
# Module import path: /UnrealEngine.com/Temporary/DeprecatedSceneGraphUI
DeprecatedSceneGraphUI<epic_internal> := module:
    using {/Verse.org/Simulation}
    using {/Verse.org/Native}
    using {/Verse.org/SceneGraph/UICore}
    using {/Verse.org/SceneGraph}
    using {/Verse.org/Temporary/EpicGamesRestricted/Network}
    using {/UnrealEngine.com/Temporary/UI}
    @cpp_name("deprecated_umg_widget_entity")
    @hide_in_editor
    (/UnrealEngine.com/Temporary/DeprecatedSceneGraphUI:)umg_widget<native><epic_internal> := class((/UnrealEngine.com/Temporary/DeprecatedSceneGraphUI:)widget):
        @replicated("")
        Asset<native><epic_internal>:umg_widget_class_asset = external {}

        GetWidgetField<native><epic_internal>(Widget:castable_subtype((/UnrealEngine.com/Temporary/DeprecatedSceneGraphUI:)widget), WidgetName:string)<transacts>:entity

        OnPropertyChanged<native><protected>(PropertyName:string)<transacts>:void

        CreateLocalizableMessage<native><protected>(Message:message)<transacts>:localizable_message_internal

        CreateMessage<native><protected>(LocalizableMessage:localizable_message_internal)<transacts>:message

    @cpp_name("deprecated_widget_entity")
    (/UnrealEngine.com/Temporary/DeprecatedSceneGraphUI:)widget<native><epic_internal> := class(widget_base):
