global function TF1Port_mp_tf1_harmony_mines_ServerInit
void function TF1Port_mp_tf1_harmony_mines_ServerInit()
{
 if(GetMapName()!="mp_tf1_harmony_mines")return
 if(IsFFAGame()||["ffa","tffa","lts","wlts","speedball","ttdm","fastball","chamber","hidden","sns","gg","inf","kr","hs"].contains(GAMETYPE))
 {
  ClassicMP_SetLevelIntro(ClassicMP_DefaultNoIntro_Setup,ClassicMP_DefaultNoIntro_GetLength())
  ClassicMP_ForceDisableEpilogue(true)
 }
 // Team pilot modes inherit the stock ClassicMP intro and epilogue.
 AddCallback_EntitiesDidLoad(TF1HarmonyMines_Excavator)
 TF1Port_mp_tf1_harmony_mines_Visuals_Init()
 AddCallback_EntitiesDidLoad(TF1Port_mp_tf1_harmony_mines_TitanLanding)
}

void function TF1Port_mp_tf1_harmony_mines_TitanLanding()
{
 if(!Flag("FlightPath_TitanDrop"))return
 FlightPath flight=GetAnalysisForModel(GetFlightPathModel("fp_titan_model"),HOTDROP_TURBO_ANIM)
 int first=GetAnalysisDataIndex(flight)
 int nodes=GetNodeCount()
 for(int node=0;node<nodes;node++)
  for(int yaw=0;yaw<ANALYSIS_STEPS;yaw++)
   SetNodeScriptData_Boolean(node,first+yaw,false)
 if(first!=16)throw "Unsupported generated Titan flight-analysis layout"
 string settings=""
 foreach(string candidate in GetAllowedPlayerTitanSettings())
 {
  if(!ModelIsPrecached(GetPlayerSettingsAssetForClassName(candidate,"bodymodel")))continue
  settings=candidate
  break
 }
 if(settings=="")throw "No precached Titan for collision analysis"
 entity probe=CreateNPCTitanFromSettings(settings,TEAM_IMC,<0,0,0>,<0,0,0>)
 level.ainTestTitan <- probe
 int accepted=0
 int headings=0
 for(int node=0;node<nodes;node++)
 {
  // Replacement-Titan fallback uses the raw node, not the adjusted analysis origin.
  if(!TitanTestDropPoint(GetNodePos(node),flight))continue
  int passed=NodeAnalysis(flight,node,<0,0,0>)
  if(passed>0)accepted++
  headings+=passed
 }
 probe.Destroy()
 printt("TF1_TITAN_LANDING_REBUILT","mp_tf1_harmony_mines",nodes,accepted,headings,first)
 if(accepted==0)throw "No collision-safe Titan landing nodes"
}

