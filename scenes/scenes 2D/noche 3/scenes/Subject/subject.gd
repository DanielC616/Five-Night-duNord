@abstract
class_name Subject
extends Node2D

@abstract func attach(observer: Observer) -> void
@abstract func detach(observer: Observer) -> void
@abstract func notify_all(event: StringName, data: Dictionary = {}) -> void
