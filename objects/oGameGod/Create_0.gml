maxDust = 3000;

counter = 0;
loading = 0;
i = 0;
full = 1;
midX = room_width/2;
midY = room_height/2;

global.inst_array = [];

//window_set_cursor(cr_none);

global.collected = 0;
global.newDust = 0;

global.colDis = 100;
global.colSpd = 10;
global.dustSpd = global.colSpd/2;