/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
// Movimento
vel = 4;
hspd = 0;

// Pulo e gravidade
vspd = 0;
grav = 0.5;
jump_force = -10;

// Controle de chão
on_ground = false;

if (global.y != 0)
{
	x = global.x
	y = global.y
}

dead = false;
death_timer = 0;

//inicia no mundo 1
global.world = 1

grav = 0.4;
grav_dir = 1; // 1 = normal, -1 = invertida
jump_force = -8;

escx =1
escy =1