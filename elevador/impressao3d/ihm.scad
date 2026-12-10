// IHM compacta do mini elevador: LCD, joystick, indicador, tres PB-02 e AV19R.
// Servo integrado por baixo da tampa em 10/12/2026. Sem LED extra.
// Protoboards, entradas de alimentacao e USB na caixa. A parede direita se
// aparafusa na flange da base da torre (ver comum.scad) e deixa passar os cabos.
//
// Usada por elevador.scad. Sozinha: openscad -D "part=\"ihm_caixa\"" ihm.scad
// Pecas: ihm_fundo, ihm_parede_frente, ihm_parede_tras, ihm_parede_esq,
// ihm_parede_dir, ihm_tampa, ponteiro, ihm_montagem (indicador = vista explodida)
// (ihm_caixa = fundo e paredes montados, so para visualizar)
//
// Unidades em mm. X = largura, Y = frente(-)/fundo(+), Z = altura.
// COTAS DOS MODULOS SAO NOMINAIS: conferir com as pecas reais antes de imprimir.

include <comum.scad>

part = "ihm_montagem";

$fn = 64;
eps = 0.01;

// ---------- Caixa ----------
box_x   = ihm_box_x;
box_y   = ihm_box_y;
box_h   = ihm_box_h;    // altura da caixa sem a tampa
wall    = 2.5;
floor_t = 2.5;
box_r   = 6;
boss_d  = 8;
boss_in = 7;            // centro dos pilares a partir da borda externa
pilot_d = 2.8;          // M3 abre rosca no pilar
pass_d  = 3.4;          // M3 passante

// ---------- Protoboards no fundo (encaixe com borda) ----------
bb_gap  = 0.6;
bb_rim  = 2;
bb1 = [83, 55];  bb1_c = [-28, -28];   // 400 pontos: placa STM32 (USB na parede esquerda)
bb2 = [47, 35];  bb2_c = [ 45, -32];   // 170 pontos: conversor de nivel; L298N atras, a direita

// ---------- Furos das paredes ----------
usb_w = 14;  usb_z0 = 13;  usb_z1 = 25;   // USB da placa, parede esquerda
dc_d  = 11;  dc_z = 15;                    // jaques P4 de painel, parede de tras
dc_x  = [-50, -28];                        // 5 V e alimentacao do motor

// ---------- Tampa: painel de comando (LCD, joystick e indicador) ----------
lid_t    = 3;
lcd_c    = [-25, -23];
lcd_win  = [72, 25];      // abertura para o modulo do LCD 1602
lcd_sp   = [75, 31];      // furos do LCD 1602 (80 x 36)
lcd_h    = 4;             // pilares: frente do LCD alinhada com a tampa
joy_c    = [43, -32];
joy_hole = 24;            // furo do joystick KY-023
joy_sp   = [26.5, 20.5];  // furos do KY-023 (nominal, conferir)
joy_h    = 8;
btn_d    = 16.4;         // PB-02: furo nominal 16 mm + folga diametral 0.4 mm
btn_x    = [-43, -16, 11];
btn_y    = -55;
stop_c   = [-45, 36];
stop_d   = 19.4;         // AV19R: furo nominal 19 mm + folga diametral 0.4 mm
ring_od  = 32;
ring_h   = 1.2;

// ---------- Indicador integrado a tampa: SG90 por baixo, so ponteiro por cima ----------
// 162 graus no total, 54 entre marcas. Pulsos nominais 600/1200/1800/2400 us.
// Conferir a resposta do servo real antes de montar o ponteiro.
ind_c     = [20, 48];
ind_r     = 33;
ind_ang   = [-171, -117, -63, -9];   // "?", T, 1, 2 (graus, 0 = +x)
ind_txt   = ["?", "T", "1", "2"];
ind_lab_r = 25;
sg_mount_z = -8;         // face inferior dos apoios integrados, em relacao a tampa
sg_shaft_d = 12.0;       // ressalto nominal 11.5 mm; evita tangencia com apoio em x=-6.2
sg_l = 23.2; sg_w = 12.6; sg_axis = 6.2; sg_tab_sp = 27.8; sg_horn_z = 13.5;


// ============================================================

module ihm_placa(x, y, t, r) {
    hull() for (sx = [-1, 1], sy = [-1, 1])
        translate([sx*(x/2 - r), sy*(y/2 - r), 0]) cylinder(r = r, h = t);
}

