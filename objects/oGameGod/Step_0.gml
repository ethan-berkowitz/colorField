randomize();
counter ++;
loading ++;

//New Dust

if instance_number(oDust) < maxDust {
	dist = 200;
    dir = random(360);
	instance_create_layer(midX+lengthdir_x(dist, dir), midY+lengthdir_y(dist, dir), "Dust",oDust);
}

//Full Screen Toggle
if keyboard_check_pressed(ord("Q")) {
	window_set_fullscreen(full);
	full = -full;
}

//Restart Game
if keyboard_check_pressed(ord("R")) {
	room_restart();
}

//Quit Game
if (keyboard_check_pressed(vk_escape))
	game_end();

if mouse_check_button_pressed(mb_left)
{
	instance_create_layer(mouse_x,mouse_y,"Collectors",oCollector);
}

for (;i<maxDust;i++) {
	dist = irandom_range(0,1000);
    dir = random(360);
	instance_create_layer(midX+lengthdir_x(dist, dir), midY+lengthdir_y(dist, dir), "Dust",oDust);
}



