/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
if (other.grav_dir != -1) {

    other.grav_dir = -1;
    other.vspd = 0;

    // empurra levemente para fora do chão
    while (place_meeting(other.x, other.y, obj_chao_pai)) {
        other.y -= 1;
    }

  
}
