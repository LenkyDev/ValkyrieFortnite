# Verse path: /Fortnite.com/Itemization
using {/Verse.org/Temporary/EpicGamesRestricted/Network}
using {/Verse.org/Assets}
using {/Verse.org/Presentation}
using {/Verse.org/Simulation}
using {/Verse.org/Native}
using {/Verse.org/SceneGraph}
using {/UnrealEngine.com/Itemization}
# `fort_inventory_component` is a shared class for all Fortnite inventories, with appropriate default UI and behavior. The HUD when using the BR Style Inventory Configuration will only be shown when using the default configuration. If new inventories are added you will need to create your own custom HUD using Verse UI.
fort_inventory_component<native><public> := class<epic_internal>(inventory_component):
    # Returns the total number of slots in this inventory.
    GetMaxSlots<native><public>()<decides><reads>:int

    @experimental
    # Returns the item in the specified slot, if there is one. NOTE: this function will only work consistently with custom (pure Verse) inventories *not* fort_inventory_weapon_hotbar_component
    GetItemInSlot<native><epic_internal>(Slot:int)<decides><reads>:item_component

    # Moves the item to a particular slot. If the item is not already in the inventory, AddItem is called on it. Swaps places with any item already in that slot.
    SetItemInSlot<native><epic_internal>(Item:entity, Slot:int)<transacts><decides>:void

    # Takes either a Melee or Ranged weapon item and reloads its initial ammount of ammo. Does not grant extra ammo
    ResetWeaponState<native><epic_internal>(Weapon:item_component)<transacts><decides>:void

# `fort_inventory_legacy_quickbar_component` is a shared class for all Fortnite inventories that rely on coupling to the legacy AFortQuickBars class.
fort_inventory_legacy_quickbar_component<native><epic_internal> := class(fort_inventory_component):


# `fort_br_inventory_legacy_quickbar_component` is a shared class for FNBR inventories that rely on coupling to the legacy AFortQuickBars class.
fort_br_inventory_legacy_quickbar_component<native><epic_internal> := class<abstract>(fort_inventory_legacy_quickbar_component):


# `fort_br_inventory_weapon_hotbar_component` is the FNBR inventory for Fortnite weapons and gadgets.
fort_br_inventory_weapon_hotbar_component<native><epic_internal> := class(fort_br_inventory_legacy_quickbar_component):


# `fort_inventory_weapon_hotbar_component` is the UEFN inventory for Fortnite weapons and gadgets. N.B. This inventory has the lowest priority and Items that do not have the WorldItem category will only be added to it if there is no space in any other valid inventory.
fort_inventory_weapon_hotbar_component<native><public> := class<final>(fort_br_inventory_weapon_hotbar_component):
    # Returns the item currently selected, if there is one.
    GetEquippedItem<native><epic_internal>()<decides><reads>:item_component

    # Succeeds if the inventory has infinite consumables.
    HasInfiniteConsumables<native><epic_internal>()<decides><reads>:void

    # Sets the total number of slots.
    SetMaxSlots<native><public>(InNumSlots:int):void

    # Called when the inventory owner's team changes.
    TeamChangedEvent<native><final><epic_internal>:listenable(tuple()) = external {}

    # Called when the inventory owner's class changes.
    ClassChangedEvent<native><final><epic_internal>:listenable(tuple()) = external {}

@experimental
# `fort_npc_inventory_weapon_component` is the NPC inventory for Fortnite weapons and gadgets.
fort_npc_inventory_weapon_component<native><epic_internal> := class<final>(fort_inventory_component):
    # Returns the item currently selected, if there is one.
    GetEquippedItem<native><epic_internal>()<decides><reads>:item_component

    @available {MinUploadedAtFNVersion := 4000}
    OnReceive<override>(Event:scene_event):logic = external {}

# `fort_br_inventory_build_hotbar_component` is the FNBR inventory for Fortnite build tools.
fort_br_inventory_build_hotbar_component<native><epic_internal> := class(fort_br_inventory_legacy_quickbar_component):


# `fort_inventory_build_hotbar_component` is the UEFN inventory for Fortnite build tools.
fort_inventory_build_hotbar_component<native><public> := class<final>(fort_br_inventory_build_hotbar_component):
    # Returns the item currently selected, if there is one.
    GetEquippedItem<native><epic_internal>()<decides><reads>:item_component

# `fort_br_inventory_harvest_tool_component` is the FNBR inventory for the Fortnite harvest tool.
fort_br_inventory_harvest_tool_component<native><epic_internal> := class(fort_br_inventory_legacy_quickbar_component):


