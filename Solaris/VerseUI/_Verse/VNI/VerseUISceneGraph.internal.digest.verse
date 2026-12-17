# Verse path: /Verse.org/SceneGraph
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4400}
# Module import path: /Verse.org/SceneGraph/UI
(/Verse.org/SceneGraph:)UI<public> := module:
    using {/Verse.org/Native}
    using {/Verse.org/SceneGraph/UICore}
    using {/UnrealEngine.com/Temporary/UI}
    using {/Verse.org/SpatialMath}
    using {/Verse.org/Colors}
    using {/Verse.org/Assets}
    using {/Verse.org/Temporary/EpicGamesRestricted/Network}
    using {/Verse.org/Simulation}
    @experimental
    ui_alignment<native><epic_internal> := enum:
        Start
        Center
        End
        Fill

    @replicatable
    @experimental
    ui_margin<native><epic_internal> := struct<concrete><computes>:
        @editable
        @tool_tip("Space above this element, in centimeters.")
        Top<native>:float = external {}

        @editable
        @tool_tip("Space after this element, in centimeters. Right in left-to-right layouts.")
        Trailing<native>:float = external {}

        @editable
        @tool_tip("Space below this element, in centimeters.")
        Bottom<native>:float = external {}

        @editable
        @tool_tip("Space before this element, in centimeters. Left in left-to-right layouts.")
        Leading<native>:float = external {}

    @experimental
    (Margin:ui_margin).GetMemberValue<epic_internal>(MemberName:[]char)<transacts>:float = external {}

    @experimental
    (Margin:ui_margin).WithMemberValue<epic_internal>(MemberName:[]char, Value:float)<transacts>:ui_margin = external {}

    @hide_in_editor
    @experimental
    container_element_component<native><epic_internal> := class<final_super>(component):


    @experimental
    # Direction children flow along the main axis of a flex_container.
    flex_direction<native><epic_internal> := enum:
        Row
        RowReverse
        Column
        ColumnReverse

    @experimental
    # Whether and how a flex_container wraps its children onto multiple lines.
    flex_wrap<native><epic_internal> := enum:
        NoWrap
        Wrap
        WrapReverse

    @experimental
    # Alignment / distribution of content along an axis within a flex_container.
    flex_content_alignment<native><epic_internal> := enum:
        Start
        Center
        End
        Fill
        SpaceBetween
        SpaceAround
        SpaceEvenly

    @experimental
    # Container widget that arranges its children in a one-dimensional flowing layout with optional wrapping.
    flex_container<native><epic_internal> := class(overlay_container):
        # Direction children flow along the main axis. Reversed directions need a bounded main axis.
        var FlexDirection<public>:flex_direction = external {}

        # How children wrap onto multiple lines.
        var WrapDirection<public>:flex_wrap = external {}

        # Alignment of items along the main axis within each line.
        var LineAlignment<public>:flex_content_alignment = external {}

        # Alignment of lines along the cross axis.
        var ContentAlignment<public>:flex_content_alignment = external {}

        # Horizontal spacing between items, in centimeters.
        var HorizontalGap<public>:float = external {}

        # Vertical spacing between items, in centimeters.
        var VerticalGap<public>:float = external {}

    @experimental
    # Layout hints for a child placed inside a flex_container.
    flex_element_component<native><epic_internal> := class(container_element_component):
        # Margin applied around this element within its line, in centimeters.
        var Margin<public>:ui_margin = external {}

        # How this item is aligned along the cross axis (perpendicular to FlexDirection) within its line.
        var AlignSelf<public>:ui_alignment = external {}

        # Alignment of this item along the main axis within an over-sized slot.
        var AlignSelfMajorAxis<public>:ui_alignment = external {}

        # Grow proportion along the main axis. If not set, the item does not grow. Negative values clamp to 0.
        var GrowProportion<public>:?float = external {}

        # Shrink proportion along the main axis. Set to false to disable shrinking. Negative values clamp to 0.
        var ShrinkProportion<public>:?float = external {}

    @experimental
    # Container widget that arranges its children in a 2D row/column layout.
    grid_container<native><epic_internal> := class(overlay_container):
        # Add a row track definition to the grid. No-op if the same definition is already present.
        AddRowDefinition<native><public>(Definition:grid_track_definition)<transacts>:void

        # Remove a previously added row track definition from the grid.
        RemoveRowDefinition<native><public>(Definition:grid_track_definition)<transacts>:void

        # Return the current ordered list of row track definitions.
        GetRowDefinitions<native><public>()<reads>:[]grid_track_definition

        # Add a column track definition to the grid. No-op if the same definition is already present.
        AddColumnDefinition<native><public>(Definition:grid_track_definition)<transacts>:void

        # Remove a previously added column track definition from the grid.
        RemoveColumnDefinition<native><public>(Definition:grid_track_definition)<transacts>:void

        # Return the current ordered list of column track definitions.
        GetColumnDefinitions<native><public>()<reads>:[]grid_track_definition

        # Spacing between rows, in centimeters.
        var VerticalGap<public>:float = external {}

        # Spacing between columns, in centimeters.
        var HorizontalGap<public>:float = external {}

    @experimental
    # Layout hints for a child placed inside a grid_container.
    grid_element_component<native><epic_internal> := class(container_element_component):
        # Row index of this item's anchor cell. Zero-based from the start; negative values count from the end (-1 = last row). Out-of-range values are clamped to the nearest valid row.
        var Row<public>:int = external {}

        # Column index of this item's anchor cell. Zero-based from the start; negative values count from the end (-1 = last column). Out-of-range values are clamped to the nearest valid column.
        var Column<public>:int = external {}

        # Number of rows this item spans across, starting at Row.
        var RowSpan<public>:int = external {}

        # Number of columns this item spans across, starting at Column.
        var ColumnSpan<public>:int = external {}

        var HorizontalAlignment<public>:ui_alignment = external {}

        var VerticalAlignment<public>:ui_alignment = external {}

        var Margin<public>:ui_margin = external {}

    @experimental
    # Abstract base class for a single row or column track inside a grid_container.
    grid_track_definition<native><epic_internal> := class<abstract><unique><internal>:


    @experimental
    # A row or column track that has a fixed size, in centimeters.
    fixed_grid_track<native><epic_internal> := class<final>(grid_track_definition):
        @editable
        @replicated("")
        @tool_tip("Fixed size of this track, in centimeters.")
        var Size<native><public>:float = external {}

    @experimental
    # Sizes to its content along its axis, clamped to [MinSize, MaxSize]. Use proportional_grid_track to fill leftover container space.
    auto_grid_track<native><epic_internal> := class<final>(grid_track_definition):
        @editable
        @replicated("")
        @tool_tip("Minimum resolved size, in centimeters.")
        var MinSize<native><public>:float = external {}

        @editable
        @replicated("")
        @tool_tip("Maximum resolved size, in centimeters. Inf = unbounded. Floored by MinSize.")
        var MaxSize<native><public>:float = external {}

    @experimental
    # Takes a weighted share of the container's leftover space. Clamped to [MinSize, MaxSize].
    proportional_grid_track<native><epic_internal> := class<final>(grid_track_definition):
        # Weight when dividing leftover space. Weight 2 gets twice the share of weight 1. Clamped to >= 0.
        var Proportion<public>:float = external {}

        @editable
        @replicated("")
        @tool_tip("Minimum resolved size, in centimeters.")
        var MinSize<native><public>:float = external {}

        @editable
        @replicated("")
        @tool_tip("Maximum resolved size, in centimeters. Inf = unbounded. Floored by MinSize.")
        var MaxSize<native><public>:float = external {}

    @experimental
    # UI element that renders an image
    image_widget<native><epic_internal> := class((/Verse.org/SceneGraph/UI:)widget):
        # The material used to render the image.
        var Material<public>:material_like = external {}

    @experimental
    overlay_container<native><epic_internal> := class((/Verse.org/SceneGraph/UI:)widget):


    @experimental
    # Layout hints for a child placed inside an overlay_container. Positions the child relative to the container's rendered size, independent of its flow siblings.
    overlay_element_component<native><epic_internal> := class(container_element_component):
        # How this item is aligned along the horizontal axis within its containing block, after the margin is applied. Center and End require a finite container width; otherwise the item falls back to Start.
        var HorizontalAlignment<public>:ui_alignment = external {}

        # How this item is aligned along the vertical axis within its containing block, after the margin is applied. Center and End require a finite container height; otherwise the item falls back to Start.
        var VerticalAlignment<public>:ui_alignment = external {}

        # Inset from each edge of this item's containing block, in centimeters, applied before alignment.
        var Margin<public>:ui_margin = external {}

    @experimental
    # Sets the size of the widget it is attached to, in centimeters: a preferred size, a smallest and a largest.
    size_constraint_component<native><epic_internal> := class<final_super>(component):
        # Smallest width in centimeters. A container that shrinks its children horizontally stops at this width, even if the widget then overflows the container.
        var MinWidth<public>:float = external {}

        # Smallest height in centimeters. A container that shrinks its children vertically stops at this height, even if the widget then overflows the container.
        var MinHeight<public>:float = external {}

        # Preferred width in centimeters, clamped by MinWidth and MaxWidth. If not set, the width comes from the content. Measured before any rotation.
        var Width<public>:?float = external {}

        # Preferred height in centimeters, clamped by MinHeight and MaxHeight. If not set, the height comes from the content. Measured before any rotation.
        var Height<public>:?float = external {}

        # Largest width in centimeters, unlimited by default. If MinWidth is larger, MinWidth wins.
        var MaxWidth<public>:float = external {}

        # Largest height in centimeters, unlimited by default. If MinHeight is larger, MinHeight wins.
        var MaxHeight<public>:float = external {}

    @experimental
    text_effect<native><epic_internal> := class<abstract><epic_internal>:


    @experimental
    text_style<native><epic_internal> := class:
        @editable
        @replicated("")
        # The size of the displayed text.
        Size<native><public>:float = external {}

        @editable
        @replicated("")
        # The color of the displayed text.
        Color<native><public>:color_alpha = external {}

        @editable
        @replicated("")
        # Text effects to apply with this style
        Effects<native><public>:[]text_effect = external {}

    @experimental
    # Text outline corner styles.
    outline_text_corners<native><epic_internal> := enum:
        # The outline will have rounded corners.
        Rounded
        # The outline will have sharp corners.
        Mitered

    @experimental
    outline_text_effect<native><epic_internal> := class(text_effect):
        @editable
        @replicated("")
        # The width of the outline to apply to the text.
        Size<native><public>:float = external {}

        @editable
        @replicated("")
        # The color of the outline.
        Color<native><public>:color = external {}

        @editable
        @replicated("")
        # How the corners of the outline should be styled.
        CornerStyle<native><public>:outline_text_corners = external {}

    @experimental
    # How outlines are applied to drop shadows.
    drop_shadow_text_outline<native><epic_internal> := enum:
        # The outline will not be applied to the drop shadow.
        NoDropShadowOutline
        # The outline will be applied to the drop shadow.
        OutlineDropShadow

    @experimental
    drop_shadow_text_effect<native><epic_internal> := class(text_effect):
        @editable
        @replicated("")
        # The size and direction of the drop shadow to draw.
        Offset<native><public>:(/Verse.org/SpatialMath:)vector3 = external {}

        @editable
        @replicated("")
        # The color of the drop shadow.
        Color<native><public>:color = external {}

        @editable
        @replicated("")
        # How the outline will apply to the text's drop shadow.
        Outline<native><public>:drop_shadow_text_outline = external {}

    @experimental
    skew_text_effect<native><epic_internal> := class(text_effect):
        @editable
        @replicated("")
        # How much to skew the text by
        Amount<native><public>:float = external {}

    @experimental
    letter_spacing_text_effect<native><epic_internal> := class(text_effect):
        @editable
        @replicated("")
        # The uniform spacing (or tracking) to apply between all characters in the text.
        Amount<native><public>:float = external {}

    @experimental
    material_text_effect<native><epic_internal> := class(text_effect):
        @editable
        @replicated("")
        # A material to apply to the text
        Material<native><public>:material

    @experimental
    # How text should be aligned within the `text_widget`.
    horizontal_text_alignment<native><epic_internal> := enum:
        # Align the text logically to the left of the frame based on current culture.
        Left
        # Align the text in the center.
        Center
        # Align the text logically to the right of the frame based on current culture.
        Right
        # Align the text logically to the left of the frame ignoring the current culture.
        InvariantLeft
        # Align the text logically to the right of the frame ignoring the current culture.
        InvariantRight

    @experimental
    # Alignment mode for `text_widget`.
    vertical_text_alignment<native><epic_internal> := enum:
        # Center the rendered text vertically within the frame.
        Center
        # Align the rendered text to the top of the frame.
        Top
        # Align the rendered text to the bottom of the frame.
        Bottom

    @experimental
    # The policy that determines what happens when the text is larger than the `text_widget`.
    text_frame_overflow_policy<native><epic_internal> := enum:
        # Overflowing text will be clipped.
        Clip
        # Overflowing text will be replaced with an ellipsis.
        Ellipsis

    @experimental
    # UI element that renders text.
    text_widget<native><epic_internal> := class((/Verse.org/SceneGraph/UI:)widget):
        # The text to render.
        var Text<public>:message = external {}

        # How the text should be horizontally aligned within the text frame.
        var HorizontalAlignment<public>:horizontal_text_alignment = external {}

        # How the text should be vertically aligned within the text frame.
        var VerticalAlignment<public>:vertical_text_alignment = external {}

        # The policy that determines what happens when the text is larger than the frame.
        var OverflowPolicy<public>:text_frame_overflow_policy = external {}

        # The style to apply to the rendered text.
        var Style<public>:text_style = external {}

    DefaultTextValue<localizes><epic_internal>:message = external {}

    @cpp_name("umg_widget_entity")
    @hide_in_editor
    (/Verse.org/SceneGraph/UI:)umg_widget<native><epic_internal> := class((/Verse.org/SceneGraph/UI:)widget):
        @replicated("")
        Asset<native><epic_internal>:umg_widget_class_asset = external {}

        GetWidgetField<native><epic_internal>(Widget:castable_subtype((/Verse.org/SceneGraph/UI:)widget), WidgetName:string)<transacts>:entity

        OnPropertyChanged<native><protected>(PropertyName:string)<transacts>:void

        CreateLocalizableMessage<native><protected>(Message:message)<transacts>:localizable_message_internal

        CreateMessage<native><protected>(LocalizableMessage:localizable_message_internal)<transacts>:message

    @hide_in_editor
    @cpp_name("umg_widget_component")
    umg_widget_component<native><epic_internal> := class(umg_widget_component_base):


    @experimental
    # Viewport to add all screen-space UI to.
    (Player:player).GetViewport<native><epic_internal>()<transacts>:(/Verse.org/SceneGraph/UI:)widget

    @experimental
    # Plaform-specific viewport to add specialized screen-space UI to. Always renders on top of the regular viewport.
    (Player:player).GetPlatformViewport<native><epic_internal>()<transacts>:(/Verse.org/SceneGraph/UI:)widget

    @cpp_name("widget_entity")
    @hide_in_editor
    (/Verse.org/SceneGraph/UI:)widget<native><epic_internal> := class<epic_internal>(widget_base):


# Module import path: /Verse.org/SceneGraph/UICore
UICore<epic_internal> := module:
    using {/Verse.org/Temporary/EpicGamesRestricted/Network}
    using {/Verse.org/Simulation}
    using {/Verse.org/Native}
    @cpp_name("widget_entity_base")
    @hide_in_editor
    widget_base<native><epic_internal> := class(entity):


    @replicatable
    @import_as("/Script/LocalizableMessage.FLocalizableMessage")
    localizable_message_internal<native><epic_internal> := struct<concrete>:


    @cpp_name("widget_component_base")
    @hide_in_editor
    widget_component_base<native><epic_internal> := class<final_super>(component):
        OnInitializedInternal<native><override>():void

        OnAddedToSceneInternal<native><override>():void

        OnBeginSimulationInternal<native><override>():void

        OnRemovingFromSceneInternal<native><override>():void

        OnUninitializingInternal<native><override>():void

    @cpp_name("umg_widget_component_base")
    @hide_in_editor
    umg_widget_component_base<native><epic_internal> := class<final_super>(widget_component_base):
