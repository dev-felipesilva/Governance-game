if (place_meeting(x + veloc_horizontal, y, o_Block)) {
	while(!place_meeting(x + sign(veloc_horizontal), y, o_Block)) {
		x += sign(veloc_horizontal);
	}
	veloc_horizontal = 0;

}

if (place_meeting(x + veloc_horizontal, y, o_Ground)) {
	while(!place_meeting(x + sign(veloc_horizontal), y, o_Ground)) {
		x += sign(veloc_horizontal);
	}
	veloc_horizontal = 0;

}

x += veloc_horizontal;

if (place_meeting(x, y + veloc_vertical, o_Block)) {
	while(!place_meeting(x, y + sign(veloc_vertical), o_Block)) {
		y += sign(veloc_vertical);
	}
	veloc_vertical = 0;

}


y += veloc_vertical;
