estado();

depth = -bbox_bottom;

if (dano) {
	timer_dano++
    if (timer_dano > tempo_dano) {
    	timer_dano = 0;
        dano = false;
    }
}

//show_debug_message(string(estado))