# Verse path: /Verse.org/Verse
using {/Verse.org/Simulation}
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4410}
@experimental
# Defines the positional semantics of a time value passed to `timer.MakeSecondsEvent` or `timer.MakeIntervalEvent`. Positive values defined from the start or the end of the timer always lie inside its range regardless of Start/End ordering, and move relative to `StartSeconds` or `EndSeconds` if they change while the timer is playing.
timer_event_anchor<public> := enum:
    # An absolute, constant value. For instance, in a timer that runs from 10.0 -> 20.0, a value of 15.0 is half way.
    Absolute
    # Defines a number of seconds into the timer's range from its `StartSeconds` toward `EndSeconds`.
    # The value moves with `StartSeconds` if `StartSeconds` is changed.
    # For example, a value of 5.0 on a timer that runs from 20.0 -> 0.0 will be hit after the first 5 seconds, with a timer.GetSeconds() value of 15.0
    FromTimerStart
    # Defines a number of seconds into the timer's range from its `EndSeconds` toward `StartSeconds`.
    # The value moves with `StartSeconds` if `StartSeconds` is changed.
    # For example, a value of 5.0 on a timer that runs from 20.0 -> 0.0 will be hit after the first 5 seconds, with a timer.GetSeconds() value of 15.0
    FromTimerEnd

@available {MinUploadedAtFNVersion := 4410}
@experimental
# Represents an event that is created through either `timer.MakeSecondsEvent` or `timer.MakeIntervalEvent`, to be triggered when the requisite time is reached.Such events provide the precise time of the timer (synchronized with `timer.GetSeconds()` at the point of `Signal`), and are both `cancelable` and `listenable`.
# Cancelling stops further signals. Events remain registered with a timer until canceled, even after a timer is stopped.
timer_event<public> := class<abstract><internal>(cancelable, event(float)):
    # Stop this event from being signaled any more.
    Cancel<override>()<transacts>:void = external {}

