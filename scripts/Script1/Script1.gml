global.sonho = false

function muda_room()
{
	room_goto_next()
}

global.botao_on = false


global.chuva = 0
global.botao_sonho = 0


function sonho_morreu()
{
 layer_sequence_create("trans",0,0,sq_sonho_saindo)
}

global.potes_derrubados = 0
