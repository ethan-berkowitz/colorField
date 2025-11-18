counter ++;
loading ++;


if keyboard_check_pressed(ord("Q")) {
	window_set_fullscreen(full);
	full = -full;
}

if keyboard_check_pressed(ord("R")) {
	room_restart();
}


//for (;i<10000;i++) { // originally 50,000
//	global.inst_array[i] = instance_create_layer(irandom_range(-room_width*5,room_width*5),irandom_range(-room_height*5,room_height*5),"Stars",oStar);
//	(global.inst_array[i]).star_id = i;
	
//	if i == 9999 {
//		(global.inst_array[i]).next_point = 0;
//	}

//	else {
//		(global.inst_array[i]).next_point = i + 1;
//	}
//}



