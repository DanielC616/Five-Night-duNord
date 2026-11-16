class_name CameraID
# refCounted es para recursos extras que solo existen cuando son llamados
# es decir, es un objeto más basico que el nodo base de godot
# en este caso solo es para contener el enum de la camara, para cumplir SRE
# originalmente este estaba en un nodo llamado camera system
extends RefCounted

#nowhere is for the mathBot, which will be in the office and not move
enum Id {CAM_01,CAM_2A,CAM_2B,CAM_3A,CAM_3B,CAM_4A,CAM_4B,CAM_05,CAM_06,CAM_07,CAM_08,CAM_09,CAM_10,CAM_11,LEFT_DOOR,RIGHT_DOOR,OFFICE,WINDOW,NOWHERE}
