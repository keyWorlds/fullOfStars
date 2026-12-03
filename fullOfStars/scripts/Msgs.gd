extends CanvasLayer

# Para GUI
@onready var nodoLabelInfo: RichTextLabel = $EstadoLabel

func _ready():
	cambiarTexto("Un claro del bosque... ¿un nuevo refugio?")

func cambiarTexto(nuevoTexto: String) -> void:
	nodoLabelInfo.text = nuevoTexto
