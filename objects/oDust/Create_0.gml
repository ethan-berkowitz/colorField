randomize();

//Random Starting Direction

ranSpd = global.dustSpd;
ranX = random_range(-ranSpd,ranSpd);
ranY = random_range(-ranSpd,ranSpd);

midX = room_width/2;
midY = room_height/2;


counter = 0;

scale = random_range(0.25,1)
scale_multi = 1;

spd = 10;
divspd = 10;


depth = 0;

color_change = 5;
color_array = [c_white, c_blue, c_orange, c_purple, c_red, c_teal,c_green];
random_line = irandom_range(0,99);
move_to_center = -1;
move_to_mouse = -1;
lines_toggle = -1;
fade_toggle = -1;
scatter = 1000;
rainbow_toggle = -1;
star_id = 0;
next_point = 0;
follow_toggle = -1;
triangle_toggle = -1;
tri_number = 10;
tri_n = int64(9999/tri_number);

image_blend = color_array[irandom_range(0,6)];