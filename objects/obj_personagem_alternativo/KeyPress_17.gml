/// @description alterar dimensão

global.dimensao_alternativa = false
layer_depth("dimensao_normal", 2)
layer_depth("dimensao_alternativa", 1)
obj_parede.image_index = 0
obj_parede.solid = true
obj_parede_alternativa.image_index = 0
obj_parede_alternativa.solid = false
instance_activate_object(obj_personagem)
instance_destroy(obj_imagem_personagem)
instance_destroy()





