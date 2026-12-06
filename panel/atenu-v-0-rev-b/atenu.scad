// atenu.scad

$fn = 32;

include <./atenu_panel.scad>

// el panel se exporta con la cara frontal hacia arriba. asi los
// rebajes de los jacks quedan abiertos hacia arriba y no hay voladizos:
// con el frente contra la cama, el techo de cada rebaje (donde apoya la
// tuerca) quedaba impreso en el aire
atenu_panel();
