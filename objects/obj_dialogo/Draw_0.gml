draw_set_font(ft_2);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// --- CONFIGURACOES DE TAMANHO ---
var escala = 0.5
var largura_caixa = 200;
var espacamento = 20;
var margem = 1;
// --------------------------------

// Calcula o tamanho real da caixa baseado na escala
var caixa_w = largura_caixa * escala;
var caixa_h = (string_height_ext(texto_atual, espacamento, largura_caixa) * escala) + (margem * 2);

// Desenha o fundo preto
draw_set_color(c_black);
draw_set_alpha(0.8);
draw_rectangle(x - (caixa_w/2) - margem, y - caixa_h - 20, x + (caixa_w/2) + margem, y - 20, false);

// Desenha a borda branca
draw_set_color(c_white);
draw_set_alpha(1);
draw_rectangle(x - (caixa_w/2) - margem, y - caixa_h - 20, x + (caixa_w/2) + margem, y - 20, true);

// Desenha o texto escalonado usando o texto_atual (maquina de escrever)
draw_text_ext_transformed(x, y - (caixa_h/2) - 20, texto_atual, espacamento, largura_caixa, escala, escala, 0);