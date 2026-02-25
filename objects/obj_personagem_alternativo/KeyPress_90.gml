/// @description criar/destruir bloco

if direction == 0{
	if place_empty(x + 64, y + 64){
		instance_create_depth(x + 64, y + 64, 10, obj_bloco)}
	else if instance_place(x + 64, y + 64, obj_bloco){
		instance_destroy(instance_place(x + 64, y + 64, obj_bloco))}}
if direction == 180{
	if place_empty(x - 64, y + 64){
		instance_create_depth(x - 64, y + 64, 10, obj_bloco)}
	else if instance_place(x - 64, y + 64, obj_bloco){
		instance_destroy(instance_place(x - 64, y + 64, obj_bloco))}}

alarm[0] = global.tempo_delay




