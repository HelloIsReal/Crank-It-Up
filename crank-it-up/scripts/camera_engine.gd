extends Node2D

@onready var camera = $"../camera"

func _ready():
	Globals.cameraTween.connect(camTween)
	camera.position = Vector2(640,360)



#func _process(delta):
	#pass
func camTween(type,length,startTime):
	await get_tree().create_timer(startTime).timeout
	var cameraReverse=1
	if(type==2):
		cameraReverse=-1
	if(type==1 or type==2): #camera spin
		var timeTaken=0 # stopwatch that goes up till it reaches length
		var currentCameraRotation = camera.rotation
		#var spinLength = 360/length
		#print(spinLength)
		while(timeTaken<length): # repeats until time taken is same as length
			var deltaTime = get_physics_process_delta_time() # delta time for timeTaken and length
			timeTaken+=deltaTime
			camera.rotate(deg_to_rad((360.0/length) * cameraReverse) * deltaTime)
			#rotates by a full rotation divided by length. So it rotates slow enough for the length
			
			await get_tree().process_frame # waits before running else the entire spin happens instantly
		camera.rotation = currentCameraRotation
	if(type==3):
		$"../invertColorShader".visible = true
	if(type==4):
		$"../invertColorShader".visible = false
			
