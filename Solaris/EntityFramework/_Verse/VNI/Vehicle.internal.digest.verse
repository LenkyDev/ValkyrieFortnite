# Verse path: /UnrealEngine.com/Vehicles
using {/Verse.org/SceneGraph}
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4400}
# Empty intermediate base for ground vehicles that 'drive' on wheels (e.g. car, motorcycle).
driving_vehicle_component<native><epic_internal> := class(vehicle_component):


@available {MinUploadedAtFNVersion := 4400}
# the component that makes an entity a vehicle
vehicle_component<native><epic_internal> := class<final_super>(component):
    OnBeginSimulation<native><override>():void

    OnEndSimulation<native><override>():void

    OnAddedToScene<native><override>():void

    OnRemovingFromScene<native><override>():void

@available {MinUploadedAtFNVersion := 4400}
# Empty base class for vehicle suspension components. Derive from this instead of component directly
#  so that code can GetComponent[vehicle_suspension_component] to find any suspension component
#  regardless of its concrete type.
vehicle_suspension_component<native><epic_internal> := class<final_super>(component):


@available {MinUploadedAtFNVersion := 4400}
wheel_position<native><epic_internal> := enum:
    FrontLeft
    FrontRight
    RearLeft
    RearRight
    Front
    Rear

@available {MinUploadedAtFNVersion := 4400}
# Empty base class for vehicle wheel components. Derive from this instead of component directly so
#  that code can GetComponent[vehicle_wheel_component] to find any wheel component regardless of its
#  concrete type.
vehicle_wheel_component<native><epic_internal> := class<abstract><final_super>(component):
