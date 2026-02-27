/// @description física

//vendo se está grudado
if place_empty(x - 64, y) or instance_place(x - 64, y, obj_imagem_personagem) != noone or instance_place(x - 64, y, obj_personagem_alternativo) != noone{
	grudado_esquerda = false}
else{
	grudado_esquerda = true}
if place_empty(x + 64, y) or instance_place(x + 64, y, obj_imagem_personagem) != noone or instance_place(x + 64, y, obj_personagem_alternativo) != noone{
	grudado_direita = false}
else{
	grudado_direita = true}

// verificando no que está grudado

for( var _i = 1; _i < 19; _i += 1){
	if instance_place(x - _i * 64, y, obj_parede) != noone or instance_place(x - _i * 64, y, obj_parede_alternativa) != noone{
		apoiado_esquerda = true
		break}
	if instance_place(x - _i * 64, y, obj_bloco) != noone and not place_empty(x - _i * 64, y + 64){
		apoiado_esquerda = true
		break}
	if place_empty(x - _i * 64, y) or instance_place(x - _i * 64, y, obj_imagem_personagem) != noone or instance_place(x - 64, y, obj_personagem_alternativo) != noone{
		apoiado_esquerda = false
		break}}
for( var _j = 1; _j < 19; _j += 1){
	if instance_place(x + _j * 64, y, obj_parede) != noone or instance_place(x + _j * 64, y, obj_parede_alternativa) != noone{
		apoiado_direita = true
		break}
	if instance_place(x + _j * 64, y, obj_bloco) != noone and not place_empty(x + _j * 64, y + 64){
		apoiado_direita = true
		break}
	if place_empty(x + _j * 64, y) or instance_place(x + _j * 64, y, obj_imagem_personagem) != noone or instance_place(x + 64, y, obj_personagem_alternativo) != noone{
		apoiado_direita = false
		break}}
			
// cair
if delay_movimento == false and not apoiado_esquerda and not apoiado_direita and place_empty(x, y + 64){
	y += 64
	delay_movimento = true
	alarm[0] = 9}
if not place_empty(x, y + 64){
	alarm[0] = 9}



