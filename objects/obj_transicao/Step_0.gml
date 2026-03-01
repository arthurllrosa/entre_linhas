/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if (entrando)
{

	img += img_speed

	if (img - img_num > cols + 1)
	{
		room_goto_next()	
		entrando = false
	}
}
else
{
	img -= img_speed
	if (img < -5)
	{
		instance_destroy()
	}
}