module ihm_cantos() {
    for (sx = [-1, 1], sy = [-1, 1])
        translate([sx*(box_x/2 - boss_in), sy*(box_y/2 - boss_in), 0]) children();
}

module borda_pb(tam, c) {
    translate([c[0], c[1], floor_t - eps]) difference() {
        translate([-tam[0]/2 - bb_gap - 1.5, -tam[1]/2 - bb_gap - 1.5, 0])
            cube([tam[0] + 2*bb_gap + 3, tam[1] + 2*bb_gap + 3, bb_rim]);
        translate([-tam[0]/2 - bb_gap, -tam[1]/2 - bb_gap, -1])
            cube([tam[0] + 2*bb_gap, tam[1] + 2*bb_gap, bb_rim + 2]);
    }
}

// ---------- Caixa em faces separadas ----------
// O fundo traz as quatro colunas de canto (com o canto arredondado e os furos da
// tampa). As quatro paredes sao placas retas que imprimem deitadas e encaixam no
// rebaixo das colunas; cada uma leva 4 parafusos M3 x 10 por fora, 2 em cada coluna.
// Um trilho baixo no fundo segura o pe das paredes longas.
col_k    = 12;           // lado da coluna de canto, a partir da borda externa
par_cl   = 0.3;          // folga da parede no rebaixo
trilho_h = 4;            // trilho interno do fundo
trilho_w = 2;
fz_xy    = [10, 32];     // alturas dos parafusos das paredes de frente e de tras
fz_lado  = [18, 28];     // alturas dos parafusos das paredes laterais
par_u    = box_r + (col_k - box_r)/2;   // furo das paredes, a partir do canto
par_h    = box_h - floor_t;

assert(abs(cabo_y - ihm_cy) + cabo_w/2 < box_y/2 - col_k,
       "Passagem dos cabos invade a coluna de canto");
for (y = junta_y) assert(abs(y - cabo_y) > cabo_w/2 + pass_d/2,
                        "Passagem dos cabos invade um parafuso da juncao");

// Placa de cada parede no lugar. lado: "frente", "tras", "esq", "dir".
module parede_placa(lado, folga = 0, extra = 0) {
    lx = box_x - 2*box_r - 2*par_cl;
    ly = box_y - 2*box_r - 2*par_cl;
    if (lado == "frente") translate([-lx/2, -box_y/2, floor_t]) cube([lx, wall + folga, par_h + extra]);
    if (lado == "tras")   translate([-lx/2, box_y/2 - wall - folga, floor_t]) cube([lx, wall + folga, par_h + extra]);
    if (lado == "esq")    translate([-box_x/2, -ly/2, floor_t]) cube([wall + folga, ly, par_h + extra]);
    if (lado == "dir")    translate([box_x/2 - wall - folga, -ly/2, floor_t]) cube([wall + folga, ly, par_h + extra]);
}

// Furos dos parafusos parede-coluna: d passante na parede, piloto na coluna.
module parede_furos(d, prof) {
    for (sx = [-1, 1], z = fz_xy, sy = [-1, 1])
        translate([sx*(box_x/2 - par_u), sy*(box_y/2 + 1), z]) rotate([sy*90, 0, 0]) cylinder(d = d, h = prof + 1);
    for (sy = [-1, 1], z = fz_lado, sx = [-1, 1])
        translate([sx*(box_x/2 + 1), sy*(box_y/2 - par_u), z]) rotate([0, -sx*90, 0]) cylinder(d = d, h = prof + 1);
}

// Aberturas das paredes: USB, jaques, juncao com a torre e passagem dos cabos.
module caixa_aberturas() {
    translate([-box_x/2 - 1, bb1_c[1] - usb_w/2, floor_t + usb_z0]) cube([wall + 2, usb_w, usb_z1 - usb_z0]);
    for (x = dc_x) translate([x, box_y/2 + 1, floor_t + dc_z]) rotate([90, 0, 0]) cylinder(d = dc_d, h = wall + 2);
    // juncao com a base da torre: parafusos M3 por dentro e passagem dos cabos
    for (y = junta_y) translate([box_x/2 - wall - 1, y - ihm_cy, junta_z]) rotate([0, 90, 0]) cylinder(d = pass_d, h = wall + 2);
    translate([box_x/2 - wall - 1, cabo_y - ihm_cy - cabo_w/2, cabo_z0]) cube([wall + 2, cabo_w, cabo_z1 - cabo_z0]);
}

