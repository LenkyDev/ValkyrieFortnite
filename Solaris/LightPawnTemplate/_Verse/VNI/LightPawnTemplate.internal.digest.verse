# Verse path: /Fortnite.com/Characters
using {/Verse.org/Simulation}
using {/Fortnite.com/AI}
using {/Verse.org/SceneGraph}
# The entity prefab for a participant bot that runs on the light pawn
light_pawn_bot_template<native><epic_internal> := class<concrete>(entity):
    @field("Components")
    NPCComponent<native><epic_internal>:fort_npc_component = external {}