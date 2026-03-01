/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
tamanho = sprite_get_width(spr_transicao)

cols = ceil(room_width / tamanho)

lins = ceil(room_height / tamanho)

img = 0

img_speed = sprite_get_speed(spr_transicao) /game_get_speed(gamespeed_fps)

img_num = sprite_get_number(spr_transicao) - 1

entrando = true