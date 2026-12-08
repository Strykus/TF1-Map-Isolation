global function TF1TrainingGroundTower_ServerPrecache
global function TF1TrainingGroundTower_ServerInit

void function TF1TrainingGroundTower_ServerPrecache()
{
	if ( GetMapName() != "mp_tf1_training_ground" )
		return
	foreach ( model in [
		$"models/tf1_018cbcdb/3eb60516ba43c4f9bce63e8d.mdl", $"models/tf1_018cbcdb/2f0093466b55f657050ab806.mdl",
		$"models/tf1_018cbcdb/7f57d450d779824cec262436.mdl", $"models/tf1_018cbcdb/35e82b806829286e109e0b08.mdl",
		$"models/tf1_018cbcdb/aabb8499c3fd5bd80d374c4f.mdl", $"models/tf1_018cbcdb/05e6d008d1913c6b12c21a10.mdl",
		$"models/tf1_018cbcdb/3016ed12435f174f5a01980c.mdl", $"models/tf1_018cbcdb/79ed6665b736b54900b1d319.mdl",
		$"models/tf1_018cbcdb/77cef4569761f3860236619b.mdl"
	] )
		PrecacheModel( model )
}

void function TF1TrainingGroundTower_ServerInit()
{
	if ( GetMapName() != "mp_tf1_training_ground" )
		return
	AddCallback_EntitiesDidLoad( TF1TrainingGroundTower_SetPose )
}

void function TF1TrainingGroundTower_SetPose()
{
	entity tower = GetEnt( "prop_tower" )
	if ( !IsValid( tower ) )
		throw "Training Ground tower entity missing"
	float duration = tower.GetSequenceDuration( "worker_base_whistle_tower_idle_new" )
	if ( duration <= 0.0 )
		throw "Training Ground tower idle sequence missing"
	tower.Anim_Play( "worker_base_whistle_tower_idle_new" )
	printt( "TF1_TRAINING_GROUND_TOWER_POSE", duration )
}
