//draw_set_color(c_white);
//draw_text(room_width/2,room_height/2,loading);


recCol = c_blue;
//Game Text
draw_rectangle_color(10,10,80,30,recCol,recCol,recCol,recCol,0)
//draw_text(60,60,"Collected: " + string(global.collected));
draw_text(10,10,instance_number(oDust));


//Fade Thing

/*
var _x   = room_width/2, // X Position
    _y   = room_height/2, // Y Position
    _r   = 400, // Radius
    _d   = 200, // Glow Distance (Outwards)
    _c1  = c_black, // Inner Color
    _c2  = c_black, // Outer Color
    _a1  = 0.1, // Inner Alpha
    _a2  = 1, // Outer Alpha
    _q   = 64,          // Quality (Amount of segments)
    _dir = 0;           // Direction (For drawing the circle)

draw_primitive_begin(pr_trianglefan);
draw_vertex_color(_x,_y, _c1, _a1);

repeat (_q + 1)
{
    draw_vertex_color(_x + lengthdir_x(_r, _dir),_y + lengthdir_y(_r, _dir), _c1, _a1);
    _dir += 360 / _q;
}

draw_primitive_end();

draw_primitive_begin(pr_trianglestrip);

repeat (_q + 1)
{
    draw_vertex_color(_x + lengthdir_x(_r, _dir),     _y + lengthdir_y(_r, _dir),      _c1, _a1);
    draw_vertex_color(_x + lengthdir_x(_r + _d, _dir),_y + lengthdir_y(_r + _d, _dir), _c2, _a2);
    _dir += 360 / _q;
}

draw_primitive_end();