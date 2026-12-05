# Verse path: /Verse.org/AgentGroup
using {/Verse.org/SceneGraph}
using {/Verse.org/Simulation}
using {/Verse.org/Native}
@available {MinUploadedAtFNVersion := 4000}
# Interface that defines a class as being usable as member info in an agent group
member_info_interface<native><public> := interface:


@available {MinUploadedAtFNVersion := 4000}
# Interface that defines a class as providing an agent group.
agent_group_interface<native><public>(member_info:subtype(member_info_interface)) := interface<unique>:
    (/Verse.org/AgentGroup/agent_group_interface:)AgentGroup_agent_group_interface_Variance<private>():tuple(member_info, member_info, member_info, member_info) = external {}

    # Get the members of this agent group with their member info
    GetMemberMap<native_callable><public>()<reads>:[agent]member_info

    # Signalled whenever an agent successfully joins this agent group. Passes in the agent that joined along with their member_info.
    AddMemberEvent<public>:listenable(tuple(agent, member_info))

    # Signalled whenever an agent successfully leaves this agent group. Passes in the agent that left along with their member_info.
    RemoveMemberEvent<public>:listenable(tuple(agent, member_info))

    # Signalled whenever the MemberInfo class is re-instantiated for a given agent. Passes in the agent that was updated along with their new member_info.
    MemberInfoChangeEvent<public>:listenable(tuple(agent, member_info))

@available {MinUploadedAtFNVersion := 4000}
# An agent group is defined as a set of agents that share a common ownership. This class stores agents and specific information about each member via the member_info type provided.
agent_group<native><public>(member_info:subtype(member_info_interface)) := class<unique>(agent_group_interface(member_info)):
    @available {MinUploadedAtFNVersion := 4210}
    (/Verse.org/AgentGroup/agent_group:)AgentGroup_agent_group_Variance_Inherited<private>():tuple(member_info, member_info, member_info, member_info) = external {}

    (/Verse.org/AgentGroup/agent_group:)AgentGroup_agent_group_Variance<private>(:member_info, :member_info, :member_info, :member_info, :member_info):tuple(member_info, member_info, member_info, member_info) = external {}

    var (/Verse.org/AgentGroup/agent_group:)AgentGroup_agent_group_VarVariance<private>:?tuple(member_info) = external {}

    var<private> MemberMap<native><epic_internal>:[agent]member_info = external {}

    # Get the members of this agent group with their member info
    GetMemberMap<override><native_callable>()<reads>:[agent]member_info = external {}

    # Adds `Agent` to this agent group with `MemberInfo`, and signals `AddMemberEvent`. If `Agent` is already a member, replaces its member info with `MemberInfo` and signals `MemberInfoChangeEvent`. Returns `void` if the add or replacement is successful, or an error if it fails.
    AddMember<public>(Agent:agent, MemberInfo:member_info)<transacts>:result(void, add_member_error) = external {}

    AddMemberInternal<final><native_callable><epic_internal>(Agent:agent, MemberInfo:member_info)<transacts>:result(void, add_member_error) = external {}

    # Attempt to remove the given agent from this agent group. This function returns a result that will either succeed or return an error.
    RemoveMember<public>(Agent:agent)<transacts>:result(void, remove_member_error) = external {}

    RemoveMemberInternal<final><native_callable><epic_internal>(Agent:agent)<transacts>:result(void, remove_member_error) = external {}

    # Signalled whenever an agent successfully joins this agent group. Passes in the agent that joined along with their member_info.
    AddMemberEvent<override><native><final>:listenable(tuple(agent, member_info)) = external {}

    # Signalled whenever an agent successfully leaves this agent group. Passes in the agent that left along with their member_info.
    RemoveMemberEvent<override><native><final>:listenable(tuple(agent, member_info)) = external {}

    # Signalled whenever the MemberInfo class is re-instantiated for a given agent. Passes in the agent that was updated along with their new member_info.
    MemberInfoChangeEvent<override><native><final>:listenable(tuple(agent, member_info)) = external {}

@available {MinUploadedAtFNVersion := 4000}
# Base class for all errors returned from agent_group.AddMember.
add_member_error<native><public> := class<computes>:


@available {MinUploadedAtFNVersion := 4000}
# Base class for all errors returned from agent_group.RemoveMember.
remove_member_error<native><public> := class<computes>:


@available {MinUploadedAtFNVersion := 4400}
# A collection of `agent_group_interface` implementors. Implement this to define a set of related teams. A team can belong to more than one collection.
team_collection<native><epic_internal> := interface<unique>:
    # The related `agent_group_interface` teams.
    var<protected> Teams<public>:[]agent_group_interface(member_info_interface)

    # Adds `Team` to this collection. Returns `void` if the add is successful, or an error if it fails, such as when `Team` is already in this collection.
    AddTeam<public>(Team:agent_group_interface(member_info_interface))<transacts>:result(void, team_collection_add_error)

    # Removes `Team` from this collection. Returns `void` if the remove is successful, or an error if it fails, such as when `Team` is not in this collection.
    RemoveTeam<public>(Team:agent_group_interface(member_info_interface))<transacts>:result(void, team_collection_remove_error)

    SignalableAddTeamEvent<final><epic_internal>:event(agent_group_interface(member_info_interface)) = external {}

    SignalableRemoveTeamEvent<final><epic_internal>:event(agent_group_interface(member_info_interface)) = external {}

    # Signals `AddTeamEvent` with `Team`. Implementers call this after `Team` is successfully added to this collection. Listeners are signalled when the calling transaction commits, so an add that is rolled back is never signalled.
    SignalAddTeamEvent<final><protected>(Team:agent_group_interface(member_info_interface))<transacts>:void = external {}

    # Signals `RemoveTeamEvent` with `Team`. Implementers call this after `Team` is successfully removed from this collection. Listeners are signalled when the calling transaction commits, so a remove that is rolled back is never signalled.
    SignalRemoveTeamEvent<final><protected>(Team:agent_group_interface(member_info_interface))<transacts>:void = external {}

    # Signalled whenever a team is successfully added to this collection. The event contains the team that was added.
    AddTeamEvent<final><public>:listenable(agent_group_interface(member_info_interface)) = external {}

    # Signalled whenever a team is successfully removed from this collection. The event contains the team that was removed.
    RemoveTeamEvent<final><public>:listenable(agent_group_interface(member_info_interface)) = external {}

    GetTeamsInternal<final><native_callable><epic_internal>()<reads>:[]agent_group_interface(member_info_interface) = external {}

