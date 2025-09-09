extends Node2D


@export var coin_scene: PackedScene
@export var powerup_scene: PackedScene
@export var playtime = 30


var level = 1
var score = 0

var time_left = 0
var screensize = Vector2.ZERO
var playing = false


func _ready():
	screensize = get_viewport().get_visible_rect().size
	$Player.screensize = screensize
	$Player.hide()
	#newGame()


func _process(delta: float):
	if playing and get_tree().get_nodes_in_group("coins").size() == 0:
		level += 1
		time_left += 5
		spawnCoins()
	

func _on_player_hurt():
	game_over()
	
	
func _on_player_pickup(type:String):
	match type:
		"coin":
			$CoinSound.play()
			score += 1
			$HUD.updateScore(score)
		"powerup":
			$PowerupSound.play()
			time_left += 5
			$HUD.updateTime(time_left)



func newGame():
	playing = true
	level = 1
	score = 0
	time_left = playtime
	$Player.start()
	$Player.show()
	$GameTimer.start()
	spawnCoins()
	$HUD.updateScore(score)
	$HUD.updateTime(time_left)
	

func game_over():
	$EndSound.play()
	playing = false
	$GameTimer.stop()
	get_tree().call_group("coins", "queue_free")
	$HUD.showGameOver()
	$Player.hide()

	
func spawnCoins():
	$LevelSound.play()
	for i in level + 40:
		var c = coin_scene.instantiate()
		add_child(c)
		c.screensize = screensize
		c.position = Vector2(randi_range(0, screensize.x), randi_range(0, screensize.y))
		$PowerupTimer.wait_time = randf_range(5, 10)
		$PowerupTimer.start()
		#c.anmation = "idle"


func _on_game_timer_timeout():
	time_left -= 1
	$HUD.updateTime(time_left)
	if time_left <= 0:
		game_over()


func _on_hud_start_game():
	newGame()


func _on_powerup_timer_timeout():
	var p = powerup_scene.instantiate()
	add_child(p)
	p.screensize = screensize
	p.position = Vector2(randi_range(0, screensize.x), randi_range(0, screensize.y))
