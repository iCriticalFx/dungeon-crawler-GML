if (place_meeting(x + velh, y, obj_colisor)) {
	var _velh = sign(velh);
    while (!place_meeting(x + _velh, y, obj_colisor)) {
    	x += _velh
    }
    velh = 0;
}
x += velh;

if (place_meeting(x, y + velv, obj_colisor)) {
	var _velv = sign(velv)
    while (!place_meeting(x, y + _velv, obj_colisor)) {
    	y += _velv
    }
    velv = 0;
}
y += velv;