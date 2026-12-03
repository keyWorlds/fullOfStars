extends CanvasLayer

# Para GUI
@onready var nodoLabelInfo: RichTextLabel = $EstadoLabel

func _ready():
	cambiarTexto("Solo, perdido... y hambriento")

func cambiarTexto(nuevoTexto: String) -> void:
	nodoLabelInfo.text = nuevoTexto
