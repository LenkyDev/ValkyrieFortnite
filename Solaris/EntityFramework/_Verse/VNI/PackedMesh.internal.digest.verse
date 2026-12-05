# Verse path: /Verse.org
# Module import path: /Verse.org/Assets
Assets<public> := module:
    using {/Verse.org/Native}
    @available {MinUploadedAtFNVersion := 4400}
    @predicts_compatible
    # A baked set of static mesh instances rendered and collided as a unit by a `mesh_component`.
    packed_mesh<native><epic_internal> := class<computes><final><epic_internal>(mesh):
