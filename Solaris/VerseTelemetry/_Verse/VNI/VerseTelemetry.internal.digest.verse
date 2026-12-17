# Verse path: /UnrealEngine.com/Telemetry
using {/Verse.org/Simulation}
using {/UnrealEngine.com/Temporary/Diagnostics}
telemetry_channel<native><epic_internal> := class(log_channel):


telemetry_scope<native><epic_internal> := class<final><computes>:
    Kind<native><public>:string

    Id<native><public>:string

PlayerScope<native><epic_internal>(Player:player)<computes>:telemetry_scope

GlobalScope<epic_internal>()<computes>:telemetry_scope = external {}

SessionScope<epic_internal>()<computes>:telemetry_scope = external {}

TeamScope<epic_internal>(TeamId:string)<computes>:telemetry_scope = external {}

GuildScope<epic_internal>(GuildId:string)<computes>:telemetry_scope = external {}

CustomScope<epic_internal>(Kind:string, Id:string)<computes>:telemetry_scope = external {}

telemetry_attribute_kind<native><epic_internal> := enum<open>:
    StringKind
    IntKind
    FloatKind

telemetry_attribute<native><epic_internal> := class<final><unique>:
    Key<native><public>:string

    Value<native><public>:string

    Kind<native><public>:telemetry_attribute_kind

MakeAttribute<epic_internal>(Key:string, Value:string)<transacts>:telemetry_attribute = external {}

MakeAttribute<epic_internal>(Key:string, Value:int)<transacts>:telemetry_attribute = external {}

MakeAttribute<epic_internal>(Key:string, Value:float)<transacts>:telemetry_attribute = external {}

telemetry_counter<native><epic_internal> := class<final><internal>:
    Channel<native><public>:subtype(telemetry_channel)

    Add<public>(Scope:telemetry_scope, Delta:int, ?Attributes:[]telemetry_attribute = external {})<computes><decides>:void = external {}

    Increment<public>(Scope:telemetry_scope, ?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

    Add<public>(Player:player, Delta:int, ?Attributes:[]telemetry_attribute = external {})<computes><decides>:void = external {}

    Increment<public>(Player:player, ?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

    AddGlobal<public>(Delta:int, ?Attributes:[]telemetry_attribute = external {})<computes><decides>:void = external {}

    IncrementGlobal<public>(?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

MakeTelemetryCounter<native><epic_internal>(Channel:subtype(telemetry_channel))<converges>:telemetry_counter

telemetry_updown_counter<native><epic_internal> := class<final><internal>:
    Channel<native><public>:subtype(telemetry_channel)

    Add<public>(Scope:telemetry_scope, Delta:int, ?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

    Add<public>(Player:player, Delta:int, ?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

    AddGlobal<public>(Delta:int, ?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

MakeTelemetryUpDownCounter<native><epic_internal>(Channel:subtype(telemetry_channel))<converges>:telemetry_updown_counter

telemetry_gauge<native><epic_internal> := class<final><internal>:
    Channel<native><public>:subtype(telemetry_channel)

    Record<public>(Scope:telemetry_scope, Value:float, ?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

    Record<public>(Player:player, Value:float, ?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

    RecordGlobal<public>(Value:float, ?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

MakeTelemetryGauge<native><epic_internal>(Channel:subtype(telemetry_channel))<converges>:telemetry_gauge

telemetry_histogram<native><epic_internal> := class<final><internal>:
    Channel<native><public>:subtype(telemetry_channel)

    Record<public>(Scope:telemetry_scope, Value:float, ?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

    Record<public>(Player:player, Value:float, ?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

    RecordGlobal<public>(Value:float, ?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

MakeTelemetryHistogram<native><epic_internal>(Channel:subtype(telemetry_channel))<converges>:telemetry_histogram

telemetry_event<native><epic_internal> := class<final><internal>:
    Channel<native><public>:subtype(telemetry_channel)

    Emit<public>(Scope:telemetry_scope, ?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

    Emit<public>(Player:player, ?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

    EmitGlobal<public>(?Attributes:[]telemetry_attribute = external {})<computes>:void = external {}

MakeTelemetryEvent<native><epic_internal>(Channel:subtype(telemetry_channel))<converges>:telemetry_event