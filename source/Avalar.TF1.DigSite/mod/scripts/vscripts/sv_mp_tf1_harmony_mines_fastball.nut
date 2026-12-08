untyped
global function TF1HarmonyFastball_Init

void function TF1HarmonyFastball_Init()
{
 if ( GetMapName() != "mp_tf1_harmony_mines" || GameRules_GetGameMode() != "fastball" )
  return

 ClassicMP_SetShouldTryIntroAndEpilogueWithoutClassicMP( true )
 FastballAddPanelSpawnsForLevel( GetMapName(), [ < -2368, 912, 224 >, < 0, 90, 0 >, < -1936, -1944, 528 >, < 0, -45, 0 >, < -1888, -4064, 192 >, < 0, 0, 0 > ] )
 FastballAddBuddySpawnForLevel( GetMapName(), TEAM_IMC, < -4624.28, -3047.42, 152.565 >, < -2.1267, 43.6687, 1.43969 > )
 FastballAddBuddySpawnForLevel( GetMapName(), TEAM_MILITIA, < 1897.93, 2291.1, 224 >, < -0, -140.322, 0 > )
 AddCallback_EntitiesDidLoad( TF1HarmonyFastball_EntitiesLoaded )
}

void function TF1HarmonyFastball_EntitiesLoaded()
{
 int count = 0
 foreach ( entity panel in GetEntArrayByClass_Expensive( "prop_control_panel" ) )
 {
  if ( !( "panelId" in panel.s ) )
  {
   panel.Destroy()
   continue
  }
  count++
  printt( "TF1_HARMONY_FASTBALL_PANEL", panel.s.panelId, panel.GetOrigin() )
 }
 printt( "TF1_HARMONY_FASTBALL_PANELS_READY", count )
}
