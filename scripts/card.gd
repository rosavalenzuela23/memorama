extends Node2D

signal open_card()

var isOpen = false;
var buttonChild: Button;
var spriteChild: Sprite2D;
var cardImagePath: Resource;
var group: String;

var back = preload("res://assets/images/card_back.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	buttonChild = $Button
	spriteChild = $Sprite2D

func initCard(grupo: String, path: Resource) -> void:
	cardImagePath = path;
	group = grupo;

func change_state() -> void:
	isOpen = !isOpen;

func _on_button_pressed() -> void:
	open_card.emit()
