# autoload/Balance.gd
extends Node
# filled from editor or load at runtime
@export var crops:Array[CropData]
@export var cat_archetypes:Array[CatArchetype]
var global_upgrades = {"yield_mult":1.0, "action_time_mult":1.0}
