if (instance_exists(objPlayer)) {
    if (distance_to_object(objPlayer) < 300) {
        move_towards_point(objPlayer.x, objPlayer.y, spd);
		if (place_meeting(x, y, objPlayer)) {
			show_message("O inimigo tocou no jogador!");
			room_goto(cenaInicialTeste)
			}
    } else {
        if (point_distance(x, y, destino_x, destino_y) < 4)
        {
            destino_x = x + irandom_range(-80, 80);
            destino_y = y + irandom_range(-80, 80);
        }

        move_towards_point(destino_x, destino_y, 0.5)
    }
}
