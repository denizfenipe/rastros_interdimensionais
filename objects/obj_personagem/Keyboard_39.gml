/// @description direita

// girando o personagem
if direction == 180{
	direction = 0
	image_xscale = 1
	alarm[0] = global.tempo_delay
	delay_movimento = true}
	
// movendo o personagem
if delay_movimento == false{
	// se tiver espaço livre a frente e ele não estiver caindo
	if place_free(x + 64, y) and not place_free(x, y + 64){
		x += 64
		alarm[0] = global.tempo_delay
		delay_movimento = true}
	// se tiver bloco a frente e tiver espaço livre atrás do bloco
	else if instance_place(x + 64, y, obj_bloco) != noone and place_empty(x + 128, y) and not place_free(x, y + 64){
		instance_place(x + 64, y, obj_bloco).x += 64
		x += 64
		alarm[0] = global.tempo_delay
		delay_movimento = true
		audio_play_sound(snd_empurrar_caixa, 10, false)}
	// se não tiver espaço livre a frente e tiver espaço livre na diagonal e acima e se não estiver caindo
	else if not place_free(x + 64, y) and place_free(x + 64, y - 64) and place_free(x, y - 64) and not place_free(x, y + 64){
		x += 64
		y -= 64
		alarm[0] = global.tempo_delay
		delay_movimento = true}}






