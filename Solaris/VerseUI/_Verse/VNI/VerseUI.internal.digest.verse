# Verse path: /UnrealEngine.com/Temporary
# Module import path: /UnrealEngine.com/Temporary/UI
(/UnrealEngine.com/Temporary:)UI<public> := module:
    using {/Verse.org/Colors}
    using {/Verse.org/Assets}
    using {/Verse.org/Simulation}
    using {/Verse.org/SceneGraph}
    @experimental
    local_hud_component<epic_internal> := class<final_super>(component):
        var Canvas<public>:canvas

        var UISlot<public>:player_ui_slot

        OnBeginSimulation<override>():void = external {}

        OnEndSimulation<override>():void = external {}

        @experimental
        Show<public>(Player:player):void = external {}

        @experimental
        Hide<public>(Player:player):void = external {}

    # Returns the `player_ui` associated with `Player`.
    # Fails if there is no `player_ui` associated with `Player`.
    GetPlayerUI<native><public>(Player:player)<transacts><decides>:player_ui

    # The main interface for adding and removing `widget`s to a player's UI.
    player_ui<native><public> := class<final><epic_internal>:
        # Adds `Widget` to this `player_ui` using default `player_ui_slot` configuration options.
        AddWidget<native><public>(Widget:widget):void

        # Adds `Widget` to this `player_ui` using `Slot` for configuration options.
        AddWidget<native><public>(Widget:widget, Slot:player_ui_slot):void

        # Removes `Widget` from this `player_ui`.
        RemoveWidget<native><public>(Widget:widget):void

        # Sets the user's focus on this `Widget`. The target `Widget`must be focusable, otherwise this has no effect.
        # If `SetFocus` is called before `AddWidget`, the `widget` will be focused after `AddWidget` is called, 
        # unless a SetFocus is called on a different `widget` by the time `AddWidget` is called.
        SetFocus<native><public>(Widget:widget):void

    # Base class for all UI elements drawn on the `player`'s screen.
    widget<native><public> := class<abstract><unique><epic_internal>:
        # Shows or hides the `widget` without removing itself from the containing `player_ui`.
        # See `widget_visibility` for details.
        SetVisibility<native><public>(InVisibility:widget_visibility):void

        # Returns the current `widget_visibility` state.
        GetVisibility<native><public>():widget_visibility

        # Enables or disables whether the `player` can interact with this `widget`.
        SetEnabled<native><public>(InIsEnabled:logic):void

        # `true` if this `widget` can be modified interactively by the player.
        IsEnabled<native><public>():logic

        # Enables or disables whether this `widget` consumes input when `widget_visibility` is Visible.
        SetHitTestVisible<native><epic_internal>(InIsHitTestVisible:logic):void

        # `true` if this `widget` consumes input when `widget_visibility` is Visible.
        IsHitTestVisible<native><epic_internal>():logic

        # Sets the render opacity of the widget.
        SetRenderOpacity<native><epic_internal>(InRenderOpacity:float):void

        # Gets the render opacity of the widget.
        GetRenderOpacity<native><epic_internal>():float

        # Returns the `widget`'s parent `widget`.
        # Fails if no parent exists, such as if this `widget` is not in the `player_ui` or is itself the root `widget`.
        GetParentWidget<native><public>()<transacts><decides>:widget

        # Returns the `widget` that added this `widget` to the `player_ui`. The root `widget` will return itself.
        # Fails if this `widget` is not in the `player_ui`.
        GetRootWidget<native><public>()<transacts><decides>:widget

    # `widget` creation configuration options.
    player_ui_slot<native><public> := struct:
        # Controls `widget` rendering order. Greater values will be draw in front of lesser values.
        ZOrder<native><public>:type{_X:int where 0 <= _X, _X <= 2147483647} = external {}

        # Controls `widget` input event consumption.
        InputMode<native><public>:ui_input_mode = external {}

    # `widget` input consumption mode.
    ui_input_mode<native><public> := enum:
        # `widget` does not consume any input.
        None
        # `widget` consumes all inputs
        All

    # Parameters for `event`s signalled by a `widget`.
    widget_message<native><public> := struct:
        # The `player` that triggered the `event`.
        Player<native><public>:player

        # The `widget` that triggered the `event`.
        Source<native><public>:widget

    # Module import path: /UnrealEngine.com/Temporary/UI/UIInput
    UIInput<epic_internal> := module:
        using {/Verse.org/Assets}
        UINavigationMapping<epic_internal>:input_mapping = external {}

        Primary_1<epic_internal>:input_action(logic) = external {}

        Primary_2<epic_internal>:input_action(logic) = external {}

        Secondary_1<epic_internal>:input_action(logic) = external {}

        Secondary_2<epic_internal>:input_action(logic) = external {}

        LeftPrimary<epic_internal>:input_action(logic) = external {}

        RightPrimary<epic_internal>:input_action(logic) = external {}

        LeftSecondary<epic_internal>:input_action(logic) = external {}

        RightSecondary<epic_internal>:input_action(logic) = external {}

    # Used by `widget.SetVisibility` determine how a `widget` is shown in the user interface.
    widget_visibility<native><public> := enum:
        # The `widget` is visible and occupies layout space.
        Visible
        # The `widget` is invisible and does not occupy layout space.
        Collapsed
        # The `widget` is invisible and occupies layout space.
        Hidden

    # Used by`widget` orientation modes.
    orientation<native><public> := enum:
        # Orient `widget`s from left to right.
        Horizontal
        # Orient `widget`s from top to bottom.
        Vertical

    # `widget` horizontal alignment mode.
    horizontal_alignment<native><public> := enum:
        # Center `widget` horizontally within the slot.
        Center
        # Align `widget` to the left of the slot.
        Left
        # Align `widget` to the right of the slot.
        Right
        # `widget` fills the slot horizontally.
        Fill

    # `widget` vertical alignment mode.
    vertical_alignment<native><public> := enum:
        # Center `widget` vertically within the slot.
        Center
        # Align `widget` to the top of the slot.
        Top
        # Align `widget` to the bottom of the slot.
        Bottom
        # `widget` fills the slot vertically.
        Fill

    # The anchors of a `widget` determine its the position and sizing relative to its parent.
    # `anchor`s range from `(0.0, 0.0)` (left, top) to `(1.0, 1.0)` (right, bottom).
    anchors<native><public> := struct<concrete><computes>:
        # Holds the minimum anchors, (left, top). The valid range is between `0.0` and `1.0`.
        Minimum<native><public>:(/UnrealEngine.com/Temporary/UI:)vector2 = external {}

        # Holds the maximum anchors, (right, bottom). The valid range is between `0.0` and `1.0`.
        Maximum<native><public>:(/UnrealEngine.com/Temporary/UI:)vector2 = external {}

    # Specifies the gap outside each edge separating a `widget` from its neighbors.
    # Distance is measured in units where `1.0` unit is the width of a pixel at 1080p resolution.
    margin<native><public> := struct<concrete><computes>:
        # The left edge spacing.
        Left<native><public>:float = external {}

        # The top edge spacing.
        Top<native><public>:float = external {}

        # The right edge spacing.
        Right<native><public>:float = external {}

        # The bottom edge spacing.
        Bottom<native><public>:float = external {}

    # Button is a container of a single child widget slot and fires the OnClick event when the button is clicked.
    button<native><public> := class<final>(widget):
        # The child widget of the button. Used only during initialization of the widget and not modified by SetSlot.
        Slot<native><public>:button_slot

        # Sets the child widget slot.
        SetWidget<native><public>(InSlot:button_slot):void

        # Subscribable event that fires when the button is clicked.
        OnClick<public>():listenable(widget_message) = external {}

        HighlightEvent<public>():listenable(widget_message) = external {}

        UnhighlightEvent<public>():listenable(widget_message) = external {}

        # The UI input action that will trigger the Click event of this button.
        var TriggeringInputAction<public>:?input_action(logic) = external {}

    # Slot for button widget.
    button_slot<native><public> := struct:
        # The widget assigned to this slot.
        Widget<native><public>:widget

        # Horizontal alignment of the widget inside the slot.
        HorizontalAlignment<native><public>:horizontal_alignment = external {}

        # Vertical alignment of the widget inside the slot.
        VerticalAlignment<native><public>:vertical_alignment = external {}

        # Empty distance in pixels that surrounds the widget inside the slot. Assumes 1080p resolution.
        Padding<native><public>:margin = external {}

    # Canvas is a container widget that allows for arbitrary positioning of widgets in the canvas' slots.
    canvas<native><public> := class<final>(widget):
        # The child widgets of the canvas. Used only during initialization of the widget and not modified by Add/RemoveWidget.
        Slots<native><public>:[]canvas_slot = external {}

        # Adds a new child slot to the canvas.
        AddWidget<native><public>(Slot:canvas_slot):void

        # Removes a slot containing the given widget.
        RemoveWidget<native><public>(Widget:widget):void

    # Slot for a canvas widget.
    canvas_slot<native><public> := struct:
        # The border for the margin and how the widget is resized with its parent.
        # Values are defined between 0.0 and 1.0.
        Anchors<native><public>:anchors = external {}

        # The offset that defined the size and position of the widget.
        # When the anchors are well defined, the Offsets.Left represent the distance in pixels from the Anchors Minimum.X, the Offsets.Bottom represent the distance in pixel from the Anchors Maximum.Y, effectively controlling the desired widget size. When the anchors are not well defined, the Offsets.Left and Offsets.Top represent the widget position and Offsets.Right and Offset.Bottom represent the widget size.
        Offsets<native><public>:margin = external {}

        # When true we use the widget's desired size. The size calculated by the Offsets is ignored.
        SizeToContent<native><public>:logic = external {}

        # Alignment is the pivot/origin point of the widget.
        # Starting in the upper left at (0.0,0.0), ending in the lower right at (1.0,1.0).
        Alignment<native><public>:(/UnrealEngine.com/Temporary/UI:)vector2 = external {}

        # Z Order of this slot relative to other slots in this canvas panel.
        # Higher values are rendered last (and so they will appear to be on top)
        ZOrder<native><public>:type{_X:int where 0 <= _X, _X <= 2147483647} = external {}

        # The widget assigned to this slot.
        Widget<native><public>:widget

    # Make a canvas slot for fixed position widget.
    # If Size is set, then the Offsets is calculated and the SizeToContent is set to false.
    # If Size is not set, then Right and Bottom are set to zero and are not used. The widget size will be automatically calculated. The SizeToContent is set to true.
    # The widget is not anchored and will not move if the parent is resized.
    # The Anchors is set to zero.
    MakeCanvasSlot<native><public>(Widget:widget, Position:(/UnrealEngine.com/Temporary/UI:)vector2, ?Size:(/UnrealEngine.com/Temporary/UI:)vector2 = external {}, ?ZOrder:type{_X:int where 0 <= _X, _X <= 2147483647} = external {}, ?Alignment:(/UnrealEngine.com/Temporary/UI:)vector2 = external {})<computes>:canvas_slot

    # A solid color widget.
    color_block<native><public> := class<final>(widget):
        # The color of the widget. Used only during initialization of the widget and not modified by SetColor.
        DefaultColor<native><public>:color = external {}

        # The opacity of the widget. Used only during initialization of the widget and not modified by SetOpacity.
        DefaultOpacity<native><public>:type{_X:float where 0.000000 <= _X, _X <= 1.000000} = external {}

        # The size this widget desired to be displayed in. Used only during initialization of the widget and not modified by SetDesiredSize.
        DefaultDesiredSize<native><public>:(/UnrealEngine.com/Temporary/UI:)vector2 = external {}

        # Sets the widget's color.
        SetColor<native><public>(InColor:color):void

        # Gets the widget's color.
        GetColor<native><public>():color

        # Sets the widgets's opacity.
        SetOpacity<native><public>(InOpacity:type{_X:float where 0.000000 <= _X, _X <= 1.000000}):void

        # Gets the widget's opacity.
        GetOpacity<native><public>():type{_X:float where 0.000000 <= _X, _X <= 1.000000}

        # Sets the size this widget desired to be displayed in.
        SetDesiredSize<native><public>(InDesiredSize:(/UnrealEngine.com/Temporary/UI:)vector2):void

        # Gets the size this widget desired to be displayed in.
        GetDesiredSize<native><public>():(/UnrealEngine.com/Temporary/UI:)vector2

    # Tiling options values
    image_tiling<native><public> := enum:
        # Stretch the image to fit the available space.
        Stretch
        # Repeat/Wrap the image to fill the available space.
        Repeat

    # A widget to display a texture.
    texture_block<native><public> := class(widget):
        # The image to render. Used only during initialization of the widget and not modified by SetImage.
        DefaultImage<native><public>:texture

        # Tinting applied to the image. Used only during initialization of the widget and not modified by SetTint.
        DefaultTint<native><public>:color = external {}

        # The size this widget desired to be displayed in. Used only during initialization of the widget and not modified by SetDesiredSize.
        DefaultDesiredSize<native><public>:(/UnrealEngine.com/Temporary/UI:)vector2 = external {}

        # The horizontal tiling option. Used only during initialization of the widget and not modified by SetTiling.
        DefaultHorizontalTiling<native><public>:image_tiling = external {}

        # The vertical tiling option. Used only during initialization of the widget and not modified by SetTiling.
        DefaultVerticalTiling<native><public>:image_tiling = external {}

        # Sets the image to render.
        SetImage<native><public>(InImage:texture):void

        # Gets the image to render.
        GetImage<native><public>():texture

        # Sets the tint applied to the image.
        SetTint<native><public>(InColor:color):void

        # Gets the tint applied to the image.
        GetTint<native><public>():color

        # Sets the size this widget desired to be displayed in.
        SetDesiredSize<native><public>(InDesiredSize:(/UnrealEngine.com/Temporary/UI:)vector2):void

        # Gets the size this widget desired to be displayed in.
        GetDesiredSize<native><public>():(/UnrealEngine.com/Temporary/UI:)vector2

        # Sets the tiling option when the image is smaller than the allocated size.
        SetTiling<native><public>(InHorizontalTiling:image_tiling, InVerticalTiling:image_tiling):void

        # Gets the tiling option.
        GetTiling<native><public>():tuple(image_tiling, image_tiling)

    # A widget to display a material.
    material_block<native><public> := class(widget):
        # The image to render. Used only during initialization of the widget and not modified by SetImage.
        DefaultImage<native><public>:material

        # Tinting applied to the image. Used only during initialization of the widget and not modified by SetTint.
        DefaultTint<native><public>:color = external {}

        # The size this widget desired to be displayed in. Used only during initialization of the widget and not modified by SetDesiredSize.
        DefaultDesiredSize<native><public>:(/UnrealEngine.com/Temporary/UI:)vector2 = external {}

        # Sets the image to render.
        SetImage<native><public>(InImage:material):void

        # Gets the image to render.
        GetImage<native><public>():material

        # Sets the tint applied to the image.
        SetTint<native><public>(InColor:color):void

        # Gets the tint applied to the image.
        GetTint<native><public>():color

        # Sets the size this widget desired to be displayed in.
        SetDesiredSize<native><public>(InDesiredSize:(/UnrealEngine.com/Temporary/UI:)vector2):void

        # Gets the size this widget desired to be displayed in.
        GetDesiredSize<native><public>():(/UnrealEngine.com/Temporary/UI:)vector2

    # Overlay is a container consisting of widgets stacked on top of each other.
    overlay<native><public> := class<final>(widget):
        # The child widgets of the overlay. Used only during initialization of the widget and not modified by Add/RemoveWidget.
        Slots<native><public>:[]overlay_slot = external {}

        # Add a new child slot to the overlay. Slots are added at the end.
        AddWidget<native><public>(Slot:overlay_slot):void

        # Removes a slot containing the given widget
        RemoveWidget<native><public>(Widget:widget):void

    # Slot for an overlay widget
    overlay_slot<native><public> := struct:
        # The widget assigned to this slot.
        Widget<native><public>:widget

        # Horizontal alignment of the widget inside the slot.
        # This alignment is only applied after the layout space for the widget slot is created and determines the widget alignment within that space.
        HorizontalAlignment<native><public>:horizontal_alignment = external {}

        # Vertical alignment of the widget inside the slot.
        # This alignment is only applied after the layout space for the widget slot is created and determines the widget alignment within that space.
        VerticalAlignment<native><public>:vertical_alignment = external {}

        # Empty distance in pixels that surrounds the widget inside the slot. Assumes 1080p resolution.
        Padding<native><public>:margin = external {}

    # Safe zone box is a container of a single child widget slot that ensures its slot content stays out of unsafe zone across platforms.
    safezone_box<native><epic_internal> := class<final>(widget):
        # The child widget of the safe zone. Used only during initialization of the widget and not modified by SetWidget.
        Slot<native><public>:safezone_box_slot

        # Sets the child widget slot.
        SetWidget<native><public>(InSlot:safezone_box_slot):void

    # Slot for safe zone box widget.
    safezone_box_slot<native><epic_internal> := struct:
        # The widget assigned to this slot.
        Widget<native><public>:widget

    # Stack box is a container of a list of widgets stacked either vertically or horizontally.
    stack_box<native><public> := class<final>(widget):
        # The child widgets of the stack box. Used only during initialization of the widget and not modified by Add/RemoveWidget.
        Slots<native><public>:[]stack_box_slot = external {}

        # The orientation of the stack box. Either stack widgets horizontal or vertical.
        Orientation<native><public>:orientation

        # Add a new child slot to the stack box. Slots are added at the end.
        AddWidget<native><public>(Slot:stack_box_slot):void

        # Removes a slot containing the given widget
        RemoveWidget<native><public>(Widget:widget):void

    # Slot for a stack_box widget
    stack_box_slot<native><public> := struct:
        # The widget assigned to this slot.
        Widget<native><public>:widget

        # Horizontal alignment of the widget inside the slot.
        # This alignment is only applied after the layout space for the widget slot is created and determines the widget alignment within that space.
        HorizontalAlignment<native><public>:horizontal_alignment = external {}

        # Vertical alignment of the widget inside the slot.
        # This alignment is only applied after the layout space for the widget slot is created and determines the widget alignment within that space.
        VerticalAlignment<native><public>:vertical_alignment = external {}

        # Empty distance in pixels that surrounds the widget inside the slot. Assumes 1080p resolution.
        Padding<native><public>:margin = external {}

        # The available space will be distributed proportionally.
        # If not set, the slot will use the desired size of the widget.
        Distribution<native><public>:?float = external {}

    # Text justification values:
    #   Left: Justify the text logically to the left based on current culture.
    #   Center: Justify the text in the center.
    #   Right: Justify the text logically to the right based on current culture.
    # The Left and Right value will flip when the local culture is right-to-left.
    text_justification<native><public> := enum:
        Left
        Center
        Right
        InvariantLeft
        InvariantRight

    # Text overflow policy values:
    #   Clip: Overflowing text will be clipped.
    #   Ellipsis: Overflowing text will be replaced with an ellipsis.
    text_overflow_policy<native><public> := enum:
        Clip
        Ellipsis

    # Text wrapping policy values:
    #   LineBreak: Allows breaking a line only at line-break iterator for wrapping.
    #   PerCharacter: Allows breaking a line after any character for wrapping.
    text_wrapping_policy<native><public> := enum:
        LineBreak
        PerCharacter

    # Base widget for text widget.
    text_base<native><public> := class<abstract>(widget):
        # The text to display to the user. Used only during initialization of the widget and not modified by SetText.
        DefaultText<native><localizes><public>:message = external {}

        # The color of the displayed text. Used only during initialization of the widget and not modified by SetTextColor.
        DefaultTextColor<native><public>:color = external {}

        # The size of the displayed text. Used only during initialization of the widget and not modified by SetTextSize.
        DefaultTextSize<native><public>:float = external {}

        # The opacity of the displayed text. Used only during initialization of the widget and not modified by SetTextOpacity.
        DefaultTextOpacity<native><public>:type{_X:float where 0.000000 <= _X, _X <= 1.000000} = external {}

        # The justification to display to the user. Used only during initialization of the widget and not modified by SetJustification.
        DefaultJustification<native><public>:text_justification = external {}

        # The policy that determine what happens when the text is longer than its allowed length.
        # Used only during initialization of the widget and not modified by SetOverflowPolicy.
        DefaultOverflowPolicy<native><public>:text_overflow_policy = external {}

        # Whether the text should be automatically wrapped.
        var AutoWrap<public>:logic = external {}

        # Whether text wraps onto a new line when it's length exceeds this width; if this value is zero or negative, no wrapping occurs.
        var WrapWidth<public>:float = external {}

        # The wrapping policy to determine where the line can be broken.
        var WrappingPolicy<public>:text_wrapping_policy = external {}

        # Sets the text displayed in the widget.
        SetText<native><public>(InText:message):void

        # Gets the text currently in the widget.
        GetText<native><public>():string

        # Sets the text justification in the widget.
        SetJustification<native><public>(InJustification:text_justification):void

        # Gets the text justification in the widget.
        GetJustification<native><public>():text_justification

        # Sets the policy that determine what happens when the text is longer than its allowed length.
        SetOverflowPolicy<native><public>(InOverflowPolicy:text_overflow_policy):void

        # Gets the policy that determine what happens when the text is longer than its allowed length.
        GetOverflowPolicy<native><public>():text_overflow_policy

        # Sets the color of the displayed text.
        SetTextColor<native><public>(InColor:color):void

        # Gets the color of the displayed text.
        GetTextColor<native><public>():color

        # Sets the size of the displayed text.
        SetTextSize<native><public>(InSize:float):void

        # Gets the size of the displayed text.
        GetTextSize<native><public>():float

        # Sets the opacity of the displayed text.
        SetTextOpacity<native><public>(InOpacity:type{_X:float where 0.000000 <= _X, _X <= 1.000000}):void

        # Gets the opacity of the displayed text.
        GetTextOpacity<native><public>():type{_X:float where 0.000000 <= _X, _X <= 1.000000}

    # Text block widget. Displays text to the user.
    text_block_internal<native><epic_internal> := class(text_base):


    ___DefaultEmptyString_Internal<localizes><epic_internal>:message = external {}

    @predicts_compatible
    # Verse interface to native `umg asset`.
    umg_widget_class_asset<native><epic_internal> := class<computes><final>(client_asset):


    # Widget created from a umg_widget_class_asset.
    umg_widget<native><epic_internal> := class<epic_internal>(widget):
        # The widget_blueprint asset to create.
        Asset<native><epic_internal>:umg_widget_class_asset

        OnPropertyChanged<native><protected>(PropertyName:string)<transacts>:void

        SignalEvent<native_callable><epic_internal>(EventToSignal:signalable(tuple())):void = external {}

        GetViewmodel_<native><epic_internal>(viewmodel_type:type, ViewmodelName:[]char)<transacts>:viewmodel_type

        SetViewmodel_<native><epic_internal>(viewmodel_type:type, ViewmodelName:[]char, ViewmodelInstance:viewmodel_type)<transacts>:void

        GetViewmodelOptional_<native><epic_internal>(viewmodel_type:type, ViewmodelName:[]char)<transacts>:viewmodel_type

        SetViewmodelOptional_<native><epic_internal>(viewmodel_type:type, ViewmodelName:[]char, ViewmodelInstance:viewmodel_type)<transacts>:void

        GetNamedSlot_<native><epic_internal>(NamedSlotName:[]char)<transacts>:widget

        SetNamedSlot_<native><epic_internal>(NamedSlotName:[]char, NamedSlotInstance:widget)<transacts>:void

        GetNamedSlotOptional_<native><epic_internal>(NamedSlotName:[]char)<transacts>:?widget

        SetNamedSlotOptional_<native><epic_internal>(NamedSlotName:[]char, NamedSlotInstance:?widget)<transacts>:void