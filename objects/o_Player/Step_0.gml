var chao = place_meeting(x, y + 1, o_Block);

var esquerda = keyboard_check(vk_left);
var direita = keyboard_check(vk_right);
var pular = keyboard_check(vk_up);
var avanco_h = (direita - esquerda) * veloc_h_max;
veloc_horizontal = lerp(veloc_horizontal,avanco_h,veloc);

if (abs(veloc_horizontal) < 0.6) {
	veloc_horizontal = 0;
}

if (veloc_horizontal < 0) {
	image_xscale = -1;
}

if (veloc_horizontal > 0){
	image_xscale = 1;
}

if (instance_exists(o_Enemy) && !y < o_Enemy.y) {
	if (place_meeting(x, y, o_Enemy)) {
		if (!veloc_vertical > 0){
			room_restart();
		}
	}
}

if(!chao) {
	if (veloc_vertical < 0){
		sprite_index = spr_player_jump;
	}
	else if (veloc_vertical > 0) {
		sprite_index = spr_player_fall;
	}
	veloc = veloc_ar;
	veloc_vertical += grav;
}
else {
	if (veloc_horizontal = 0){
		sprite_index = spr_player;
	}
	else if (veloc_horizontal != 0){
		sprite_index = spr_player_run;
	}
	veloc = veloc_chao;
}

if(chao && pular ) {
	veloc_vertical += -jump;
}

veloc_horizontal = clamp(veloc_horizontal, -veloc_h_max, veloc_h_max);

if place_meeting(x,y, o_Flag) or place_meeting(x,y, o_Flag_inv)
{
	room_goto_next()
}

if place_meeting(x,y, o_Spike)
{
	room_restart()
}
