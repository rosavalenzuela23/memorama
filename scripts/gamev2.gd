
class_name Game

const NUMBER_OF_CARDS = 12;

var options = ['1', '2', '3', '4', '5', '6', '1', '2', '3', '4', '5', '6']

var players = {
    player1 = {
        groups = []
    },
    player2 = {
        groups = []
    }
}

# {
#   number: 1
#   player: 0/1
# }
var open_cards = [] 
var cards = []

func _create_cards():
    randomize()
    options.shuffle()

func turn_card(card_position: int):
    if (len(open_cards) == 2):
        return;