# `fort_inventory_harvest_tool_component` is the UEFN inventory for the Fortnite harvest tool.
fort_inventory_harvest_tool_component<native><public> := class<final>(fort_br_inventory_harvest_tool_component):
    # Returns the item currently selected, if there is one.
    GetEquippedItem<native><epic_internal>()<decides><reads>:item_component

# `fort_br_inventory_trap_component` is the FNBR inventory for the Fortnite trap slot.
fort_br_inventory_trap_component<native><epic_internal> := class(fort_br_inventory_legacy_quickbar_component):


# `fort_inventory_trap_component` is the UEFN inventory for the Fortnite trap slot.
fort_inventory_trap_component<native><public> := class<final>(fort_br_inventory_trap_component):


# `fort_inventory_collectible_component` is the inventory for Fortnite collectibles.
fort_inventory_collectibles_component<native><epic_internal> := class<final>(fort_inventory_component):


# `fort_radcow_inventory_weapon_hotbar_component` is the RadCow weapons/gadgets hotbar. Extractables (sprites and relics) are carried in it without consuming inventory capacity, so weapon slots and sprites do not compete for the same space.
fort_radcow_inventory_weapon_hotbar_component<native><epic_internal> := class<final>(fort_br_inventory_weapon_hotbar_component):


# `fort_inventory_resources_component` is the inventory for Fortnite resources.
fort_inventory_resources_component<native><public> := class<final>(fort_inventory_component):


# `fort_inventory_ammo_component` is the inventory for Fortnite ammo.
fort_inventory_ammo_component<native><public> := class<final>(fort_inventory_component):


# `fort_inventory_currencies_component` is the inventory for Fortnite currencies.
fort_inventory_currencies_component<native><public> := class<final>(fort_inventory_component):


@experimental
# `fort_inventory_edit_modecomponent` is the inventory for Fortnite edit mode items.
fort_inventory_edit_mode_component<native><epic_internal> := class<final>(fort_inventory_component):


hidden_item_category<epic_internal> := class<allocates>(item_category):


# Module import path: /Fortnite.com/Itemization/FortniteItemCategories
FortniteItemCategories<public> := module:
    using {/UnrealEngine.com/Itemization}
    WorldItem<public>:item_category = external {}

    Currency<public>:item_category = external {}

    Collectible<epic_internal>:item_category = external {}

    Trap<public>:item_category = external {}

    Ammo<public>:item_category = external {}

    Resource<public>:item_category = external {}

    @experimental
    BuildingPiece<epic_internal>:item_category = external {}

    @experimental
    EditTool<epic_internal>:item_category = external {}

    @experimental
    WeaponHarvest<epic_internal>:item_category = external {}

    WeaponMelee<public>:item_category = external {}

    WeaponRanged<public>:item_category = external {}

@hide_in_editor
fort_item_definition_entity_base<native><epic_internal> := class<concrete>(entity):
    ExpandItemComponents<native><epic_internal>()<converges>:void

@hide_in_editor
fort_item_definition_entity<native><epic_internal> := class<concrete>(fort_item_definition_entity_base):
    @field("Components")
    @available {MinUploadedAtFNVersion := 4000}
    ItemComponent<native><epic_internal>:item_component = external {}

    @field("Components")
    @available {MinUploadedAtFNVersion := 4020}
    IconComponent<native><epic_internal>:?icon_component = external {}

    @field("Components")
    @available {MinUploadedAtFNVersion := 4020}
    RarityComponent<native><epic_internal>:?rarity_component = external {}

    @field("Components")
    @available {MinUploadedAtFNVersion := 4020}
    StackableComponent<native><epic_internal>:?basic_stackable_component = external {}

    @field("Components")
    @available {MinUploadedAtFNVersion := 4210}
    DescriptionComponent<native><epic_internal>:?description_component = external {}

@hide_in_editor
@predicts_compatible
proxy_table<native><epic_internal> := class<unique><final><epic_internal>(asset):


@hide_in_editor
# Owner poses let an item affect their owner's default animation stance. 
#  For example, to make a character hold an item like a torch, or a 2-handed weapon.
fort_character_pose_modifier<native><public> := class<abstract><epic_internal>:
    @validator_ignore_access_specifiers
    ProxyTable<native><epic_internal>:proxy_table

fort_character_pose_modifier_fire_torch<public> := class<final><concrete>(fort_character_pose_modifier):
    ProxyTable<override>:proxy_table = external {}

