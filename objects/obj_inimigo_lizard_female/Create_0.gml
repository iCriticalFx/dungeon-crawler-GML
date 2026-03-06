event_inherited();

randomize();

vida_max = 10;
vida_atual = vida_max;

estado = noone;

saturacao = 0;

destino_x = x;
destino_y = y;

velh = 0
velv = 0
vel = 1;

alvo = noone;
alvo_dir = 0;

duracao_ataque = .6;
tempo_ataque = duracao_ataque;

timer_dano = 0;
tempo_dano = minutagem(.1);

tempo_estado_dano = minutagem(.25);
timer_estado_dano = tempo_estado_dano;

sprite = sprite_index;
xscale = 1;
yscale = 1;

tempo_estado = minutagem(1) * irandom_range(1, 5)

muda_estado = function (state){
    tempo_estado--
    if (tempo_estado <= 0) {
    	estado = state[irandom(array_length(state)-1)]
        tempo_estado = minutagem(1) * irandom_range(1, 1)
    }    
}
muda_sprite = function (sprite){
    if (sprite_index != sprite) {
        sprite_index = sprite	
    }    
}

desenha_sprite = function (){
    if (dano) {
    	shader_set(sh_branco);
        draw_sprite_ext(sprite, image_index, x, y, xscale, yscale, image_alpha, image_blend, image_alpha);	
        shader_reset();
    }else {
        draw_sprite_ext(sprite, image_index, x, y, xscale, yscale, image_alpha, image_blend, image_alpha);	
    }
}

desenha_sombra = function (){
    draw_sprite_ext(spr_sombra, 0, x, y, .25, .25, 0, c_white, .25);
}

campo_visao = function (largura, altura, xscale){
    var _x1, _y1, _x2, _y2;
    _x1 = x;
    _y1 = y + altura/2 - sprite_height/3;
    _x2 = _x1 + largura * xscale;
    _y2 = _y1 - altura;
    
    // DESENHANDO A VISAO DO INIMIGO
    draw_rectangle(_x1, _y1, _x2, _y2, false);
    
    var _alvo = collision_rectangle(_x1, _y1, _x2, _y2, obj_player, 0, 1)
    return _alvo
}

estado_parado = function (){
    muda_sprite(sprite_idle);

    velh = 0;
    velv = 0;
    
    alvo = campo_visao(larg_visao, sprite_height * alt_visao, xscale);
    if (alvo) {
    	estado = estado_perseguicao;
    }
    muda_estado([estado_passeando, estado_parado])
    //show_debug_message("PARADO")
}
estado_passeando = function (){
    muda_sprite(sprite_run);
    
    var _dist = point_distance(x, y, destino_x, destino_y);
    if (_dist < 100) {
        destino_x = random(room_width);
        destino_y = random(room_height);    	
    }
    var _dir = point_direction(x, y, destino_x, destino_y);
    if (velh != 0) {
    	xscale = sign(velh);
    }
    velh = lengthdir_x(vel, _dir)
    velv = lengthdir_y(vel, _dir)
    
    alvo = campo_visao(larg_visao, sprite_height * alt_visao, xscale);
    if (alvo) {
    	estado = estado_perseguicao;
    }
    
    muda_estado([estado_parado, estado_passeando]);
    //show_debug_message("PASSEANDO");
}
estado_perseguicao = function (){
    muda_sprite(sprite_run);
    if (instance_exists(alvo)) {
        var _dir = point_direction(x ,y, alvo.x, alvo.y);
        velh = lengthdir_x(vel, _dir);
        velv = lengthdir_y(vel, _dir);
    	
        var _dist = point_distance(x, y, alvo.x, alvo.y)
        if (_dist < larg_visao / 2) {
        	estado = estado_prepara_ataque;
        }
        if (_dist > larg_visao * 2) {
        	alvo = noone;
        }
        
    }else {
    	muda_estado([estado_parado, estado_passeando]);
    }
    //show_debug_message("PERSEGUINDO");
}
estado_prepara_ataque = function (){
    if (saturacao < 1) {
        saturacao += delta_time / 1000000;	
    }
    image_speed = saturacao
    
    muda_sprite(sprite_idle);
    velh = 0;
    velv = 0;
    
    image_blend = make_color_hsv(255, saturacao * 255, 255)
    
    if (saturacao >= 1) {
    	estado = estado_ataque;
        alvo_dir = point_direction(x, y, alvo.x, alvo.y);
        saturacao = 0;
        image_speed = 1;
        image_blend = c_white;
    }
    show_debug_message(saturacao)
    //show_debug_message("PREPARA ATAQUE");
}
estado_ataque = function (){
    
    tempo_ataque -= delta_time / 1000000;
    
    velh = lengthdir_x(vel * 3 , alvo_dir);
    velv = lengthdir_y(vel * 3 , alvo_dir);
    
    if (tempo_ataque <= 0) {
    	estado = estado_parado;
        tempo_ataque = duracao_ataque;
    }
    //show_debug_message("ATAQUE");
}
estado_dano = function (){
    timer_estado_dano--;
    
    velh = lengthdir_x(1 , p_dir);
    velv = lengthdir_y(1 , p_dir);
    
    if (timer_estado_dano <= 0) {
        if (vida_atual <= 0) {
            instance_create_layer(x, y, "Inimigos", objeto_morte) 
            instance_destroy();
        	//estado = estado_morto;
        }else {
    	    estado = estado_parado;
            timer_estado_dano = tempo_estado_dano;
        }
    }
}

estado_morto = function (){
    //image_speed = 0;
    //velh = 0;
    //velv = 0;
    //
    //image_alpha -= delta_time / 500000
    //if (image_alpha <= 0) {
    	//instance_destroy();
        //dropa_loot(0);
    //}
}

leva_dano = function (_dano){
    if (estado != estado_morto) {
        estado = estado_dano;
        if (_dano == undefined) {
    	    vida_atual -= 1;
        }else {
    	    vida_atual -= _dano;
        }
        dano = true;
    }        	
}


estado = estado_parado;