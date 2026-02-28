if (keyboard_check_pressed(ord("X")) && !instance_exists(obj_dialogo)) {

    // 1. Cria o diálogo
    var novo_dialogo = instance_create_layer(x, y, "Instances", obj_dialogo);

    // 2. Define o alvo (este NPC)
    novo_dialogo.alvo = id;

    // 3. DEFINE O TEXTO DESTE NPC ESPECÍFICO
    novo_dialogo.texto_completo = "Se voce fechar os olhos aqui dentro, voce acorda la fora?";
}