void function TF1Port_mp_tf1_harmony_mines_Visuals_Init()
{
 PrecacheModel($"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl")
 PrecacheModel($"models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl")
 PrecacheModel($"models/tf1_054ac2f7/0a0af0d112137d84eb946e7e.mdl")
 PrecacheModel($"models/tf1_054ac2f7/f494626308e35e21cf604631.mdl")
 PrecacheModel($"models/tf1_054ac2f7/909828931774d4b2edde063b.mdl")
 PrecacheModel($"models/tf1_054ac2f7/602b9cc7115ccfb8d83d1dad.mdl")
 AddCallback_EntitiesDidLoad(TF1Port_mp_tf1_harmony_mines_Visuals_Spawn)
}
void function TF1Port_mp_tf1_harmony_mines_Visuals_Spawn()
{
 thread TF1Port_mp_tf1_harmony_mines_Visuals_Cycle()
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl"&&Distance(prop.GetOrigin(),Vector(-3107.830000,-2771.090000,654.215000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",Vector(-3107.830000,-2771.090000,654.215000),Vector(-0.000000,135.036000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_0")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl"&&Distance(prop.GetOrigin(),Vector(-3107.520000,-2771.380000,809.867000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",Vector(-3107.520000,-2771.380000,809.867000),Vector(-13.198800,135.036000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_1")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl"&&Distance(prop.GetOrigin(),Vector(-2762.750000,-3116.130000,654.215000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",Vector(-2762.750000,-3116.130000,654.215000),Vector(-0.000000,-45.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_2")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl"&&Distance(prop.GetOrigin(),Vector(-2763.040000,-3115.830000,809.867000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",Vector(-2763.040000,-3115.830000,809.867000),Vector(-13.198800,-45.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_3")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl"&&Distance(prop.GetOrigin(),Vector(-3107.830000,-2771.090000,654.215000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",Vector(-3107.830000,-2771.090000,654.215000),Vector(-0.000000,135.036000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_4")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl"&&Distance(prop.GetOrigin(),Vector(-3107.520000,-2771.380000,809.867000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",Vector(-3107.520000,-2771.380000,809.867000),Vector(-13.198800,135.036000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_5")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl"&&Distance(prop.GetOrigin(),Vector(-2762.750000,-3116.130000,654.215000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",Vector(-2762.750000,-3116.130000,654.215000),Vector(-0.000000,-45.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_6")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl"&&Distance(prop.GetOrigin(),Vector(-2763.040000,-3115.830000,809.867000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",Vector(-2763.040000,-3115.830000,809.867000),Vector(-13.198800,-45.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_7")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spinning_idle","stopped_idle","spinup","spindown")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/fda758f2732be6e496e988e5.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/909828931774d4b2edde063b.mdl"&&Distance(prop.GetOrigin(),Vector(-3860.350000,-3863.010000,686.215000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spin","spin_twitch","","")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/909828931774d4b2edde063b.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/909828931774d4b2edde063b.mdl",Vector(-3860.350000,-3863.010000,686.215000),Vector(-0.000000,135.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_8")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"spin","spin_twitch","","")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/909828931774d4b2edde063b.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl"&&Distance(prop.GetOrigin(),Vector(-3000.330000,-2878.540000,858.215000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"cable1_shake","cable1_shake_twitch","","")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl",Vector(-3000.330000,-2878.540000,858.215000),Vector(-0.000000,135.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_9")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"cable1_shake","cable1_shake_twitch","","")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl"&&Distance(prop.GetOrigin(),Vector(-2873.050000,-3011.480000,858.215000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"cable1_shake","cable1_shake_twitch","","")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl",Vector(-2873.050000,-3011.480000,858.215000),Vector(-0.000000,-45.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_10")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"cable1_shake","cable1_shake_twitch","","")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/0a0af0d112137d84eb946e7e.mdl"&&Distance(prop.GetOrigin(),Vector(-3065.390000,-3079.360000,842.215000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"cable2_shake","cable2_shake_twitch","","")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/0a0af0d112137d84eb946e7e.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/0a0af0d112137d84eb946e7e.mdl",Vector(-3065.390000,-3079.360000,842.215000),Vector(-0.000000,-135.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_11")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"cable2_shake","cable2_shake_twitch","","")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/0a0af0d112137d84eb946e7e.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl"&&Distance(prop.GetOrigin(),Vector(-2264.940000,-2437.310000,802.215000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"cable1_shake","cable1_shake_twitch","","")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl",Vector(-2264.940000,-2437.310000,802.215000),Vector(-0.000000,-45.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_12")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"cable1_shake","cable1_shake_twitch","","")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl"&&Distance(prop.GetOrigin(),Vector(-2434.650000,-2267.600000,802.215000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"cable1_shake","cable1_shake_twitch","","")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl",Vector(-2434.650000,-2267.600000,802.215000),Vector(-0.000000,135.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_13")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"cable1_shake","cable1_shake_twitch","","")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/daacb5fd512161b3afdd411e.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/0a0af0d112137d84eb946e7e.mdl"&&Distance(prop.GetOrigin(),Vector(-2810.830000,-2802.170000,842.215000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"cable2_shake","cable2_shake_twitch","","")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/0a0af0d112137d84eb946e7e.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/0a0af0d112137d84eb946e7e.mdl",Vector(-2810.830000,-2802.170000,842.215000),Vector(-0.000000,45.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_14")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(prop,"cable2_shake","cable2_shake_twitch","","")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/0a0af0d112137d84eb946e7e.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/f494626308e35e21cf604631.mdl"&&Distance(prop.GetOrigin(),Vector(-2104.000000,-3650.000000,708.000000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_Loop(prop,"fast_spin")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",Vector(-2104.000000,-3650.000000,708.000000),Vector(-45.000000,90.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_15")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_Loop(prop,"fast_spin")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/f494626308e35e21cf604631.mdl"&&Distance(prop.GetOrigin(),Vector(-2304.000000,-3650.000000,708.000000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_Loop(prop,"fast_spin")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",Vector(-2304.000000,-3650.000000,708.000000),Vector(-45.000000,90.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_16")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_Loop(prop,"fast_spin")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/f494626308e35e21cf604631.mdl"&&Distance(prop.GetOrigin(),Vector(-1152.000000,-2768.000000,1008.000000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_Loop(prop,"fast_spin")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",Vector(-1152.000000,-2768.000000,1008.000000),Vector(-0.000000,0.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_17")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_Loop(prop,"fast_spin")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/f494626308e35e21cf604631.mdl"&&Distance(prop.GetOrigin(),Vector(-328.000000,-1496.000000,704.000000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_Loop(prop,"fast_spin")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",Vector(-328.000000,-1496.000000,704.000000),Vector(90.000000,0.000000,-56.207400),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_18")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_Loop(prop,"fast_spin")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/f494626308e35e21cf604631.mdl"&&Distance(prop.GetOrigin(),Vector(-328.000000,-1312.000000,704.000000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_Loop(prop,"fast_spin")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",Vector(-328.000000,-1312.000000,704.000000),Vector(90.000000,0.000000,-113.515000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_19")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_Loop(prop,"fast_spin")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/f494626308e35e21cf604631.mdl"&&Distance(prop.GetOrigin(),Vector(-328.000000,-936.000000,704.000000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_Loop(prop,"fast_spin")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",Vector(-328.000000,-936.000000,704.000000),Vector(90.000000,0.000000,-90.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_20")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_Loop(prop,"fast_spin")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/f494626308e35e21cf604631.mdl",prop.GetOrigin())
  }
 }
 {
  bool exists=false
  foreach(entity prop in GetEntArrayByClass_Expensive("prop_dynamic"))
   if(prop.GetModelName()==$"models/tf1_054ac2f7/602b9cc7115ccfb8d83d1dad.mdl"&&Distance(prop.GetOrigin(),Vector(773.264000,1061.270000,200.000000))<1)
   {
    exists=true
    thread TF1Port_mp_tf1_harmony_mines_Visuals_Loop(prop,"strike")
    printt("TF1_DYNAMIC_VISUAL_ANIMATED","models/tf1_054ac2f7/602b9cc7115ccfb8d83d1dad.mdl",prop.GetOrigin())
   }
  if(!exists)
  {
   entity prop=CreatePropDynamic($"models/tf1_054ac2f7/602b9cc7115ccfb8d83d1dad.mdl",Vector(773.264000,1061.270000,200.000000),Vector(-0.000000,-135.000000,0.000000),0)
   prop.SetScriptName("TF1Port_mp_tf1_harmony_mines_Visuals_21")
   thread TF1Port_mp_tf1_harmony_mines_Visuals_Loop(prop,"strike")
   printt("TF1_DYNAMIC_VISUAL_RESTORED","models/tf1_054ac2f7/602b9cc7115ccfb8d83d1dad.mdl",prop.GetOrigin())
  }
 }
}
void function TF1Port_mp_tf1_harmony_mines_Visuals_Loop(entity prop,string animation)
{
 prop.EndSignal("OnDestroy")
 while(IsValid(prop))
 {
  prop.Anim_Play(animation)
  wait max(.1,prop.GetSequenceDuration(animation))
 }
}

struct
{
 int working = 1
} TF1Port_mp_tf1_harmony_mines_Visuals_State

const float TF1Port_mp_tf1_harmony_mines_Visuals_RUN_SECONDS = 60.0
const float TF1Port_mp_tf1_harmony_mines_Visuals_STOP_SECONDS = 30.0

void function TF1Port_mp_tf1_harmony_mines_Visuals_Cycle()
{
 while(true)
 {
  TF1Port_mp_tf1_harmony_mines_Visuals_State.working = 1
  wait TF1Port_mp_tf1_harmony_mines_Visuals_RUN_SECONDS
  TF1Port_mp_tf1_harmony_mines_Visuals_State.working = 0
  wait TF1Port_mp_tf1_harmony_mines_Visuals_STOP_SECONDS
 }
}

void function TF1Port_mp_tf1_harmony_mines_Visuals_StateLoop(entity prop,string runAnim,string stopAnim,string startAnim,string haltAnim)
{
 prop.EndSignal("OnDestroy")
 int shown = -1
 float until = 0.0
 while(IsValid(prop))
 {
  int state = TF1Port_mp_tf1_harmony_mines_Visuals_State.working
  if(state != shown)
  {
   string transition = state == 1 ? startAnim : haltAnim
   if(shown != -1 && transition != "")
   {
    prop.Anim_Play(transition)
    wait max(0.1, prop.GetSequenceDuration(transition))
   }
   shown = state
   until = 0.0
  }
  if(Time() >= until)
  {
   string anim = state == 1 ? runAnim : stopAnim
   if(anim != "")
   {
    prop.Anim_Play(anim)
    until = Time() + max(0.1, prop.GetSequenceDuration(anim))
   }
   else until = Time() + 1.0
  }
  wait 0.1
 }
}

// The source weapon clip is a textured brush, not a second visible wheel.
// Hide changes rendering only; keep the brush and follow the wheel attachment
// so its projectile collision rotates with the animation.
void function TF1HarmonyMines_Excavator()
{
 if(GetMapName()!="mp_tf1_harmony_mines")return
 array<entity> wheels=GetEntArrayByName_Expensive("digger_model_scoop")
 array<entity> clips=GetEntArrayByName_Expensive("digger_wheel_weaponclip")
 if(wheels.len()!=1||clips.len()!=1){print("TF1_HARMONY_EXCAVATOR_MISSING");return}
 entity wheel=wheels[0]
 entity clip=clips[0]
 if(wheel.GetModelName()!=$"models/tf1_054ac2f7/909828931774d4b2edde063b.mdl"||clip.GetClassName()!="func_brush")
 {print("TF1_HARMONY_EXCAVATOR_MISMATCH");return}
 clip.Hide()
 clip.SetParent(wheel,"ATTACH",true)
 // TF1 also keeps four invisible server generators solely for hitboxes.
 foreach(string name in ["generator_excavator_1_server","generator_excavator_2_server","generator_excavator_3_server","generator_excavator_4_server"])
  foreach(entity generator in GetEntArrayByName_Expensive(name))generator.Hide()
 printt("TF1_HARMONY_EXCAVATOR_BOUND",wheels.len(),clips.len(),clip.GetOrigin())
}
