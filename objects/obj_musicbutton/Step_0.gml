/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
image_xscale = lerp(image_xscale, escx, .3)
image_yscale = lerp( image_yscale, escy, .3)
image_index = musica
if (!audio_is_playing(snd_music1)){
if (musica == true)
	{
		
			audio_play_sound(snd_music1, 1, true)
		
		
	}
}
	if (musica == 0)
		{
			 audio_stop_sound(snd_music1)
		}