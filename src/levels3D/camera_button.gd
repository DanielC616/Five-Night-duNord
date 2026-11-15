class_name CameraButton
extends Button
#yeah, this was made only to assign it the camera enum value
#most of the logic is already dealt with the basic button
#Cam 01 is just a fallback default just in case, better to have
#a fallback then an execution error
@export var camera:CameraSystem.Camera = CameraSystem.Camera.CAM_01