@available {MinUploadedAtFNVersion := 4400}
SignalTeamEventInternal<native><epic_internal>(Event:event(agent_group_interface(member_info_interface)), Team:agent_group_interface(member_info_interface))<transacts>:void

@available {MinUploadedAtFNVersion := 4400}
# Returned by `team_collection.AddTeam` when a team could not be added to the collection.
team_collection_add_error<epic_internal> := class<computes>:


@available {MinUploadedAtFNVersion := 4400}
# Returned by `team_collection.RemoveTeam` when a team could not be removed from the collection.
team_collection_remove_error<epic_internal> := class<computes>:


@available {MinUploadedAtFNVersion := 4400}
# An event sent up the scene graph to find team collections. Each `team_collection` that receives the event replies with `Add`.
find_team_collection_event<epic_internal> := class(scene_event):
    # Team collections found by the event.
    var<private> TeamCollections<public>:[]team_collection = external {}

    # Adds `TeamCollection` to the event, unless it was already added, so each collection is listed once. Called by each entity that replies.
    Add<public>(TeamCollection:team_collection):void = external {}

@available {MinUploadedAtFNVersion := 4400}
# A team collection that lives on an entity.
team_collection_component<native><epic_internal> := class<final_super>(component, team_collection):
    var Teams<override>:[]agent_group_interface(member_info_interface) = external {}

    # Adds `Team` to this collection. Override to limit which teams the collection accepts, such as capping it at two teams.
    AddTeam<override>(Team:agent_group_interface(member_info_interface))<transacts>:result(void, team_collection_add_error) = external {}

    # Removes `Team` from this collection.
    RemoveTeam<override>(Team:agent_group_interface(member_info_interface))<transacts>:result(void, team_collection_remove_error) = external {}

    # Replies to `find_team_collection_event` by adding this collection. Does not consume the event, so collections higher in the hierarchy can also reply.
    OnReceive<override>(SceneEvent:scene_event):logic = external {}

@available {MinUploadedAtFNVersion := 4400}
# An event sent up the scene graph to find the teams that own this entity, directly or through its ancestors.
find_owning_teams_event<native><epic_internal> := class(scene_event):
    # Owning teams found by the event.
    var<private> OwningTeams<native><public>:[]agent_group_interface(member_info_interface) = external {}

    # Adds `Team` to the event, unless it was already added, so a team that owns more than one entity in the hierarchy is listed once. Called by each entity that replies.
    Add<public>(Team:agent_group_interface(member_info_interface)):void = external {}

@available {MinUploadedAtFNVersion := 4400}
# An event sent down the scene graph when an entity's owning team changes. Receivers should send `find_owning_teams_event` to get their current owning teams, which may be unchanged. Entities and components are not sent this event when they are added to the scene, so they should also send `find_owning_teams_event` then.
owning_team_changed_event<native><epic_internal> := class(scene_event):


@available {MinUploadedAtFNVersion := 4400}
# Tracks which teams an entity is owned by. Ownership is intended to be one-way, the `agent_group_interface` does not know the entities it owns. If a team needs to reference an entity, store the entity on the team itself.
team_ownership_component<native><epic_internal> := class<final_super>(component):
    OnAddedToSceneInternal<native><override>():void

    OnRemovingFromSceneInternal<native><override>():void

    # The teams this component's entity is owned by.
    var<protected> Teams<native><public>:[]agent_group_interface(member_info_interface) = external {}

    # Adds `Team` to this entity's owners. Returns `void` if the add is successful, or an error if it fails.
    AddTeam<public>(Team:agent_group_interface(member_info_interface))<transacts>:result(void, team_ownership_add_error) = external {}

    # Removes `Team` from this entity's owners. Returns `void` if the remove is successful, or an error if it fails.
    RemoveTeam<public>(Team:agent_group_interface(member_info_interface))<transacts>:result(void, team_ownership_remove_error) = external {}

    # Replies to `find_owning_teams_event` by adding this component's teams. Does not consume the event, so components higher in the hierarchy can also reply.
    OnReceive<override>(SceneEvent:scene_event):logic = external {}

@available {MinUploadedAtFNVersion := 4400}
# Returned by `team_ownership_component.AddTeam` when the entity could not be owned by a team.
team_ownership_add_error<epic_internal> := class<computes>:


@available {MinUploadedAtFNVersion := 4400}
# Returned by `team_ownership_component.RemoveTeam` when the entity's owning team could not be removed.
team_ownership_remove_error<epic_internal> := class<computes>:
