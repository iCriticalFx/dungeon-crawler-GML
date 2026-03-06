// Inherit the parent event
event_inherited();

espera = minutagem(.2);
vel = 0;
rot = -10;

rotacao = function(){
    image_angle += rot;
    if (espera > 0) {
    	espera--
        if (speed != 0) {
        	vel = speed
            speed = 0;
        }
    }else {
    	speed = vel;
    }
}
