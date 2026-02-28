// 1. Segue o alvo
if (instance_exists(alvo)) {
    x = alvo.x;
    y = alvo.y - 10;
}

// 2. Efeito de Maquina de Escrever
if (caractere_atual < string_length(texto_completo)) {
    caractere_atual += velocidade_maquina;
    texto_atual = string_copy(texto_completo, 1, floor(caractere_atual));
}
// 3. NOVO: Se acabou de escrever e o timer nao foi ativado ainda
else if (timer_ativo == false) {
    alarm[0] = tempo_espera; // Inicia o contador de 5 segundos
    timer_ativo = true;
}

// 4. (Opcional) Aperta X para pular o efeito de escrita
if (keyboard_check_pressed(ord("X"))) {
    if (caractere_atual < string_length(texto_completo)) {
        caractere_atual = string_length(texto_completo);
        texto_atual = texto_completo;
    }
}