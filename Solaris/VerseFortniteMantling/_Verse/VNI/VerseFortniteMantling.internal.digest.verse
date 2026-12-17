# Verse path: /Fortnite.com/Mantling
using {/Verse.org/Temporary/EpicGamesRestricted/Network}
using {/Verse.org/Simulation}
using {/Verse.org/SceneGraph}
@experimental
# Controls whether characters can mantle (clamber) onto the entity it is added to, and onto that entity's descendants.
# Entities are mantleable by default, so adding this component opts the entity out unless `CanMantle` is set to true.
# The component closest to the entity being mantled decides, so a parent entity can govern all of its children.
fort_mantleable_component<native><epic_internal> := class<final_super><final>(component):
    @editable
    @tool_tip("Whether characters are allowed to mantle onto this entity and its descendants.")
    @display_priority("1")
    @replicated("")
    # Whether characters are allowed to mantle onto this entity and its descendants.
    var CanMantle<native><public>:logic = external {}