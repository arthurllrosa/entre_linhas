/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if (!audio_is_playing(sfx_tremor))
{
	audio_play_sound(sfx_tremor, 50, 0)
}
if (audio_is_playing(sfx_tremor))exit;
if (!audio_is_playing(snd_music5))
{
	if (obj_musicbutton.musica)
	{
	audio_play_sound(snd_music5, 1, false, , , ,)
	}
}