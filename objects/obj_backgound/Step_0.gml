/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if(global.world == 0)
{
	layer_set_visible("Tiles", false)
	layer_set_visible("Assets", false)
	layer_set_visible("Backgrounds_2", false)
	layer_set_visible("Backgrounds_1", false)
}
if(global.world == 1)
{
	layer_set_visible("Tiles", true)
	layer_set_visible("Assets", true)
	layer_set_visible("Backgrounds_2", true)
	layer_set_visible("Backgrounds_1", true)
}
