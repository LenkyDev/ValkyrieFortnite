# Copyright Epic Games, Inc. All Rights Reserved.
"""Editor start-up script: registers the Scene Graph agent skills."""

import unreal

# EntityFramework does not depend on the ToolsetRegistry plugin, so its skills register only where that plugin is enabled.
if hasattr(unreal, 'AgentSkill'):
    from scene_graph_skills import scene_graph_authoring  # noqa: F401 -- importing registers its @agent_skill class
