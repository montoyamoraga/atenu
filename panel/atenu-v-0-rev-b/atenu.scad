// atenu.scad

$fn = 32;

include <./atenu_panel.scad>

// el panel se exporta con la cara frontal contra la cama de la
// impresora, para que el frente quede con la textura de la cama.
// se gira 180 grados en torno al eje y (no se refleja con mirror,
// que invertiria izquierda y derecha) y se corre de vuelta a x >= 0
// y z >= 0. los rebajes de los jacks quedan abiertos hacia la cama
translate([MODULO_ANCHO * ATENU_HP, 0, ATENU_PANEL_PROFUNDIDAD])
  rotate([0, 180, 0])
    atenu_panel();