module ihm_fundo() {
    lx = box_x - 2*col_k;  ly = box_y - 2*col_k;
    yi = box_y/2 - wall - par_cl;  xi = box_x/2 - wall - par_cl;
    difference() {
        union() {
            ihm_placa(box_x, box_y, floor_t, box_r);
            // colunas de canto
            intersection() {
                ihm_placa(box_x, box_y, box_h, box_r);
                for (sx = [-1, 1], sy = [-1, 1])
                    translate([sx*(box_x/2 - col_k/2), sy*(box_y/2 - col_k/2), box_h/2]) cube([col_k, col_k, box_h], center = true);
            }
            // trilhos internos ao pe das paredes
            for (sy = [-1, 1]) translate([-lx/2, sy > 0 ? yi - trilho_w : -yi, floor_t - eps]) cube([lx, trilho_w, trilho_h]);
            for (sx = [-1, 1]) translate([sx > 0 ? xi - trilho_w : -xi, -ly/2, floor_t - eps]) cube([trilho_w, ly, trilho_h]);
            borda_pb(bb1, bb1_c);
            borda_pb(bb2, bb2_c);
        }
        // rebaixo das paredes nas colunas
        for (l = ["frente", "tras", "esq", "dir"]) parede_placa(l, par_cl, 1);
        ihm_cantos() translate([0, 0, box_h - 12]) cylinder(d = pilot_d, h = 13);
        parede_furos(pilot_d, col_k);
    }
}

module ihm_parede(lado) {
    difference() {
        parede_placa(lado);
        caixa_aberturas();
        parede_furos(pass_d, wall + 1);
    }
}

// Caixa montada (fundo e quatro paredes), usada na montagem e no manual.
module ihm_caixa() {
    ihm_fundo();
    for (l = ["frente", "tras", "esq", "dir"]) ihm_parede(l);
}

// Fundo, paredes e parafusos afastados, para o manual.
module ihm_caixa_explodida() {
    color("gainsboro") ihm_fundo();
    color("darkorange") {
        translate([0, -45, 0]) ihm_parede("frente");
        translate([0, 45, 0]) ihm_parede("tras");
        translate([-45, 0, 0]) ihm_parede("esq");
        translate([45, 0, 0]) ihm_parede("dir");
    }
}

// Paredes para imprimir: deitadas, face de fora na mesa.
module ihm_parede_impressao(lado) {
    if (lado == "frente") rotate([90, 0, 0]) translate([0, box_y/2, -floor_t]) ihm_parede("frente");
    if (lado == "tras")   rotate([-90, 0, 0]) translate([0, -box_y/2, -floor_t]) ihm_parede("tras");
    if (lado == "esq")    rotate([0, -90, 0]) translate([box_x/2, 0, -floor_t]) ihm_parede("esq");
    if (lado == "dir")    rotate([0, 90, 0]) translate([-box_x/2, 0, -floor_t]) ihm_parede("dir");
}

module pilares(c, sp, h) {
    for (sx = [-1, 1], sy = [-1, 1]) translate([c[0] + sx*sp[0]/2, c[1] + sy*sp[1]/2, -h])
        difference() { cylinder(d = 6, h = h + eps); translate([0, 0, -1]) cylinder(d = 2.5, h = h); }
}

