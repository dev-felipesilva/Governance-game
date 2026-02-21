var chao = place_meeting(x, y + 1, o_Block);


if (place_meeting(x+1, y, oEnemy_collision) or place_meeting(x - 1, y, oEnemy_collision)) {
	direction += 180;
}

if (direction == 0) {
	image_xscale = 1;
}

if (direction == 180) {
	image_xscale = -1;
}

if (o_Player.y < y) {
	if (place_meeting(x, y - 1, o_Player)) {
		if (o_Player.veloc_vertical > 0) {
			o_Player.veloc_vertical = 0;
			o_Player.veloc_vertical -= o_Player.jump;
			instance_destroy();
		}
	}
}

if (!chao) {
	veloc_vertical += grav;
}