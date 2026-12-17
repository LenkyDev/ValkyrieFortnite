# Verse path: /UnrealEngine.com/Temporary
# Module import path: /UnrealEngine.com/Temporary/Curves
Curves<public> := module:
    editable_curve<native><public> := class<final><concrete>:
        # Evaluates this float curve at the specified time and returns the result as a float
        Evaluate<native><public>(Time:float):float

# Module import path: /UnrealEngine.com/Temporary/Diagnostics
(/UnrealEngine.com/Temporary:)Diagnostics<public> := module:
    using {/Verse.org/Native}
    using {/UnrealEngine.com/Temporary/SpatialMath}
    using {/Verse.org/Colors}
    using {/Verse.org/SpatialMath}
    # A bool console variable, found by its full `Name`. `Get` reads any bool cvar. `Register` creates one named `<Owner>.Verse.<Name>`, such as `MyGame.Verse.BoostEnabled`.
    cvar_logic<native><epic_internal> := class<final>:
        # The full console variable name, such as `MyGame.Verse.BoostEnabled`.
        Name<native><epic_internal>:string

        # Registers the cvar with normal flags, so the console, ini, -dpcvars and hotfixes can set it, including a value set before this call. Keeps the cvar and its current value when it already exists as a bool. Fails when `Name` is not `<Owner>.Verse.<Name>` or contains whitespace, '=', ',' or '@', or when the cvar exists with another type. A failing transaction never undoes the registration.
        Register<native><epic_internal>(DefaultValue:logic, Help:string)<transacts><decides>:void

        # Gets the value. Fails when the cvar does not exist, and fails with an error log when it is not a bool.
        Get<native><epic_internal>()<decides><reads><predicts>:logic

    # An int console variable, found by its full `Name`. `Get` reads any int cvar. `Register` creates one named `<Owner>.Verse.<Name>`, such as `MyGame.Verse.BallSpawnType`.
    cvar_int<native><epic_internal> := class<final>:
        # The full console variable name, such as `MyGame.Verse.BallSpawnType`.
        Name<native><epic_internal>:string

        # Registers the cvar with normal flags, so the console, ini, -dpcvars and hotfixes can set it, including a value set before this call. Keeps the cvar and its current value when it already exists as an int. Fails when `Name` is not `<Owner>.Verse.<Name>` or contains whitespace, '=', ',' or '@', when `DefaultValue` does not fit in 32 bits, or when the cvar exists with another type. A failing transaction never undoes the registration.
        Register<native><epic_internal>(DefaultValue:int, Help:string)<transacts><decides>:void

        # Gets the value. Fails when the cvar does not exist, and fails with an error log when it is not an int.
        Get<native><epic_internal>()<decides><reads><predicts>:int

    # A float console variable, found by its full `Name`. `Get` reads any float cvar. `Register` creates one named `<Owner>.Verse.<Name>`, such as `MyGame.Verse.BoostScale`.
    cvar_float<native><epic_internal> := class<final>:
        # The full console variable name, such as `MyGame.Verse.BoostScale`.
        Name<native><epic_internal>:string

        # Registers the cvar with normal flags, so the console, ini, -dpcvars and hotfixes can set it, including a value set before this call. Keeps the cvar and its current value when it already exists as a float. Fails when `Name` is not `<Owner>.Verse.<Name>` or contains whitespace, '=', ',' or '@', when `DefaultValue` is not a finite 32-bit float, or when the cvar exists with another type. A failing transaction never undoes the registration.
        Register<native><epic_internal>(DefaultValue:float, Help:string)<transacts><decides>:void

        # Gets the value. Fails when the cvar does not exist, and fails with an error log when it is not a float.
        Get<native><epic_internal>()<decides><reads><predicts>:float

    # A string console variable, found by its full `Name`. `Get` reads any string cvar. `Register` creates one named `<Owner>.Verse.<Name>`, such as `MyGame.Verse.ArenaName`.
    cvar_string<native><epic_internal> := class<final>:
        # The full console variable name, such as `MyGame.Verse.ArenaName`.
        Name<native><epic_internal>:string

        # Registers the cvar with normal flags, so the console, ini, -dpcvars and hotfixes can set it, including a value set before this call. Keeps the cvar and its current value when it already exists as a string. Fails when `Name` is not `<Owner>.Verse.<Name>` or contains whitespace, '=', ',' or '@', or when the cvar exists with another type. A failing transaction never undoes the registration.
        Register<native><epic_internal>(DefaultValue:string, Help:string)<transacts><decides>:void

        # Gets the value. Fails when the cvar does not exist, and fails with an error log when it is not a string.
        Get<native><epic_internal>()<decides><reads><predicts>:string

    # Module import path: /UnrealEngine.com/Temporary/Diagnostics/ConsoleVariables
    # Reads console variables by name, with no cvar object: for a one-off read or a name built at runtime. A nested module so these names can't clash with the cvar helpers some game modules already define.
    ConsoleVariables<epic_internal> := module:
        # Succeeds when the cvar `Name` exists and is enabled: a true bool, a non-zero int or float, or a string such as "true" or "1". Fails when it is not enabled or does not exist.
        IsCVarEnabled<native><epic_internal>(Name:string)<decides><reads><predicts>:void

        # Gets the bool cvar `Name`. Fails when it does not exist, and fails with an error log when it is not a bool.
        GetCVarAsLogic<native><epic_internal>(Name:string)<decides><reads><predicts>:logic

        # Gets the int cvar `Name`. Fails when it does not exist, and fails with an error log when it is not an int.
        GetCVarAsInt<native><epic_internal>(Name:string)<decides><reads><predicts>:int

        # Gets the float cvar `Name`. Fails when it does not exist, and fails with an error log when it is not a float.
        GetCVarAsFloat<native><epic_internal>(Name:string)<decides><reads><predicts>:float

        # Gets the string cvar `Name`. Fails when it does not exist, and fails with an error log when it is not a string.
        GetCVarAsString<native><epic_internal>(Name:string)<decides><reads><predicts>:string

    # Enumerated presets for policies describing a desired draw duration.
    debug_draw_duration_policy<native><public> := enum:
        SingleFrame
        FiniteDuration
        Persistent

    # debug_draw_channel is the base class used to define debug draw channels.
    debug_draw_channel<native><public> := class<abstract>:


    # debug draw class to draw debug shapes on screen.
    debug_draw<native><public> := class:
        # Channel will be used to clear specific debug draw.
        Channel<native><public>:subtype(debug_draw_channel) = external {}

        # Show Debug Draw for the channel for all users.
        ShowChannel<native><public>()<transacts>:void

        # Hide Debug Draw for the channel for all users.
        HideChannel<native><public>()<transacts>:void

        # Clears all debug draw for the channel.
        ClearChannel<native><public>()<transacts>:void

        # Clears all debug draw from this debug_draw instance.
        Clear<native><public>()<transacts>:void

        # Draws a sphere at the named location, and using the provided draw parameters.
        DrawSphere<native><public>(Center:(/Verse.org/SpatialMath:)vector3, ?Radius:float = external {}, ?Color:color = external {}, ?NumSegments:int = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void

        # Draws a sphere at the named location, and using the provided draw parameters.
        DrawSphere<public>(Center:(/UnrealEngine.com/Temporary/SpatialMath:)vector3, ?Radius:float = external {}, ?Color:color = external {}, ?NumSegments:int = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void = external {}

        # Draws a box at the named location, and using the provided draw parameters
        DrawBox<native><public>(Center:(/Verse.org/SpatialMath:)vector3, Rotation:(/Verse.org/SpatialMath:)rotation, ?Extent:(/Verse.org/SpatialMath:)vector3 = external {}, ?Color:color = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void

        # Draws a box at the named location, and using the provided draw parameters
        DrawBox<public>(Center:(/UnrealEngine.com/Temporary/SpatialMath:)vector3, Rotation:(/UnrealEngine.com/Temporary/SpatialMath:)rotation, ?Extent:(/UnrealEngine.com/Temporary/SpatialMath:)vector3 = external {}, ?Color:color = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void = external {}

        # Draws a capsule at the named location, and using the provided draw parameters.
        DrawCapsule<native><public>(Center:(/Verse.org/SpatialMath:)vector3, Rotation:(/Verse.org/SpatialMath:)rotation, ?Height:float = external {}, ?Radius:float = external {}, ?Color:color = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void

        # Draws a capsule at the named location, and using the provided draw parameters.
        DrawCapsule<public>(Center:(/UnrealEngine.com/Temporary/SpatialMath:)vector3, Rotation:(/UnrealEngine.com/Temporary/SpatialMath:)rotation, ?Height:float = external {}, ?Radius:float = external {}, ?Color:color = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void = external {}

        # Draws a cone at the named location, and using the provided draw parameters.
        DrawCone<native><public>(Origin:(/Verse.org/SpatialMath:)vector3, Direction:(/Verse.org/SpatialMath:)vector3, ?Height:float = external {}, ?NumSides:int = external {}, ?AngleWidthRadians:float = external {}, ?AngleHeightRadians:float = external {}, ?Color:color = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void

        # Draws a cone at the named location, and using the provided draw parameters.
        DrawCone<public>(Origin:(/UnrealEngine.com/Temporary/SpatialMath:)vector3, Direction:(/UnrealEngine.com/Temporary/SpatialMath:)vector3, ?Height:float = external {}, ?NumSides:int = external {}, ?AngleWidthRadians:float = external {}, ?AngleHeightRadians:float = external {}, ?Color:color = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void = external {}

        # Draws a cylinder at the named location, and using the provided draw parameters.
        DrawCylinder<native><public>(Start:(/Verse.org/SpatialMath:)vector3, End:(/Verse.org/SpatialMath:)vector3, ?NumSegments:int = external {}, ?Radius:float = external {}, ?Color:color = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void

        # Draws a cylinder at the named location, and using the provided draw parameters.
        DrawCylinder<public>(Start:(/UnrealEngine.com/Temporary/SpatialMath:)vector3, End:(/UnrealEngine.com/Temporary/SpatialMath:)vector3, ?NumSegments:int = external {}, ?Radius:float = external {}, ?Color:color = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void = external {}

        # Draws a line from Start to End locations, and using the provided draw parameters.
        DrawLine<native><public>(Start:(/Verse.org/SpatialMath:)vector3, End:(/Verse.org/SpatialMath:)vector3, ?Color:color = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void

        # Draws a line from Start to End locations, and using the provided draw parameters.
        DrawLine<public>(Start:(/UnrealEngine.com/Temporary/SpatialMath:)vector3, End:(/UnrealEngine.com/Temporary/SpatialMath:)vector3, ?Color:color = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void = external {}

        # Draws a point at the named location, and using the provided draw parameters.
        DrawPoint<native><public>(Position:(/Verse.org/SpatialMath:)vector3, ?Color:color = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void

        # Draws a point at the named location, and using the provided draw parameters.
        DrawPoint<public>(Position:(/UnrealEngine.com/Temporary/SpatialMath:)vector3, ?Color:color = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void = external {}

        # Draws an arrow pointing from Start to End locations, and using the provided draw parameters.
        DrawArrow<native><public>(Start:(/Verse.org/SpatialMath:)vector3, End:(/Verse.org/SpatialMath:)vector3, ?ArrowSize:float = external {}, ?Color:color = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void

        # Draws an arrow pointing from Start to End locations, and using the provided draw parameters.
        DrawArrow<public>(Start:(/UnrealEngine.com/Temporary/SpatialMath:)vector3, End:(/UnrealEngine.com/Temporary/SpatialMath:)vector3, ?ArrowSize:float = external {}, ?Color:color = external {}, ?Thickness:float = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {})<transacts>:void = external {}

        # Draws a 3D text using the provided draw parameters.
        DrawText<native><public>(Text:string, Position:(/Verse.org/SpatialMath:)vector3, ?Color:color = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {}, ?FontScale:float = external {}, ?DrawDropShadow:logic = external {})<transacts>:void

        # Draws a 3D text using the provided draw parameters.
        DrawText<public>(Text:string, Position:(/UnrealEngine.com/Temporary/SpatialMath:)vector3, ?Color:color = external {}, ?DrawDurationPolicy:debug_draw_duration_policy = external {}, ?Duration:float = external {}, ?FontScale:float = external {}, ?DrawDropShadow:logic = external {})<transacts>:void = external {}

    # log levels available for various log commands
    log_level<native><public> := enum:
        Debug
        Verbose
        Normal
        Warning
        Error

    # log_channel is the base class used to define log channels. When printing a message to a log, the log channel class name will be prefixed to the output message.
    log_channel<native><public> := class<abstract>:


    @predicts_compatible
    # log class to send messages to the default log
    log<native><public> := class:
        # Channel class name will be added as a prefix used when printing the message e.g. '[log_channel]: #Message
        Channel<native><public>:subtype(log_channel)

        # Sets the default log level of the displayed message. See log_level enum for more info on log levels. Defaults to log_level.Normal.
        DefaultLevel<native><predicts><public>:log_level = external {}

        @available {MinUploadedAtFNVersion := 4000}
        # Sets the current debug diagnostic display `Color` that will be applied to all future Print calls. By default, `Color` is `NamedColors.White`, Only used if Duration is greater than `0.0`.
        Color<native><epic_internal>:color = external {}

        @available {MinUploadedAtFNVersion := 4000}
        # If set to greater than 0.0, displays the log on the screen in debug environments.
        Duration<native><epic_internal>:float = external {}

        # Print `Message` using the given log level.
        (/UnrealEngine.com/Temporary/Diagnostics/log:)Print<public>(Message:string, ?Level:log_level = external {})<computes><predicts>:void = external {}

        # Print `Message` using the given log level.
        (/UnrealEngine.com/Temporary/Diagnostics/log:)Print<epic_internal>(Message:message, ?Level:log_level = external {})<reads>:void = external {}

        # Print `Message` diagnostic using the given log level.
        (/UnrealEngine.com/Temporary/Diagnostics/log:)Print<public>(Message:diagnostic, ?Level:log_level = external {})<computes>:void = external {}

        # Prints the current script call stack using the given log level.
        PrintCallStack<native><public>(?Level:log_level = external {})<computes>:void

# Module import path: /UnrealEngine.com/Temporary/Testing
Testing<public> := module:
    using {/UnrealEngine.com/Temporary/Diagnostics}
    # test result outcomes
    test_result<native><epic_internal> := enum:
        Passed
        Failed
        Skipped
        Blocked

    # test_reporter is a test result aggregator that writes test results to a log stream and can compile and print a summary of test results.
    test_reporter<native><epic_internal> := class:
        # The name of this `test_reporter`. Used when displaying results summary.
        Name<native><epic_internal>:string = external {}

        # Sets the default log level of the displayed message. See log_level enum for more info on log levels. Defaults to log_level.Normal.
        DefaultLevel<native><epic_internal>:log_level = external {}

        # Resets test results.
        Reset<native><epic_internal>():void

        # Logs `Message` to the `test_reporter` log stream. This allows users to add context for results to the summary.
        (/UnrealEngine.com/Temporary/Testing/test_reporter:)Log<native><epic_internal>(Message:string, ?Level:log_level = external {}):void

        # Report a test result of `Passed`. `Category` and `SubCategory` are used to calculate test result stats as part of printing the summary.
        ReportTestPassed<native><epic_internal>(Message:string, ?Category:string = external {}, ?SubCategory:string = external {}, ?StartTimeSec:float = external {}, ?DurationSec:float = external {}):void

        # Report a test result of `Failed`. `Category` and `SubCategory` are used to calculate test result stats as part of printing the summary.
        ReportTestFailed<native><epic_internal>(Message:string, ?Category:string = external {}, ?SubCategory:string = external {}, ?StartTimeSec:float = external {}, ?DurationSec:float = external {}):void

        # Report a test result of `Skipped`. `Category` and `SubCategory` are used to calculate test result stats as part of printing the summary.
        ReportTestSkipped<native><epic_internal>(Message:string, ?Category:string = external {}, ?SubCategory:string = external {}, ?StartTimeSec:float = external {}, ?DurationSec:float = external {}):void

        # Report a test result of `Blocked`. `Category` and `SubCategory` are used to calculate test result stats as part of printing the summary.
        ReportTestBlocked<native><epic_internal>(Message:string, ?Category:string = external {}, ?SubCategory:string = external {}, ?StartTimeSec:float = external {}, ?DurationSec:float = external {}):void

        # Report a test result of `Result`. `Category` and `SubCategory` are used to calculate test result stats as part of printing the summary.
        ReportTestResult<native><epic_internal>(Message:string, Result:test_result, ?Category:string = external {}, ?SubCategory:string = external {}, ?StartTimeSec:float = external {}, ?DurationSec:float = external {}):void

        # Prints a summary of test results to the log stream.
        PrintSummary<native><epic_internal>(?Level:log_level = external {}):void

        # Prints a json summary of test results to the log stream.
        PrintSummaryJson<native><epic_internal>():void

        # Returns a string of the test results summary.
        GetSummaryStrings<native><epic_internal>(?Level:log_level = external {}):[]string