draw_self();

if lines_toggle {
	if random_line == 0 {
		draw_set_alpha(0.5);
		draw_line(x,y,room_width/2,room_height/2);
	}
}

//draw_text(x,y,star_id);

if (star_id < 9998) and ((star_id mod tri_n) == 0) and triangle_toggle {
	draw_set_alpha(1);
	draw_set_color(image_blend);
	draw_triangle(x,y,(global.inst_array[star_id + 1]).x,(global.inst_array[star_id + 1]).y,(global.inst_array[star_id + 2]).x,(global.inst_array[star_id + 2]).y,0);
}

if keyboard_check(ord("T")) {
	triangle_toggle = -triangle_toggle;
}