@available {MinUploadedAtFNVersion := 4300}
@experimental
# A `playable` timer whose seconds advance from `StartSeconds` toward `EndSeconds`, driven by a `ReferenceClock`, and scaled by `PlayRate`.
# Example usage:
#   `TenSecondCountdown := timer{ ReferenceClock:= SecondsSinceEpochClock, StartSeconds := 10.0, EndSeconds := 0.0 }`
#   `OneMinuteTimer := timer{ ReferenceClock:= SecondsSinceEpochClock, EndSeconds := 60.0 }
timer<public> := class(clock, playable):
    @editable
    # The clock from which to derive this timer's seconds.
    ReferenceClock<public>:clock

    @editable
    # A scaler applied to each delta-time of the reference clock, each time this timer updates.
    # For example, 0.5 plays at half speed. 2.0 plays at double speed.
    # A positive `PlayRate` progresses the timer toward `EndSeconds`.
    # A negative `PlayRate` progresses the timer away from `EndSeconds`.
    # `Inf` causes the timer to stop at `EndSeconds`.
    # `-Inf` causes the timer to run indefinitely with a `GetSeconds()` of either `-Inf` (when `EndSeconds >= StartSeconds`), or `Inf` (when `EndSeconds < StartSeconds`).
    # `NaN` will yield no valid updates until set to a number again. If set to a number after being `NaN`, the timer will resume as if it were paused while it was `NaN`.
    var PlayRate<public>:float = external {}

    @editable
    # The initial, or starting time this timer should start at.
    # The timer does not stop when the clock's `GetSeconds` eclipses this value.
    # A negative value is supported.
    # `Inf` will update, but will never progress unless explicitly changed to a finite time.
    # `NaN` will yield no valid updates until set to a number again. If set to a number after being `NaN`, the timer will resume as if it were paused while it was `NaN`.
    var StartSeconds<public>:float = external {}

    @editable
    # When the timer's `GetSeconds()` eclipses this value, the timer stops.
    # A negative value is supported.
    # A timer with a non-finite value (`Inf` or `-Inf`) cannot be completed naturally.
    # `NaN` will yield no valid updates until set to a number again. If set to a number after being `NaN`, the timer will resume as if it were paused while it was `NaN`.
    var EndSeconds<public>:float = external {}

    # Sets the timer's position.
    SetSeconds<public>(NewSeconds:float):void = external {}

    @available {MinUploadedAtFNVersion := 4410}
    @experimental
    # Makes a new event that is signaled when this timer passes `Time`, with `GetSeconds()` exactly `Time` while it is signaled. Such events can be signalled multiple times if the timer is restarted, or a `SetSeconds` call puts the time back again. Events are Signaled regardless of timer direction. `SetSeconds` skips the events it jumps over, and signals the time it lands on at the next update.
    MakeSecondsEvent<public>(Time:float)<transacts>:timer_event = external {}

    @available {MinUploadedAtFNVersion := 4410}
    @experimental
    # See `MakeSecondsEvent`, but this overload allows the time to be anchored to the timer's start or end seconds. When anchored, `Time` becomes relative to the anchor and will move dynamically with it if the anchor changes. Positive values for `Time` will define an offset into the timer's range regardless of timer direction or anchor.For example: MakeSecondsEvent(5.0, timer_event_anchor.FromTimerStart) makes an event that will always Signal after the first 5 seconds, even for a timer of `{StartSeconds:=60.0, EndSeconds:=0.0}
    MakeSecondsEvent<public>(Time:float, Anchor:timer_event_anchor)<transacts>:timer_event = external {}

    @available {MinUploadedAtFNVersion := 4410}
    @experimental
    # Makes a new event that is signaled at a regular `Interval` seconds interval, starting at `BeginTime` and ending at `EndTime`. This timer's `GetSeconds()` will report precisely when the event is signaled.
    # `BeginTime` and `EndTime` are measured from their respective anchors, where positive values define an offset into the timer's range (the same as `MakeSecondsEvent`). If `EndTime` < `BeginTime`, the interval is defined starting at `BeginTime` the backwards every `Interval` seconds until `EndTime`. If `BeginTime` is infinite the times are instead the multiples of `Interval`, around 0.0. For example, an interval for the last 3 seconds of any timer, use:   MakeIntervalEvent(?Interval:=1.0,
    #     ?BeginTime:=3.0, ?BeginAnchor:=timer_event_anchor.FromTimerEnd,
    #     ?EndTime:=0.0, ?EndAnchor:=timer_event_anchor.FromTimerEnd)
    # Nothing is signaled if `Interval` is negative or infinite, or if any parameter is NaN.
    MakeIntervalEvent<public>(?Interval:float, ?BeginTime:float = external {}, ?BeginAnchor:timer_event_anchor = external {}, ?EndTime:float = external {}, ?EndAnchor:timer_event_anchor = external {})<transacts>:timer_event = external {}

    # Returns the current position of the timer.
    # If the timer is stopped or has never played, the value is `StartSeconds`.
    GetSeconds<override><final>()<reads>:float = external {}

    @available {MinUploadedAtFNVersion := 4410}
    # Returns the number of seconds remaining before this timer reaches EndSeconds, accounting for play direction but not PlayRate.If GetSeconds() is beyond EndSeconds in the direction of (StartSeconds -> EndSeconds), a negative value will be returned.
    GetRemainingSeconds<final><public>()<reads>:float = external {}

    # Begin updating from the starting state. Subsequent calls to `Play()` will restart.
    Play<override>():void = external {}

    # Pause updating. Calling `Pause()` when `IsPaused = true` does nothing.
    Pause<override>():void = external {}

    # Resume updating. Calling `Resume()` when `IsPaused = false` does nothing.
    Resume<override>():void = external {}

    # Pause, and reset to the initial state.
    # Passes the `Explicit` reason to the `StopEvent`.
    # Does nothing if `not IsPlaying`.
    Stop<override>():void = external {}