global function TF1Port_mp_tf1_training_ground_ServerInit
void function TF1Port_mp_tf1_training_ground_ServerInit()
{
 if(GetMapName()!="mp_tf1_training_ground")return
 if(["tdm", "aitdm", "ps", "mfd", "mfdp", "cp", "ctf", "at"].contains(GAMETYPE))
 {
  ClassicMP_SetLevelIntro(ClassicMP_DefaultDropshipIntro_Setup,DROPSHIP_INTRO_LENGTH)
 }
 else
  ClassicMP_SetLevelIntro(ClassicMP_DefaultNoIntro_Setup,ClassicMP_DefaultNoIntro_GetLength())
 if(!Dev_CommandLineHasParm("-tf1-collision-editor") && ["lts", "ttdm", "tffa", "wlts", "fastball"].contains(GAMETYPE))
  ClassicMP_SetShouldTryIntroAndEpilogueWithoutClassicMP(true)
 ClassicMP_ForceDisableEpilogue(true)
 if(!Dev_CommandLineHasParm("-tf1-collision-editor") && ["tdm", "aitdm", "ps", "mfd", "mfdp", "cp", "ctf", "at"].contains(GAMETYPE))
  AddCallback_EntitiesDidLoad(TF1Port_mp_tf1_training_ground_RegisterEvac)
 AddCallback_EntitiesDidLoad(TF1Port_mp_tf1_training_ground_TitanLanding)
}

void function TF1Port_mp_tf1_training_ground_RegisterEvac()
{
 entity spaceNode = GetEnt("info_target_evacnode")
 if(!IsValid(spaceNode))
 {
  printt("TF1_TRAINING_GROUND_EVAC_MISSING_SPACE")
  return
 }

 // The original map pairs each rescue point with a spectator camera.
 array<entity> nodes = []
 foreach(string name in ["escape_node", "escape_node1", "escape_node2", "escape_node3", "escape_node4"])
 {
  entity node = GetEnt(name)
  if(!IsValid(node) || !IsValid(GetEnt(expect string(node.kv.target))))
  {
   printt("TF1_TRAINING_GROUND_EVAC_MISSING_NODE", name)
   continue
  }
  nodes.append(node)
 }
 if(nodes.len() == 0)return

 foreach(entity node in nodes)
  AddEvacNode(node)
 SetEvacSpaceNode(spaceNode)
 ClassicMP_ForceDisableEpilogue(false)
 printt("TF1_EVAC_REGISTERED", GetMapName(), nodes.len(), spaceNode.GetOrigin())
}

void function TF1Port_mp_tf1_training_ground_TitanLanding()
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
 printt("TF1_TITAN_LANDING_REBUILT","mp_tf1_training_ground",nodes,accepted,headings,first)
 if(accepted==0)throw "No collision-safe Titan landing nodes"
}
