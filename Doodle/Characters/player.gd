extends CharacterBody2D

# --- Константы ---
const SPEED = 200.0
const JUMP_VELOCITY = -500.0
const GRAVITY = 1000.0
const SCREEN_WIDTH: float = 390
const SPRITE_WIDTH: float = 50.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@export var bullet_scene: PackedScene = load("res://bullet.tscn")
@onready var shoot_timer: Timer = $Timer  # Таймер задержки выстрела


var last_dir = 1  # 1 = вправо, -1 = влево

func _physics_process(delta):
	# --- Физика ---
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	if position.x + SPRITE_WIDTH / 2 < 0:
		position.x = SCREEN_WIDTH + SPRITE_WIDTH / 2
	elif position.x - SPRITE_WIDTH / 2 > SCREEN_WIDTH:
		position.x = -SPRITE_WIDTH / 2
		
	# --- Движение ---
	var input_dir = 0.0
	if Input.is_action_pressed("Left"):
		input_dir -= 1
	if Input.is_action_pressed("Right"):
		input_dir += 1
	velocity.x = input_dir * SPEED

	# --- Направление ---
	if velocity.x > 0:
		last_dir = 1
	elif velocity.x < 0:
		last_dir = -1

	if is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	# --- Анимация ---
	if is_on_floor():
		# На земле всегда jump
		if Input.is_action_pressed("Shoot"):
			anim.play("shoot_jump")
		elif last_dir > 0:
			anim.play("right_jump")
		else:
			anim.play("left_jump")
	else:
		# В воздухе базовые
		if Input.is_action_pressed("Shoot"):
			anim.play("shoot")
		elif last_dir > 0:
			anim.play("right")
		else:
			anim.play("left")
			
	# --- Стрельба через таймер ---
	if Input.is_action_pressed("Shoot") and shoot_timer.is_stopped():
		shoot_bullet()
		shoot_timer.start()  # запускаем таймер, пока он не завершится, новые пули не создаются
		
	move_and_slide()

func shoot_bullet() -> void:
	var bullet = bullet_scene.instantiate()
	bullet.position = position + Vector2(0, -16)  
	bullet.add_to_group("Bullets")
	get_parent().add_child(bullet)