module legenda(t, pos, size = 4) {
    translate([pos[0], pos[1], lid_t - 0.6]) linear_extrude(1)
        text(t, size = size, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
}

// Tampa modelada com a face de cima em z = lid_t e pilares para baixo.
module ihm_tampa() {
    difference() {
        union() {
            ihm_placa(box_x, box_y, lid_t, box_r);
            pilares(lcd_c, lcd_sp, lcd_h);
            pilares(joy_c, joy_sp, joy_h);
            translate([ind_c[0], ind_c[1], 0]) servo_apoios();
        }
        ihm_cantos() translate([0, 0, -1]) cylinder(d = pass_d, h = lid_t + 2);
        translate([lcd_c[0] - lcd_win[0]/2, lcd_c[1] - lcd_win[1]/2, -1]) cube([lcd_win[0], lcd_win[1], lid_t + 2]);
        translate([joy_c[0], joy_c[1], -1]) cylinder(d = joy_hole, h = lid_t + 2);
        for (x = btn_x) translate([x, btn_y, -1]) cylinder(d = btn_d, h = lid_t + 2);
        translate([stop_c[0], stop_c[1], -1]) cylinder(d = stop_d, h = lid_t + 2);
        // legenda gravada
        for (i = [0:2]) legenda(["T", "1", "2"][i], [btn_x[i], btn_y + 13], 4);
        legenda("PARADA", [stop_c[0], stop_c[1] - 21], 3.5);
        legenda("SELECIONA / CONFIRMA", [joy_c[0], joy_c[1] + 19], 3.5);
        // Eixo atravessa a tampa; corpo, abas e cabo ficam dentro da IHM.
        translate([ind_c[0], ind_c[1], -1]) cylinder(d = sg_shaft_d, h = lid_t + 2);
        indicador_gravacao();
    }
}

// Dois apoios integrados na face interna da tampa. O servo entra por baixo;
// os parafusos das abas entram de baixo para cima nos furos cegos.
module servo_apoios() {
    body_c = -sg_axis + sg_l/2;
    difference() {
        union() for (s = [-1, 1])
            translate([body_c + s*sg_tab_sp/2, 0, sg_mount_z]) cylinder(d = 7.4, h = -sg_mount_z + eps);
        translate([-sg_axis, -sg_w/2, sg_mount_z - 1]) cube([sg_l, sg_w, -sg_mount_z + 2]);
        for (s = [-1, 1]) translate([body_c + s*sg_tab_sp/2, 0, sg_mount_z - eps])
            cylinder(d = 1.8, h = -sg_mount_z - 1.5);
    }
}

// Escala gravada diretamente na tampa, sem caixa ou mostrador separado.
module indicador_gravacao() {
    translate([ind_c[0], ind_c[1], 0]) {
        for (i = [0 : 3]) {
            a = ind_ang[i];
            translate([ind_lab_r*cos(a), ind_lab_r*sin(a), lid_t - 0.8])
                linear_extrude(1) text(ind_txt[i], size = 5.5, halign = "center", valign = "center",
                                       font = "Liberation Sans:style=Bold");
            rotate([0, 0, a]) translate([ind_r - 4, -0.6, lid_t - 0.8]) cube([3, 1.2, 1]);
        }
        // Um unico setor anular evita dezenas de unioes CGAL no STL da tampa.
        translate([0, 0, lid_t - 0.6]) linear_extrude(1) polygon(concat(
            [for (a = [ind_ang[0] : 2 : ind_ang[3]]) [(ind_r + 0.4)*cos(a), (ind_r + 0.4)*sin(a)]],
            [for (a = [ind_ang[3] : -2 : ind_ang[0]]) [(ind_r - 0.4)*cos(a), (ind_r - 0.4)*sin(a)]]));
    }
}
// Ponteiro: recebe o braco reto do servo num rebaixo por baixo e e preso pelo
// parafuso central, como a porta. Ponta em +x.
module ponteiro() {
    difference() {
        hull() {
            cylinder(d = 11, h = 3);
            translate([ind_lab_r - 5, 0, 0]) cylinder(d = 2.5, h = 3);
        }
        translate([0, 0, -eps]) cylinder(d = 2.4, h = 4);
        translate([0, 0, -eps]) linear_extrude(1.7) hull() {
            circle(d = 7.9);
            translate([14.5, 0]) circle(d = 5);
        }
    }
}

// Volume nominal do SG90. Abas encostam por baixo nos apoios da tampa.
module indicador_servo() {
    color("royalblue") translate([-sg_axis + 0.2, -sg_w/2 + 0.2, sg_mount_z - 15.9])
        cube([sg_l - 0.4, sg_w - 0.4, 22.7]);
    color("royalblue") translate([-sg_axis - 4.3, -sg_w/2 + 0.2, sg_mount_z - 2.5])
        cube([sg_l + 8.6, sg_w - 0.4, 2.5]);
    color("dimgray") translate([0, 0, sg_mount_z + 6.8]) cylinder(d = 11.5, h = 4);
}

// p: 0 = "?", 1 = T, 2 = 1, 3 = 2.
module indicador_montado(p = 2) {
    translate([ind_c[0], ind_c[1], 0]) {
        indicador_servo();
        color("crimson") translate([0, 0, sg_mount_z + sg_horn_z])
            rotate([0, 0, ind_ang[p]]) ponteiro();
    }
}

// Servo afastado por baixo, ponteiro por cima: mostra a fixacao direta na tampa.
module indicador_explodido() {
    color("gainsboro") ihm_tampa();
    translate([ind_c[0], ind_c[1], 0]) {
        translate([0, 0, -25]) indicador_servo();
        color("crimson") translate([0, 0, 30]) rotate([0, 0, ind_ang[2]]) ponteiro();
        body_c = -sg_axis + sg_l/2;
        color("gold") for (s = [-1, 1]) translate([body_c + s*sg_tab_sp/2, 0, -44]) {
            cylinder(d = 3.2, h = 1.5);
            cylinder(d = 1.8, h = 7);
        }
    }
}

module tampa_impressao() translate([0, 0, lid_t]) rotate([180, 0, 0]) ihm_tampa();
module ponteiro_impressao() rotate([180, 0, 0]) translate([0, 0, -3]) ponteiro();

module anel_parada() {
    difference() {
        cylinder(d = ring_od, h = ring_h);
        translate([0, 0, -eps]) cylinder(d = stop_d, h = ring_h + 2*eps);
    }
}

// Envelopes nominais, incluindo porcas. Conferir profundidade com fios soldados.
module botoes_montados() {
    for (x = btn_x) translate([x, btn_y, 0]) {
        color("dimgray") translate([0,0,-20]) cylinder(d=16,h=20+lid_t);
        color("silver") translate([0,0,-3]) cylinder(d=22,h=3,$fn=6);
        color("silver") translate([0,0,lid_t]) cylinder(d=20,h=2);
        color("limegreen") translate([0,0,lid_t+2]) cylinder(d=12.9,h=3);
    }
    translate([stop_c[0],stop_c[1],0]) {
        color("dimgray") translate([0,0,-37]) cylinder(d=19,h=37+lid_t+ring_h);
        color("silver") translate([0,0,-3]) cylinder(d=24,h=3,$fn=6);
        color("gold") translate([0,0,lid_t]) anel_parada();
        color("silver") translate([0,0,lid_t+ring_h]) cylinder(d=22,h=2.5);
    }
}

module ihm_montagem(detalhe = false) {
    color("slategray") ihm_caixa();
    // Renderizar so a tampa elimina artefatos das letras na previa detalhada.
    translate([0, 0, box_h]) color("lightsteelblue")
        if (detalhe) render(convexity = 10) ihm_tampa(); else ihm_tampa();
    color("white") {
        translate([bb1_c[0] - bb1[0]/2, bb1_c[1] - bb1[1]/2, floor_t]) cube([bb1[0], bb1[1], 8.5]);
        translate([bb2_c[0] - bb2[0]/2, bb2_c[1] - bb2[1]/2, floor_t]) cube([bb2[0], bb2[1], 8.5]);
    }
    color("black") translate([bb1_c[0] - 53/2 - 12, bb1_c[1] - 10.5, floor_t + 17]) cube([53, 21, 1.6]);
    color("crimson") translate([bb2_c[0] - 18, bb2_c[1] - 10, floor_t + 17]) cube([20, 20, 1.6]);
    color("purple") translate([bb2_c[0] + 6, bb2_c[1] - 7, floor_t + 17]) cube([14, 13, 1.6]);
    translate([0, 0, box_h]) {
        color("darkgreen") translate([lcd_c[0] - 40, lcd_c[1] - 18, -lcd_h - 1.6]) cube([80, 36, 1.6]);
        color("dimgray") translate([lcd_c[0] - 35.5, lcd_c[1] - 12, -lcd_h]) cube([71, 24, lcd_h + lid_t]);
        color("darkgreen") translate([joy_c[0] - 17, joy_c[1] - 13, -joy_h - 1.6]) cube([34, 26, 1.6]);
        color("black") translate([joy_c[0], joy_c[1], -joy_h]) cylinder(d = 16, h = joy_h + lid_t + 2);
        color("black") translate([joy_c[0], joy_c[1], lid_t + 2]) cylinder(d = 22, h = 8);
        indicador_montado();
        botoes_montados();
    }
}

if (part == "ihm_caixa") ihm_caixa();
else if (part == "ihm_fundo") ihm_fundo();
else if (part == "ihm_parede_frente") ihm_parede_impressao("frente");
else if (part == "ihm_parede_tras") ihm_parede_impressao("tras");
else if (part == "ihm_parede_esq") ihm_parede_impressao("esq");
else if (part == "ihm_parede_dir") ihm_parede_impressao("dir");
else if (part == "ihm_tampa") tampa_impressao();
else if (part == "ihm_montagem") ihm_montagem(true);
else if (part == "indicador") indicador_explodido();
else if (part == "anel_parada") anel_parada();
else if (part == "ponteiro") ponteiro_impressao();
