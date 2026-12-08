global function TF1TrainingGroundTower_ClientPrecache
global function TF1TrainingGroundTower_ClientInit
global function TF1TrainingGroundTower_ClientShutdown

struct
{
	bool active = false
	entity tower
	array<asset> models = [
		$"models/tf1_018cbcdb/3eb60516ba43c4f9bce63e8d.mdl", $"models/tf1_018cbcdb/2f0093466b55f657050ab806.mdl",
		$"models/tf1_018cbcdb/7f57d450d779824cec262436.mdl", $"models/tf1_018cbcdb/35e82b806829286e109e0b08.mdl",
		$"models/tf1_018cbcdb/aabb8499c3fd5bd80d374c4f.mdl", $"models/tf1_018cbcdb/05e6d008d1913c6b12c21a10.mdl",
		$"models/tf1_018cbcdb/3016ed12435f174f5a01980c.mdl", $"models/tf1_018cbcdb/79ed6665b736b54900b1d319.mdl",
		$"models/tf1_018cbcdb/77cef4569761f3860236619b.mdl"
	]
	array<string> attachments = [
		"def_radar_a", "def_radar_b", "def_radar_c", "def_radar_d",
		"def_radar_e", "def_radar_f", "def_radar_g", "def_radar_h", "def_radar_i"
	]
	array<float> periods = [40.0, 25.0, 30.0, 70.0, 35.0, 60.0, 50.0, 90.0, 45.0]
	array<float> offsets = [-90.0, 90.0, -90.0, 90.0, 90.0, -90.0, 90.0, -90.0, 90.0]
	array<float> directions = [1.0, 1.0, -1.0, 1.0, -1.0, 1.0, -1.0, -1.0, 1.0]
	array<entity> radars
} file

void function TF1TrainingGroundTower_ClientPrecache()
{
	if ( GetMapName() != "mp_tf1_training_ground" )
		return
	foreach ( model in file.models )
		PrecacheModel( model )
}

void function TF1TrainingGroundTower_ClientInit()
{
	if ( GetMapName() != "mp_tf1_training_ground" )
		return
	file.active = true
	AddCreateCallback( "prop_dynamic", TF1TrainingGroundTower_Created )
}

void function TF1TrainingGroundTower_ClientShutdown()
{
	file.active = false
	foreach ( radar in file.radars )
	{
		if ( IsValid( radar ) )
			radar.Destroy()
	}
	file.radars.clear()
	file.tower = null
}

void function TF1TrainingGroundTower_Created( entity tower )
{
	if ( !file.active || file.tower == tower || tower.GetTargetName() != "prop_tower" )
		return
	file.tower = tower
	thread TF1TrainingGroundTower_Radars( tower )
}

void function TF1TrainingGroundTower_Radars( entity tower )
{
	tower.EndSignal( "OnDestroy" )
	array<entity> radars
	OnThreadEnd(
		function() : ( radars )
		{
			foreach ( radar in radars )
			{
				if ( IsValid( radar ) )
					radar.Destroy()
			}
		}
	)
	WaitEndFrame()
	if ( !file.active )
		return
	for ( int i = 0; i < file.models.len(); i++ )
	{
		int attachment = tower.LookupAttachment( file.attachments[i] )
		if ( attachment <= 0 )
			throw "Training Ground tower missing radar attachment: " + file.attachments[i]
		entity radar = CreateClientsideScriptMover( file.models[i], tower.GetAttachmentOrigin( attachment ), <0, 0, 0> )
		radars.append( radar )
		file.radars.append( radar )
		radar.NonPhysicsSetRotateModeLocal( true )
		radar.SetParent( tower, file.attachments[i], true, 0.0 )
		radar.MarkAsNonMovingAttachment()
		radar.NonPhysicsRotateTo( <0, file.offsets[i], 0>, 0.016, 0.0, 0.0 )
	}
	printt( "TF1_TRAINING_GROUND_RADARS_READY", radars.len() )
	WaitEndFrame()
	array<float> angles = clone file.offsets
	float nextReport = Time() + 5.0
	bool reported = false
	while ( file.active )
	{
		for ( int i = 0; i < radars.len(); i++ )
		{
			angles[i] = AngleNormalize( angles[i] + file.directions[i] * 360.0 / file.periods[i] )
			radars[i].NonPhysicsRotateTo( <0, angles[i], 0>, 1.0, 0.0, 0.0 )
		}
		wait 1.0
		if ( !reported && file.active && Time() >= nextReport )
		{
			printt( "TF1_TRAINING_GROUND_RADARS_ROTATING", radars[0].GetLocalAngles() )
			reported = true
		}
	}
}
