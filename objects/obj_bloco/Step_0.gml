/// @description física

// verificando se está grudado

for( var _i = 1; _i < 19; _i += 1){
	if instance_place(x - 64 * _i, y, obj_parede) != noone or instance_place(x - 64 * _i, y, obj_parede_alternativa) != noone or instance_place(x - 64 * _i, y, obj_bloco) != noone{
		parede_esquerda = true
		break}
	if (place_empty(x - 64 * _i, y) or global.dimensao_alternativa and instance_place(x - 64 * _i, y, obj_imagem_personagem != noone)){
		grudado_esquerda = false
		break}}
for( var _j = 1; _j < 19; _j += 1){
	if instance_place(x + 64 * _j, y, obj_parede) != noone or instance_place(x + 64 * _j, y, obj_parede_alternativa) != noone or instance_place(x + 64 * _j, y, obj_bloco) != noone{
		parede_direita = true
		break}
	if (place_empty(x + 64 * _j, y) or global.dimensao_alternativa and instance_place(x + 64 * _j, y, obj_imagem_personagem != noone)){
		grudado_direita = false
		break}}
if grudado_direita or grudado_esquerda{
	grudado = true}
else{
	grudado = false}
	
// cair
if delay_movimento == false and not grudado and place_empty(x, y + 64){
	y += 64
	delay_movimento = true
	alarm[0] = 9}
if not place_empty(x, y + 64){
	alarm[0] = 9}



