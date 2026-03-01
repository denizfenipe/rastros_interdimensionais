/// @description criar/destruir bloco

if direction == 0{
	if place_empty(x + 64, y + 64) and not place_empty(x, y + 64){
		instance_create_depth(x + 64, y + 64, 10, obj_bloco)}
	else if instance_place(x + 64, y + 64, obj_bloco) and not place_empty(x, y + 64){
		instance_destroy(instance_place(x + 64, y + 64, obj_bloco))}}
if direction == 180{
	if place_empty(x - 64, y + 64) and not place_empty(x, y + 64){
		instance_create_depth(x - 64, y + 64, 10, obj_bloco)}
	else if instance_place(x - 64, y + 64, obj_bloco) and not place_empty(x, y + 64){
		instance_destroy(instance_place(x - 64, y + 64, obj_bloco))}}

image_index = 1
alarm[1] = global.tempo_delay
alarm[0] = global.tempo_delay




