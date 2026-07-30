if (instance_exists(objPlayer)) {
    if (distance_to_object(objPlayer) < 300) {
        move_towards_point(objPlayer.x, objPlayer.y, spd);
		if (place_meeting(x, y, objPlayer)) {
			audio_play_sound(sndChickentree, 0, false);
			show_message("!Game over!");
			room_goto(cenaInicialTeste);
			}
    } else {
        dir_timer++;
        if (dir_timer >= room_speed * 2) {
            direction = choose(0, 90, 180, 270);
            dir_timer = 0;
        }
        speed = 1;
        if (place_meeting(x + lengthdir_x(speed, direction),
                          y + lengthdir_y(speed, direction),
                          objParede))
        {
            direction = choose(0, 90, 180, 270);
            dir_timer = 0;
        }
    }
}
