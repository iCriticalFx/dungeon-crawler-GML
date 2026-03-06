function key_up(){
    return keyboard_check(vk_up) or
           keyboard_check(ord("W"));
}
function key_down(){
    return keyboard_check(vk_down) or
           keyboard_check(ord("S"));
}
function key_left(){
    return keyboard_check(vk_left) or
           keyboard_check(ord("A"));
}
function key_right(){
    return keyboard_check(vk_right) or
           keyboard_check(ord("D"));
}
function key_fire(){
    return mouse_check_button_pressed(mb_left);
}