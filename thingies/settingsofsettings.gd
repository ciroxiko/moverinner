extends Node
@export var fullscreenorna = false
@export var mutedorna = false
@export var volumemain = 0
@export var volumesfx = 0
@export var volumemus = 0
@export var MUTEDRN = false
@export var getworldcurrenttonemap = null
@export var mousesens = 1.6
@export var won = false
@export var COMITMENT = false
@onready var timeasofnow: int = 0
@export var currenttime = 0
@export var initialtimer = 2
@onready var DIFFICULTY : Array = ["EASY","NORMAL"]
@onready var DIFFICULTYchosen = DIFFICULTY[1]
@onready var levelitisasofnow = 1
@onready var lastlevelthatwasonce = 1
@onready var finaltimer = 0
@onready var progressivedifficulties
@onready var shaderthingy: int
@onready var ranksonlevel = [[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0],[0,0,0,0,0]]
@onready var whatrankugot = 0
var gamealreadylaunched: bool = false
var currentphase: int = 0
@export var ammountofboxes: int
@export var extratimeugot = 0
@onready var left: bool = false
var boxesmin:int
var boxesmax:int
var boxesextra: bool = false
