/// @description alterar dimensão

if not instance_place(x, y, obj_parede_alternativa) != noone{
	global.dimensao_alternativa = true
	instance_create_layer(obj_personagem.x, obj_personagem.y, "dimensao_alternativa", obj_personagem_alternativo)
	layer_depth("dimensao_normal", 1)
	layer_depth("dimensao_alternativa", 2)
	obj_parede.image_index = 1
	obj_parede.solid = false
	obj_parede_alternativa.image_index = 1
	obj_parede_alternativa.solid = true
	instance_deactivate_object(self)}



