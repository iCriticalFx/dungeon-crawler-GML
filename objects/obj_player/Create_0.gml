velh = 0;
velv = 0;
max_vel = 2;
vel = 0;
move_dir = 0;

arma = noone;

dano = false;
vida_max = 3
vida = vida_max

xscale = 1;

tempo_invencivel = minutagem(2);

olha_mouse = function (){
    if (mouse_x > x) {
    	xscale = 1;
    }else {
    	xscale = -1;
    }
}

efeito_dano = function (){
    static _valor = -.05
    if (dano) {
        if (image_alpha <= 0) {
        	_valor *= -1
        }
        if (image_alpha > 1) {
        	_valor *= -1;
        }
    	image_alpha += _valor
    }
}

toma_dano = function (){
    if (dano == false) {
        vida--;
        dano = true;
        alarm[0] = tempo_invencivel;
    }

}

controle_player = function(){
    
    if (key_up() xor key_down() or key_left() xor key_right()) {
    	move_dir = point_direction(0, 0, (key_right() - key_left()), (key_down() - key_up()));
        vel = max_vel;
    }else {
    	vel = lerp(vel, 0, .1)
        if (vel <= .20) vel = 0;
    }
    
    velh = lengthdir_x(vel, move_dir);
    velv = lengthdir_y(vel, move_dir);
    
    
}

usa_arma = function(){
    if (arma) {
    	var _fire = mouse_check_button(mb_left)
        arma.atirar = _fire
        
        var _dir = point_direction(x, y, mouse_x, mouse_y)
        var _x = x + lengthdir_x(sprite_width /2, _dir)
        var _y = y + lengthdir_y(sprite_height /2, _dir)
        arma.x = _x
        arma.y = _y
        arma.image_angle = _dir - 90
    }
}

joga_arma = function(){
    if (arma) {
    	var _joga = keyboard_check_released(ord("G"))
        var _col;
        with (arma) {
        	_col = place_meeting(x, y, obj_colisor)
        }
        
        if (_joga and !_col) {
        	arma.speed = 4;
            arma.direction = arma.image_angle + 90;
            arma.atirar = false;
            arma.empunhando = noone;
            arma.delay_pega = minutagem(2);
            arma = noone;
        }
    }
}