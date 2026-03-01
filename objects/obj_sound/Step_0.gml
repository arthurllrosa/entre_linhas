/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor










audio_stop_sound(snd_music1)

if (!audio_is_playing(snd_music2))
{
	if (obj_musicbutton.musica) 
	{
		audio_stop_all()
		audio_play_sound(snd_music2, 1, false)
	}
}






obj_musicbutton.y +=10000