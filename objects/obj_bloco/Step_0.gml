/// @description física

// cair
if delay_movimento == false and place_empty(x, y + 64){
	y += 64
	delay_movimento = true
	alarm[0] = 9}
if not place_empty(x, y + 64){
	alarm[0] = 9}




