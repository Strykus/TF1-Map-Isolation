global function TF1Port_mp_tf1_harmony_mines_Init
global function TF1Port_mp_tf1_harmony_mines_Shutdown

struct
{
    bool active = false
    float sky
    entity pauseLight
} file

void function TF1Port_mp_tf1_harmony_mines_Init()
{
    if ( GetMapName() != "mp_tf1_harmony_mines" )
        return
    file.sky = GetConVarFloat( "mat_sky_scale" )
    SetConVarFloat( "mat_sky_scale", 1.0 )
    file.active = true
    thread DigSite_LightPauseScene()
}

void function DigSite_LightPauseScene()
{
    while ( file.active && !clGlobal.initializedMenuModels )
        wait 0.1
    if ( !file.active )
        return
    entity body = GetMenuPilotBody()
    entity scene = GetEntByScriptName( "menu_scene_ref" )
    if ( !IsValid( body ) || !IsValid( scene ) )
        return
    vector angles = scene.GetAngles()
    vector pos = body.GetOrigin() + AnglesToForward( angles ) * 85 + AnglesToRight( angles ) * 45 + <0,0,75>
    file.pauseLight = CreateClientSideDynamicLight( pos, <0,0,0>, <0.95,0.90,0.85>, 450.0 )
}

void function TF1Port_mp_tf1_harmony_mines_Shutdown()
{
    if ( !file.active )
        return
    file.active = false
    if ( IsValid( file.pauseLight ) )
        file.pauseLight.Destroy()
    SetConVarFloat( "mat_sky_scale", file.sky )
}
