global function TF1Haven_CTFInit

void function TF1Haven_CTFInit()
{
    if (GetMapName() != "mp_tf1_haven" || GameRules_GetGameMode() != "ctf")
        return

    AddCallback_EntitiesDidLoad(TF1Haven_KeepOneFlagPerTeam)
}

void function TF1Haven_KeepOneFlagPerTeam()
{
    // Haven's source compiles an extra IMC flag marker along with the two bases.
    entity extra = GetEnt("info_spawnpoint_flag_3")
    if (IsValid(extra))
        extra.Destroy()
}
