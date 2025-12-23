
extends Node3D



@onready var ui_online: Control = $UI/ui_online




var enet_peer = ENetMultiplayerPeer.new()
var port = 2000
const player = preload("res://scoo/player.tscn")



var player_count = 0

func _on_host_pressed() -> void:
	ui_online.hide()
	enet_peer.create_server(port)
	multiplayer.multiplayer_peer = enet_peer
	add_player(multiplayer.get_unique_id())
	multiplayer.peer_connected.connect(add_player)

func add_player(ID):
	var player = player.instantiate()
	player.name = str(ID)
	add_child(player)


func remove(id):
	var player = get_node(str(id))
	if player :
		player.queue_free()



func _on_join_pressed() -> void:
	ui_online.hide()
	enet_peer.create_client("localhost",port)
	multiplayer.multiplayer_peer = enet_peer
