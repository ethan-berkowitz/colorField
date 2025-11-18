//Initialize
randomize();
counter ++;
tri_n = int64(9999/tri_number);
image_xscale = scale * scale_multi;
image_yscale = scale * scale_multi;

//Go towards Collectors

if distance_to_object(oCollector) < global.colDis {
	nCol = instance_nearest(x, y, oCollector);
	move_towards_point(nCol.x,nCol.y,global.colSpd);
}

//Random Starting Direction

//x = x + ranX;
//y = y + ranY;

//Destroy if out of range
if distance_to_point(midX,midY) > 2000 {
	instance_destroy();	
}

//Color--------------------------------------------------------------------------------------------

if keyboard_check_pressed(ord("J")) {
	scale_multi = scale_multi + 0.2;
}

if keyboard_check_pressed(ord("K")) {
	scale_multi = scale_multi - 0.2;
}


if counter >= color_change + 1 {
	counter = 0;	
}

//Move towards center

if keyboard_check_pressed(ord("P")) {
	move_to_center = 1
}

if keyboard_check_pressed(ord("O")) {
	move_to_center = 0
}


if move_to_center {
	move_towards_point(room_width/2, room_height/2, spd );
}


//Magnet

var inst = instance_find(oMagnet, irandom(instance_number(oMagnet) - 1));

if instance_exists(oMagnet) {
	move_towards_point(inst.x, inst.y, spd );
}

if keyboard_check_pressed(ord("V")) {
	instance_destroy(oMagnet);
}





if keyboard_check(ord("A")) {
	x += divspd;
}

if keyboard_check(ord("D")) {
	x -= divspd;
}

if keyboard_check(ord("W")) {
	y += divspd;
}

if keyboard_check(ord("S")) {
	y -= divspd;
}

if keyboard_check_pressed(ord("1")) {
	spd = 1;
}

if keyboard_check_pressed(ord("2")) {
	spd = 2;
}

if keyboard_check_pressed(ord("3")) {
	spd = 4;
}

if keyboard_check_pressed(ord("4")) {
	spd = 8;
}

if keyboard_check_pressed(ord("5")) {
	spd = 16;
}

if keyboard_check_pressed(ord("6")) {
	spd = 32;
}

if keyboard_check_pressed(ord("7")) {
	spd = 64;
}

if keyboard_check_pressed(ord("8")) {
	spd = 128;
}

if keyboard_check_pressed(ord("9")) {
	spd = 256;
}

if keyboard_check_pressed(ord("0")) {
	spd = 512;
}

if keyboard_check_pressed(ord("X")) {
	spd = spd + 4;	
}

if keyboard_check_pressed(ord("Z")) {
	spd = spd - 4;
}

/*
if keyboard_check_pressed(ord("Z")) { image_blend = c_white; }
if keyboard_check_pressed(ord("X")) { image_blend = c_blue; }
if keyboard_check_pressed(ord("C")) { image_blend = c_red; }
if keyboard_check_pressed(ord("V")) { image_blend = c_green; }
if keyboard_check_pressed(ord("B")) { image_blend = c_orange; }
if keyboard_check_pressed(ord("N")) { image_blend = c_purple; }
if keyboard_check_pressed(ord("M")) { image_blend = c_teal; }


if keyboard_check_pressed(ord("F")) { 
	if x >= room_width/2 {
		image_blend = c_white;
	}
	if x > room_width/2 {
		image_blend = c_red;
		depth = 1;
	}
}

if distance_to_point(room_width/2,room_height/2) < 10 {
	image_blend = c_blue;
}
*/

if keyboard_check_pressed(ord("N")) { 
	image_blend = c_white;
}

if keyboard_check_pressed(ord("B")) { 
	rainbow_toggle = -rainbow_toggle;
}

if (counter >= color_change) and rainbow_toggle {
	image_blend = color_array[irandom_range(0,6)]	
}


if keyboard_check_pressed(ord("L")) { 
	lines_toggle = -lines_toggle;
}

if keyboard_check_pressed(ord("F")) { 
	fade_toggle = -fade_toggle;
}

if fade_toggle {
	image_alpha = (500 - distance_to_point(room_width/2,room_height/2)) / 500;
}
else image_alpha = 1;

//Scatter

if keyboard_check_pressed(ord("C")) { 
	x = x + irandom_range(-scatter,scatter);
	y = y + irandom_range(-scatter,scatter);
}

//Move to next star_id



if keyboard_check_pressed(ord("M")) { 
	follow_toggle = -follow_toggle;
}

if follow_toggle {
	move_towards_point((global.inst_array[next_point]).x,(global.inst_array[next_point]).y,spd);
}

if star_id == 0 and mouse_check_button(mb_right) {
	move_towards_point(mouse_x,mouse_y,spd)
}

//Number of Triangles

if keyboard_check_pressed(ord("Y")) { 
	tri_number = tri_number - 1;
}

if keyboard_check_pressed(ord("U")) { 
	tri_number = tri_number + 1;
}