fort_character_pose_modifier_consumable_small<public> := class<final><concrete>(fort_character_pose_modifier):
    ProxyTable<override>:proxy_table = external {}

fort_character_pose_modifier_consumable_large<public> := class<final><concrete>(fort_character_pose_modifier):
    ProxyTable<override>:proxy_table = external {}

fort_character_pose_modifier_flashlight<public> := class<final><concrete>(fort_character_pose_modifier):
    ProxyTable<override>:proxy_table = external {}

fort_character_pose_modifier_map<public> := class<final><concrete>(fort_character_pose_modifier):
    ProxyTable<override>:proxy_table = external {}

@replicatable
@import_as("/Script/ItemizationRuntime.FFortItemOwnerPoseModifierComponentData")
fort_item_owner_pose_modifier_component_data<native><epic_internal> := struct<concrete>:


fort_item_owner_pose_modifier_component<native><public> := class<final><epic_internal>(item_owner_pose_modifier_component):
    OnAddedToScene<native><override>():void

    OnRemovingFromScene<native><override>():void

    OnRemovingFromSceneInternal<native><override>():void

    @editable
    # Animation layer to apply when this item is equipped. This can be unset if the item doesn't need custom animation logic for its owner.
    var<private> EquippedPose<native><public>:?fort_character_pose_modifier = external {}

    SetEquippedPose<native><public>(InPose:?fort_character_pose_modifier):void

    @transient
    @replicated("RepNotify")
    var ComponentData<native><epic_internal>:fort_item_owner_pose_modifier_component_data = external {}

    OnRep_ComponentData<native><epic_internal>():void

@available {MinUploadedAtFNVersion := 4040}
@class_and_subclass_group_names("item")
# Place this component onto an entity to allow it to be added to an agent inventory on interaction. The owning entity should have an item_component and a mesh_component. This component expects the interacting agent to have a subentity with an inventory_component.
fort_item_pickup_interactable_component<native><public> := class(basic_interactable_component):
    OnAddedToScene<override>():void = external {}

    OnRemovingFromScene<override>():void = external {}

    Enable<override>():void = external {}

    Disable<override>():void = external {}

    CanInteract<native><override>(Agent:agent)<decides><reads>:void

    EnableItemInteraction<protected>():void = external {}

    DisableItemInteraction<protected>():void = external {}

    OnInteractionSucceeded<protected>(Agent:agent):void = external {}

    GetInteractorInventory<public>(Agent:agent)<transacts><decides>:inventory_component = external {}

    CancelInteractionSubscription<epic_internal>():void = external {}

@available {MinUploadedAtFNVersion := 4000}
# Module import path: /Fortnite.com/Itemization/FortniteRarities
FortniteRarities<public> := module:
    using {/Verse.org/SceneGraph}
    Common<public>:rarity = external {}

    Uncommon<public>:rarity = external {}

    Rare<public>:rarity = external {}

    Epic<public>:rarity = external {}

    Legendary<public>:rarity = external {}

    Mythic<public>:rarity = external {}

    Exotic<public>:rarity = external {}

    @experimental
    Impossible<epic_internal>:rarity = external {}

@class_and_subclass_group_names("item")
@experimental
@hide_in_editor
item_attributes_component<native><epic_internal> := class<final><final_super>(component):
    # Succeeds if the item entity is a consumable.
    IsItemConsumable<native><public>()<decides><reads>:void

    GetCurrentDurability<native><public>()<reads>:float

    SetCurrentDurability<native><public>(NewDurability:float):void

    GetMaxDurability<native><public>()<reads>:float

    SetMaxDurability<native><public>(NewMaxDurability:float):void

    GetDurabilityPercent<native><public>()<reads>:float

    GetReserveEnergyPercent<native><public>()<reads>:float

    GetCurrentChargesValue<native><public>()<reads>:int

    GetCurrentAmmoValue<native><public>()<reads>:int

    GetCurrentMagazineValue<native><public>()<reads>:int

    ShowMagazineAsPercentage<native><public>()<reads>:logic

    GetAmmoIcon<native><public>()<decides><reads>:texture

    GetCurrentReserveAmmoValue<native><public>()<reads>:int

    # Called when the time changes from 0 to the reload time, then every frame with the updated time until it reaches 0, or when the reload is canceled and the time is set to 0 early.
    ReloadTimeChangedEvent<native><final><epic_internal>:listenable(float) = external {}