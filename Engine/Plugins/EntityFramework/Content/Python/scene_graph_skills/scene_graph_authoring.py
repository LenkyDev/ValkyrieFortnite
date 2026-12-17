# Copyright Epic Games, Inc. All Rights Reserved.

import unreal
from toolset_registry.agent_skill import agent_skill

_INSTRUCTIONS = """\
## When Scene Graph is off
Build without it and tell the user that Scene Graph is off for this content. Do not turn the setting on for them.

## Putting an asset in the Scene Graph
An asset enters the Scene Graph through the component class Verse generates for it, named after the asset. Attach that
class, not the base component class it derives from, which has no asset. The Scene Graph tools list which kinds of asset
get one, which must be converted first, and why one can still be missing.

The class exists only once the asset does and the project's Verse has been built since. When it is missing, create the
asset, build Verse and look again before concluding that the Scene Graph cannot do it.

## Component properties
Read and write a component's properties with the editor's generic object property tools on the component, not with the
Scene Graph tools.

## Prefabs
Edits to a prefab's contents change the prefab asset. Its placed instances pick them up only once the prefab is
recompiled, so recompile after the last edit.
"""


@agent_skill
class SceneGraphAuthoringSkill(unreal.AgentSkill):
    """Building with Verse Scene Graph entities, components and prefabs rather than actors: putting a mesh, sound or
    other asset in the scene, or editing a prefab and its placed instances."""

    instructions = _INSTRUCTIONS
