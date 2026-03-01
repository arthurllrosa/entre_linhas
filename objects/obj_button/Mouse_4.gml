/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if (jogar == true)
{
	if (!instance_exists(obj_transicao))
	{
		instance_create_depth(0, 0, -100, obj_transicao)
	}
}
else
{
	game_end()
}