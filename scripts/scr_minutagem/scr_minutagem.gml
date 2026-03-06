/// @description Função que pega a velocidade do jogo em FPS.
/// @param {real} [vezes] Por quantos você vai multiplicar ?
function minutagem(vezes = 1){
    return game_get_speed(gamespeed_fps) * vezes;
}




