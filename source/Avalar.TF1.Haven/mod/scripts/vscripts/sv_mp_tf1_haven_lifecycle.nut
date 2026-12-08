global function TF1Port_mp_tf1_haven_ServerInit

struct {
    array<entity> dropHazards
    array<Point> safeLandingNodes
} file
void function TF1Port_mp_tf1_haven_ServerInit()
{
 if(GetMapName()!="mp_tf1_haven")return
 if(GAMETYPE == "tdm")
  ClassicMP_SetLevelIntro(ClassicMP_DefaultDropshipIntro_Setup,DROPSHIP_INTRO_LENGTH)
 else
  ClassicMP_SetLevelIntro(ClassicMP_DefaultNoIntro_Setup,ClassicMP_DefaultNoIntro_GetLength())
 if(IsFFAGame()||["ffa", "tffa", "lts", "wlts", "speedball", "ttdm", "fastball", "chamber", "hidden", "sns", "gg", "inf", "kr", "hs"].contains(GAMETYPE))
  ClassicMP_ForceDisableEpilogue(true)
 AddCallback_EntitiesDidLoad(TF1Port_mp_tf1_haven_TitanLanding)
 AddCallback_OnNPCKilled(TF1HavenTitanKilled)
 SetRecalculateTitanReplacementPointCallback(TF1HavenSafeReplacementPoint)
}

void function TF1Port_mp_tf1_haven_TitanLanding()
{
 file.dropHazards = GetEntArrayByClass_Expensive("trigger_out_of_bounds")
 file.dropHazards.extend(GetEntArrayByClass_Expensive("trigger_hurt"))
 file.safeLandingNodes.clear()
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
 int rejectedHazard=0
 int headings=0
 for(int node=0;node<nodes;node++)
 {
  // Replacement-Titan fallback uses the raw node, not the adjusted analysis origin.
  vector origin=GetNodePos(node)
  if(!TitanTestDropPoint(origin,flight))continue
  if(TF1HavenUnsafeLanding(origin))
  {
   rejectedHazard++
   continue
  }
  int passed=NodeAnalysis(flight,node,<0,0,0>)
  if(passed<=0)continue
  headings+=passed
  Point landing
  landing.origin=origin
  for(int yaw=0;yaw<ANALYSIS_STEPS;yaw++)
  {
   if(!GetNodeScriptData_Boolean(node,first+yaw))continue
   landing.angles=Vector(0,yaw*(360.0/ANALYSIS_STEPS),0)
   break
  }
  file.safeLandingNodes.append(landing)
 }
 probe.Destroy()
 printt("TF1_TITAN_LANDING_REBUILT","mp_tf1_haven",nodes,file.safeLandingNodes.len(),headings,first,"hazards rejected",rejectedHazard)
 printt("TF1_HAVEN_REPORTED_DROP_HAZARD", < -771, 1566, 3032 >, TF1HavenUnsafeLanding(< -771, 1566, 3032 >))
 if(file.safeLandingNodes.len()==0)throw "No collision-safe Titan landing nodes"
}


bool function TF1HavenUnsafeLanding(vector origin)
{
    foreach (entity trigger in file.dropHazards)
    {
        if (!IsValid(trigger)) continue
        if (trigger.ContainsPoint(origin) || trigger.ContainsPoint(origin + <0,0,48>))
            return true
    }
    return false
}

Point function TF1HavenSafeReplacementPoint(Point requested, entity player)
{
    if (!TF1HavenUnsafeLanding(requested.origin))
        return requested
    Point landing = requested
    float bestDistance = 1.0e20
    foreach (Point candidate in file.safeLandingNodes)
    {
        float distance = DistanceSqr(candidate.origin, player.GetOrigin())
        if (distance >= bestDistance || NearTitanfallBlocker(candidate.origin)) continue
        landing = candidate
        bestDistance = distance
    }
    printt("TF1_HAVEN_TITAN_REROUTED", requested.origin, landing.origin)
    return landing
}

void function TF1HavenTitanKilled(entity titan, entity attacker, var damageInfo)
{
    if (!titan.IsTitan()) return
    int sourceID = DamageInfo_GetDamageSourceIdentifier(damageInfo)
    if (sourceID != eDamageSourceId.outOfBounds && sourceID != eDamageSourceId.fall) return
    printt("TF1_HAVEN_TITAN_HAZARD_DEATH", titan.GetOrigin(), DamageSourceIDToString(sourceID))
}
