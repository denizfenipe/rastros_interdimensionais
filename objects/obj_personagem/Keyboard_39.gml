/// @description direita

// girando o personagem
if direction == 180{
	direction = 0
	image_xscale = 1
	alarm[0] = global.tempo_delay
	delay_movimento = true}
	
// movendo o personagem
if delay_movimento == false{
	if place_free(x + 64, y) and not place_free(x, y + 64){
		x += 64
		alarm[0] = global.tempo_delay
		delay_movimento = true}
	else if not place_free(x + 64, y) and place_free(x + 64, y - 64) and place_free(x, y - 64) and not place_free(x, y + 64){
		x += 64
		y -= 64
		alarm[0] = global.tempo_delay
		delay_movimento = true}}






