if (place_meeting(x, y + veloc_vertical, o_Block)) {
	while(!place_meeting(x, y + sign(veloc_vertical), o_Block)) {
		y += sign(veloc_vertical);
	}
	veloc_vertical = 0;

}


y += veloc_vertical;
