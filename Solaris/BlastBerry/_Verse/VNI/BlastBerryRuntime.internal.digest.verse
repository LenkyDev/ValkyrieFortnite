# Verse path: /Fortnite.com
# Module import path: /Fortnite.com/Blastberry
Blastberry<public> := module:
    # Module import path: /Fortnite.com/Blastberry/Respawn
    Respawn<public> := module:
        using {/Fortnite.com/Playspaces}
        using {/Verse.org/Native}
        using {/Verse.org/SpatialMath}
        using {/Verse.org/Simulation}
        using {/Fortnite.com/FortSafeZone}
        team_translation_group<epic_internal> := class:
            SafeZone<epic_internal>:fort_storm_safe_zone

            var Agents<public>:[]agent = external {}

            var CachedGroupWeight<public>:?int = external {}

            InRangeOfGroup<public>(InAgent:agent, RangeSq:float)<transacts>:logic = external {}

            GetAverageTranslation<public>()<transacts><decides>:(/Verse.org/SpatialMath:)vector3 = external {}

            InSafeZone<public>(SafeZoneCenter:(/Verse.org/SpatialMath:)vector3, SafeZoneRadius:float)<transacts>:logic = external {}

            GetGroupWeight<public>()<transacts>:int = external {}

            ResetCachedData<public>()<transacts>:void = external {}

        respawn_information<native><public> := struct<epic_internal>:
            SpawnLocation<public>:(/Verse.org/SpatialMath:)vector3

            DeathLocation<public>:(/Verse.org/SpatialMath:)vector3

        @import_as("/Script/BlastBerryRuntime.UBlastBerryVerseRespawnLogic")
        blastberry_respawn_logic_base<native><epic_internal> := class<abstract>:


        blastberry_respawn_logic<native><epic_internal> := class<concrete><epic_internal>(blastberry_respawn_logic_base):
            Initialize<native_callable><epic_internal>(InPlayspace:fort_playspace):void = external {}

            PlayerRespawned<native_callable><epic_internal>(RespawnedAgent:agent):void = external {}

            EQSQueryCompleted<native_callable><epic_internal>(ResultAgent:agent, ResultLoc:(/Verse.org/SpatialMath:)vector3):(/Verse.org/SpatialMath:)vector3 = external {}

            RunSoloEQSQuery<native><epic_internal>(RespawningAgent:agent, SpawnLocation:(/Verse.org/SpatialMath:)vector3, SafeZoneRadius:float, SafeZoneCenter:(/Verse.org/SpatialMath:)vector3):void

            CalculateRespawnLocation<native_callable><epic_internal>(RespawningAgent:agent, WholeTeamDead:logic, DebugRandRange:float, DebugRandAngle:float):(/Verse.org/SpatialMath:)transform = external {}

        (InAgent:agent).GetTimeRemainingForRespawn<native><epic_internal>()<transacts><decides>:float

        (InAgent:agent).GetDeathLocation<native><epic_internal>()<transacts><decides>:(/Verse.org/SpatialMath:)transform