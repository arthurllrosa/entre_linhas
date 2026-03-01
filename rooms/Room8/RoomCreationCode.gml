if (obj_musicbutton.musica)
{
	if(!audio_is_playing(snd_music5))
	{
		audio_play_sound(snd_music5, 1, 0)
	}
}

	layer_sequence_create("sq_liquido", obj_player.x - 480, 0, Sequence1)
