distancia = 50;
vel = obj_player.max_vel + .5;

magnetismo = function (){
    if (instance_exists(obj_player)) {
	    var _dist_player = point_distance(x, y, obj_player.x, obj_player.y)
        var _dir_player = point_direction(x, y, obj_player.x, obj_player.y)
        
        if (_dist_player < distancia) {
            	speed = vel;
                direction = _dir_player;
            }else {
            	speed = 0;
            }
    }
}