# Verse path: /Verse.org/SceneGraph
# Where the entity transform sits relative to the actor mirrored by a transform_component_bridge.
transform_bridge_origin<native><epic_internal> := enum:
    # The entity transform matches the actor transform; for a pawn, the middle of its capsule.
    Center
    # The entity transform sits at the bottom of the actor's collision; for a pawn, the bottom of its capsule.
    Ground

# Implemented by entities to select the origin mirrored by a transform_component_bridge. If the entity doesn't select an origin, the world's default origin for the actor is used. The selection is read when the bridge binds and when its capsule is resized.
transform_bridge_offset_interface<native><epic_internal> := interface:
    # Returns where the entity transform sits relative to the actor, or false to leave the origin unspecified.
    GetTransformOrigin<native_callable><protected>()<reads>:?transform_bridge_origin