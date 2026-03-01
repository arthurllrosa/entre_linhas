/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
var _pitch = random_range(0.8, 1.2)

if (grav_dir = -1)
{
	image_yscale = -1
}
else 
{
	image_yscale = 1
}
var chao_obj;

if (global.world == 1) {
    chao_obj = obj_chao
} else {
    chao_obj = obj_chao_1;
}

var spike_obj;

if (global.world == 1) {
    spike_obj = obj_spike;
} else {
    spike_obj = obj_spike_1;
}
if (place_meeting(x, y, obj_liquido))
{
	dead = true
}
if (dead) {
	if (!audio_is_playing(sfx_death))
	{
		audio_play_sound(sfx_death, 20, 0, , ,)
	}
    death_timer--;
	sprite_index = spr_explosao
    if (death_timer <= 0) {
        room_restart();
	
	
    }

    exit; // impede movimento enquanto morto
}
if (place_meeting(x, y, spike_obj)) {
    dead = true;
    death_timer = 30; 
}
if (y >= 800)
{
	dead = true;
	death_timer = 30;
}
// INPUT HORIZONTAL
hspd = 0;

if (keyboard_check(ord("D")) or keyboard_check(vk_right)) {
    hspd = vel;
	sprite_index = spr_player_run
	image_xscale = 1
}

if (keyboard_check(ord("A")) or keyboard_check(vk_left)) {
    hspd = -vel;
	sprite_index = spr_player_run
	image_xscale = -1
}


// APLICA GRAVIDADE
vspd += grav * grav_dir;


// COLISÃO HORIZONTAL
if (place_meeting(x + hspd, y, chao_obj)) {
    while (!place_meeting(x + sign(hspd), y, chao_obj)) {
        x += sign(hspd);
    }
    hspd = 0;
}

x += hspd;


// COLISÃO VERTICAL
if (place_meeting(x, y + vspd, chao_obj)) {

    while (!place_meeting(x, y + sign(vspd), chao_obj)) {
        y += sign(vspd);
    }

    vspd = 0;
}

y += vspd;

// VERIFICA SE ESTÁ NO CHÃO
on_ground = place_meeting(x, y + 1, (chao_obj));


// PULO
if (place_meeting(x, y + grav_dir, obj_chao_pai)) {
    
    if (keyboard_check_pressed(vk_space)or keyboard_check_pressed(vk_up)) {
        vspd = jump_force * grav_dir;
		escx = .6
		audio_play_sound(sfx_jump, 10, 0, , ,_pitch)
		
		if (grav_dir == 1)
		{
			escy = 1.5
		}
		else
		{
			escy = -1.5
		}
    }
}

// ORB JUMP
if (place_meeting(x, y, obj_orb)) {
    
    if (keyboard_check_pressed(vk_space)) {
		obj_orb.escx = 1.5
		obj_orb.escy = 1.5
		
		audio_play_sound(sfx_obr, 10, 0, , ,_pitch)
		
		if (sign(grav_dir) = 1){
			
        vspd = jump_force * 1.3;
		
		}
				if (sign(grav_dir) = -1)
				{
					vspd = jump_force * -1.15;
				}
					
    }
}

	if (keyboard_check_pressed(ord("E")) or mouse_check_button_pressed(mb_left) or keyboard_check_pressed(ord("Z"))) {

    global.world = 1 - global.world;
    sprite_index = spr_player_troca
	audio_play_sound(sfx_switch, 100, 0)
    }
    
	


	if  hspd == 0
{
	sprite_index = spr_player_idle
	
}

if (keyboard_check_pressed(vk_f1))
{
	room_goto(Room6)
}

if (keyboard_check_pressed(ord("F")))
{
	global.shake = !global.shake
}
