extends Node

@onready var MAINNODE = get_tree().current_scene

var STRAWBERRIES : int

var CUR_DOORID : int

func SETDOORPOSITION(DOORID):
	#print(DOORID)
	CUR_DOORID = DOORID
