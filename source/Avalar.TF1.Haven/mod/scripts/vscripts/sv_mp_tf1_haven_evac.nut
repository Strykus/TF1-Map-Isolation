global function TF1Evac_mp_tf1_haven_Init
void function TF1Evac_mp_tf1_haven_Init()
{
 if(GetMapName()!="mp_tf1_haven")return
 if(IsFFAGame()||["ffa", "tffa", "lts", "wlts", "speedball", "ttdm", "fastball", "chamber", "hidden", "sns", "gg", "inf", "kr", "hs"].contains(GAMETYPE))return
 AddCallback_EntitiesDidLoad(TF1Evac_mp_tf1_haven_Nodes)
}
void function TF1Evac_mp_tf1_haven_Nodes()
{
 entity anchor0=GetEnt("evac_location1")
 if(!IsValid(anchor0))
 {
  anchor0=CreateEntity("info_target")
  anchor0.SetOrigin(< 4173.99, -61.46, 368.007 >)
  anchor0.SetAngles(< -0, 0, 0 >)
  anchor0.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor0)
  SetTargetName(anchor0,"evac_location1")
  anchor0.DisableHibernation()
 }
 anchor0.kv.target="spec_cam1"
 entity anchor1=GetEnt("spec_cam1")
 if(!IsValid(anchor1))
 {
  anchor1=CreateEntity("info_target")
  anchor1.SetOrigin(< 4711.95, 500.4, 547.487 >)
  anchor1.SetAngles(< -0, -136.171, 0 >)
  anchor1.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor1)
  SetTargetName(anchor1,"spec_cam1")
  anchor1.DisableHibernation()
 }
 entity anchor2=GetEnt("evac_location2")
 if(!IsValid(anchor2))
 {
  anchor2=CreateEntity("info_target")
  anchor2.SetOrigin(< 717.6, -587.622, 342.994 >)
  anchor2.SetAngles(< -0, 180, 0 >)
  anchor2.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor2)
  SetTargetName(anchor2,"evac_location2")
  anchor2.DisableHibernation()
 }
 anchor2.kv.target="spec_cam2"
 entity anchor3=GetEnt("spec_cam2")
 if(!IsValid(anchor3))
 {
  anchor3=CreateEntity("info_target")
  anchor3.SetOrigin(< 352.582, 430.283, 643.98 >)
  anchor3.SetAngles(< 19.8115, -52.958, -1.26388e-15 >)
  anchor3.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor3)
  SetTargetName(anchor3,"spec_cam2")
  anchor3.DisableHibernation()
 }
 entity anchor4=GetEnt("evac_location3")
 if(!IsValid(anchor4))
 {
  anchor4=CreateEntity("info_target")
  anchor4.SetOrigin(< -1764.73, 407.582, 402.611 >)
  anchor4.SetAngles(< -0, -168.061, 0 >)
  anchor4.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor4)
  SetTargetName(anchor4,"evac_location3")
  anchor4.DisableHibernation()
 }
 anchor4.kv.target="spec_cam3"
 entity anchor5=GetEnt("spec_cam3")
 if(!IsValid(anchor5))
 {
  anchor5=CreateEntity("info_target")
  anchor5.SetOrigin(< -1862.84, -144.021, 488.195 >)
  anchor5.SetAngles(< 9.72351, 68.5174, -3.60352 >)
  anchor5.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor5)
  SetTargetName(anchor5,"spec_cam3")
  anchor5.DisableHibernation()
 }
 entity anchor6=GetEnt("spacenode")
 if(!IsValid(anchor6))
 {
  anchor6=CreateEntity("info_target")
  anchor6.SetOrigin(< 1952, 3648, -5744 >)
  anchor6.SetAngles(< -0, 80.4541, 0 >)
  anchor6.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor6)
  SetTargetName(anchor6,"spacenode")
  anchor6.DisableHibernation()
 }
 AddEvacNode(GetEnt("evac_location1"))
 AddEvacNode(GetEnt("evac_location2"))
 AddEvacNode(GetEnt("evac_location3"))
 SetEvacSpaceNode(GetEnt("spacenode"))
 print("TF1_EVAC_REGISTERED mp_tf1_haven 3")
}
