extends Node2D

@onready var confetti: Sprite2D = $confetti
@onready var board: Node2D = $board

const escena_carda = preload('res://scenes/card.tscn')

var grupos = {}

const image1 = preload('res://assets/images/card1.png');
const image2 = preload('res://assets/images/card2.png');
const image3 = preload('res://assets/images/card3.png');
const image4 = preload('res://assets/images/card4.png');
const image5 = preload('res://assets/images/card5.png');
const image6 = preload('res://assets/images/card6.png');

var imageObjects = [
	{image = image1, name = "image1"},
	{image = image1, name = "image1"},
	{image = image2, name = "image2"},
	{image = image2, name = "image2"},
	{image = image3, name = "image3"},
	{image = image3, name = "image3"},
	{image = image4, name = "image4"},
	{image = image4, name = "image4"},
	{image = image5, name = "image5"},
	{image = image5, name = "image5"},
	{image = image6, name = "image6"},
	{image = image6, name = "image6"},
];


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	for i in range(12):
		listaImagenes.shuffle()
		var imagen = listaImagenes.pop_front();
		var card = escena_carda.instantiate();
		card.initCard(imagen.name, imagen.image)
		
		if not grupos.has(imagen.name):
			grupos[imagen.name] = {}
			grupos[imagen.name].cartas = []
			
		grupos[imagen.name].cartas.append({
			grupo = imagen.name,
			carta = card
		})
		
		card.card_opened.connect(_on_card_opened)
		
		_addCard(i, card)

var opened_groups = 0;
var actualGroup = null;
func _on_card_opened(card_group: String):
	if (actualGroup == null):
		actualGroup = card_group
	elif (actualGroup != card_group):
		await get_tree().create_timer(1).timeout # Wait 2 seconds
		for obj in grupos[actualGroup].cartas:
			obj.carta.close_card();
			
		for obj in grupos[card_group].cartas:
			obj.carta.close_card();
		actualGroup = null;
	else:
		opened_groups += 1;
		actualGroup = null;
		
	if (opened_groups == 6):
		won()
		

func won():
	confetti.show()
	board.hide()

var amount = 12
var xstart = 20;
var ystart = 20;
var image_dimensions: Vector2 = Vector2(280, 200);
var res: Vector2 = Vector2(1280, 720)
var card_gaps: Vector2 = Vector2(
	res.x / 4,
	res.y / 3
)
var offset: Vector2 = image_dimensions / 2

func _addCard(number: int, card: Node2D):
	if (number != 0 and (number % 4) == 0):
		#20 gap, 200 card size
		ystart = ystart + card_gaps.y
		xstart = 20
	elif (number != 0):
		xstart = xstart + card_gaps.x
	print("Number ", number)
	print("X ", xstart)
	print("Y ", ystart)
	card.position = Vector2((xstart + offset.x), (ystart + offset.y))
	board.add_child(card)
