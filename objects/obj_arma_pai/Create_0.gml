image_xscale = .5
image_yscale = .5

atirar = false;

delay_tiro = 0;

empunhando = noone;

delay_pega = 0;

atirando = function(){
    delay_tiro--
    if (atirar) {
        if (delay_tiro <= 0) {
            delay_tiro = espera_tiro * minutagem();
            
            for (var i = 0; i < quantidade_tiro; i++) {
                var _ang = angulo_tiro / 2
                var _val = angulo_tiro / (quantidade_tiro - tiros_multiplos);
                var _dir = -_ang + (i * _val)
                
                var _x = lengthdir_x(sprite_height, image_angle + 90 + _dir);
                var _y = lengthdir_y(sprite_height, image_angle + 90 + _dir);
        	    var _tiro = instance_create_layer(x + _x, y + _y, layer, sprite_tiro);
                _tiro.speed = velocidade_tiro;
                var _tiro_radial = noone ;
                if (tiro_radial) _tiro_radial = _dir
                _tiro.direction = image_angle + 90 + random_range(-dispersao, dispersao) + _tiro_radial;	
            }
            

            
            if (empunhando) {
                var _velh = lengthdir_x(knockback, image_angle - 90);
                var _velv = lengthdir_y(knockback, image_angle - 90);
                empunhando.velh = _velh
                empunhando.velv = _velv
            }
        }
    }
}


perdendo_velocidade = function(){
    if (speed > 0) {
        quica_parade()
    	speed *= .9
        if (speed <= .1) {
        	speed = 0;
        }
    }
}

quica_parade = function(){
    if (place_meeting(x + hspeed, y, obj_colisor)) hspeed *= -1
    if (place_meeting(x, y + vspeed, obj_colisor)) vspeed *= -1

}
