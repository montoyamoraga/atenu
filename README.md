# atenu

## About

atenu is an open source hardware Eurorack dual passive attenuator module by [piruetas](https://piruetas.xyz), part of popusintes. It has two independent channels, each with an input jack, a linear potentiometer and an output jack, and needs no power. The board is made in KiCad 10 with its own local footprint, 3D model and SPICE libraries, included in each revision's `bibliotecas/` folder, and the panel is made in OpenSCAD with the shared modules from [popusintes-cajas-paneles](https://github.com/piruetasxyz/popusintes-cajas-paneles), included as a git submodule in `terceros/`. Hardware is licensed under CERN-OHL-P-2.0, and the panel and documentation under CC-BY-SA-4.0 (see [LICENSE.md](./LICENSE.md)). Documentation, schematic, board render and bill of materials (in Spanish): <https://piruetas.xyz/atenu/>.

## Acerca de

Atenuador pasivo doble eurorack de [piruetas](https://piruetas.xyz), parte de popusintes, hecho en KiCad y publicado como hardware de código abierto.

Documentación, esquemático, placa y Bill of materials: <https://piruetas.xyz/atenu/>.

## Características

- 2 canales independientes, cada uno con entrada, potenciómetro y salida.
- Potenciómetros lineales B100k de 9 mm (Alpha RD901F, de [Thonk](https://www.thonk.co.uk/)), cableados como divisor de voltaje: entrada en un extremo, GND en el otro, salida en el cursor.
- Jacks mono de 3.5 mm QingPu WQP-PJ398SM (tipo Thonkiconn). Las entradas tienen el switch a GND: sin cable enchufado, la salida queda en 0 V.
- Pasivo: no lleva header de alimentación ni consume corriente. Solo atenúa (ganancia entre 0 y 1), no amplifica ni invierte.
- Placa de 25 × 90 mm, 2 capas, solo componentes THT. Panel de 5 HP.

## Manual de uso

El manual de uso está en la [documentación](https://piruetas.xyz/atenu/#manual-de-uso).

## Revisiones

- `v0.1 rev-b`: fabricada y probada en noviembre 2026. Corrige la huella de los potenciómetros (en sentido horario sube el nivel) y agrega simulación SPICE.
- `v0.1 rev-a`: fabricada en octubre 2026 en JLCPCB, probada y funciona, pero los potenciómetros quedaron al revés (ver errores abajo).

### Errores conocidos de rev-a

El esquemático está bien; el error está en la huella.

- **Potenciómetros al revés.** La huella `POT_TH_Alps_RK09K_Single_Vertical` calza mecánicamente con los potenciómetros Alpha RD901F, pero tiene los pads 1 y 3 intercambiados respecto a sus patas. Girando en sentido horario el cursor va hacia GND (silencio), y en antihorario hacia la entrada (volumen máximo).

Como los potenciómetros son lineales (B100k), la curva es la misma en ambos sentidos: solo cambia la dirección. No hay arreglo limpio para las placas ya fabricadas: funcionan al revés (antihorario = más volumen). Es el mismo error de suma rev-a.

### Simulación

rev-b se puede simular en KiCad (Inspeccionar → Simulador → Ejecutar). Los modelos de los conectores están en `eurorack.lib` del submódulo [popusintes-spice](https://github.com/piruetasxyz/popusintes-spice), compartido entre los módulos de popusintes, para no agregar fuentes al esquemático: J1 y J3 se comportan como osciladores senoidales de 10 Vpp (J1 a 220 Hz, J3 a 330 Hz; se cambian con `amplitud` y `frecuencia` en Sim.Params), y J2 y J4 como la entrada de 100k de otro módulo. La posición de cada potenciómetro se cambia con `pos` en Sim.Params (0 = antihorario completo, 1 = horario completo).

Con RV1 en `pos=0.75` y RV2 en `pos=0.25`, ngspice da 3.16 V y 1.05 V de pico en las salidas, para 5 V de pico en las entradas (ganancia 0.63 y 0.21; la carga de 100k baja un poco la ganancia respecto a la posición del potenciómetro).

### Cambios en rev-b

En [hardware/atenu-v-0-rev-b](./hardware/atenu-v-0-rev-b):

- Biblioteca propia `popusintes` ([bibliotecas/popusintes.pretty](./hardware/atenu-v-0-rev-b/bibliotecas/popusintes.pretty) y [bibliotecas/popusintes.3dshapes](./hardware/atenu-v-0-rev-b/bibliotecas/popusintes.3dshapes)), copiada de [popusintes-esquematicos-placas](https://github.com/piruetasxyz/popusintes-esquematicos-placas) para que el repositorio sea autocontenido, con la huella corregida `Potenciometro_Alpha_RD901F_Vertical`: misma geometría que la de rev-a, con los pads 1 y 3 intercambiados. Visto de frente con las patas hacia abajo, pad 1 = pata izquierda (antihorario, GND), pad 3 = pata derecha (horario, entrada).
- Pistas de entrada de RV1 y RV2 movidas a la pata derecha, y zonas rellenadas de nuevo. DRC sin conexiones pendientes y sin diferencias con el esquemático.
- Todo renombrado de rev-a a rev-b, incluida la carpeta de los gerbers ([hardware/atenu-v-0-rev-b-fab](./hardware/atenu-v-0-rev-b-fab)), para no pisar los archivos de rev-a. La fecha de la serigrafía es `2026-11`.
- Modelos SPICE y campos `Sim.*` en el esquemático y en la placa.
- Panel: las posiciones de los potenciómetros y jacks no cambiaron, así que el panel de rev-a se copió a `panel/atenu-v-0-rev-b` con `VERSION = "v0.1 rev-b"`.

## Estructura del repositorio

- [hardware/atenu-v-0-rev-b](./hardware/atenu-v-0-rev-b): proyecto de KiCad (esquemático y placa) de la revisión actual, los archivos fuente del diseño. Sus [bibliotecas](./hardware/atenu-v-0-rev-b/bibliotecas) incluyen la biblioteca propia `popusintes` con la huella corregida del potenciómetro. Van en el repositorio para que el proyecto de KiCad se abra sin instalar bibliotecas adicionales.
- [hardware/atenu-v-0-rev-b-fab](./hardware/atenu-v-0-rev-b-fab): gerbers y archivos de taladrado para fabricar la placa de la revisión actual.
- [hardware/atenu-v-0-rev-a](./hardware/atenu-v-0-rev-a) y [hardware/atenu-v-0-rev-a-fab](./hardware/atenu-v-0-rev-a-fab): revisión anterior, con los potenciómetros al revés.
- [panel/atenu-v-0-rev-b](./panel/atenu-v-0-rev-b): archivos fuente de OpenSCAD del panel de 5 HP para la placa rev-b. Se abre [atenu.scad](./panel/atenu-v-0-rev-b/atenu.scad).
- [panel/atenu-v-0-rev-a](./panel/atenu-v-0-rev-a): panel de 5 HP para la placa rev-a. Los agujeros son los mismos que en rev-b; solo cambia la versión grabada, que está en [versiones.scad](./panel/atenu-v-0-rev-a/versiones.scad).
- [terceros/popusintes-cajas-paneles](https://github.com/piruetasxyz/popusintes-cajas-paneles): submódulo de git con las constantes eurorack y las funciones y módulos de OpenSCAD compartidos entre las cajas y paneles de popusintes. Para clonar el repositorio con el submódulo: `git clone --recursive https://github.com/piruetasxyz/atenu.git`, o `git submodule update --init` si ya estaba clonado.
- [terceros/popusintes-spice](https://github.com/piruetasxyz/popusintes-spice): submódulo de git con los modelos SPICE compartidos entre los módulos de popusintes, que usan los campos `Sim.Library` del esquemático (con la ruta `../../terceros/popusintes-spice/`). Se clona junto con el otro submódulo.
- [docs](./docs): documentación, publicada en <https://piruetas.xyz/atenu/>. Las capturas del esquemático y de la placa, y la tabla de Bill of materials, las genera [kicad-retrata](https://github.com/piruetasxyz/kicad-retrata) en cada push (ver [kicad-retrata.yml](./kicad-retrata.yml)).
- [LICENSES](./LICENSES): textos completos de las licencias.

## Fabricación

Como es hardware de código abierto, los archivos fuente de KiCad, los archivos de fabricación de [hardware/atenu-v-0-rev-b-fab](./hardware/atenu-v-0-rev-b-fab) y la [Bill of materials](https://piruetas.xyz/atenu/#bill-of-materials-v01-rev-b) están publicados para que cualquiera pueda estudiar, modificar y fabricar el diseño. piruetas no da soporte para unidades fabricadas o armadas por terceros.

## Créditos

- Aarón Montoya-Moraga: investigación, esquemático, PCB, panel, fabricación y documentación.

### Modelos y huellas de terceros

- Huella `Jack_3.5mm_QingPu_WQP-PJ398SM_Vertical` y modelo 3D `PJ398SM.step` del jack de 3.5 mm: de [clacktronics/AudioJacks](https://github.com/clacktronics/AudioJacks), (c) 2021 Barwise, licencia [MIT](./LICENSES/MIT.txt). La huella está convertida al formato nuevo de KiCad; el modelo 3D está sin cambios.
- Modelo 3D `ALPHA-RD901F-40.step` del potenciómetro, con su fuente de FreeCAD `ALPHA-RD901F-40.fcstd`: de [dhaillant/kicad-3dmodels](https://github.com/dhaillant/kicad-3dmodels) (commit `e87a021`), (c) 2018 David Haillant, licencia [GPL-3.0](./LICENSES/GPL-3.0-only.txt). Sin cambios. Solo se usa para la vista 3D y los renders: no afecta los archivos de fabricación ni la licencia de la placa.
- Huella del potenciómetro (`POT_TH_Alps_RK09K_Single_Vertical` en rev-a, `Potenciometro_Alpha_RD901F_Vertical` en rev-b): basada en `Potentiometer_Alps_RK09K_Single_Vertical` de la [biblioteca de huellas de KiCad](https://gitlab.com/kicad/libraries/kicad-footprints) 5/6, rotada 90° y con pads de 2 mm; en rev-b además con los pads 1 y 3 intercambiados. Licencia [CC-BY-SA-4.0](./LICENSES/CC-BY-SA-4.0.txt) con la [excepción de la biblioteca de KiCad](./LICENSES/LicenseRef-KiCad-library-exception.txt), que deja usar la huella en diseños sin que el diseño quede bajo CC-BY-SA.

## Licencia

atenu es (c) 2026 piruetas SpA / Aarón Montoya-Moraga.

- Hardware (`hardware/`): [CERN-OHL-P-2.0](./LICENSES/CERN-OHL-P-2.0.txt).
- Panel (`panel/`): [CC-BY-SA-4.0](./LICENSES/CC-BY-SA-4.0.txt).
- Documentación (`docs/`): [CC-BY-SA-4.0](./LICENSES/CC-BY-SA-4.0.txt).
- Biblioteca compartida (`terceros/popusintes-cajas-paneles`): submódulo con su propia licencia, MIT.
- Modelos SPICE (`terceros/popusintes-spice`): submódulo con su propia licencia, CERN-OHL-P-2.0.
- El nombre, logo y marca de piruetas no están cubiertos por estas licencias: ver [LicenseRef-piruetas-branding](./LICENSES/LicenseRef-piruetas-branding.txt).

Ver [LICENSE.md](./LICENSE.md) para los detalles. El repositorio sigue la especificación [REUSE](https://reuse.software/).

### Antes de certificar con OSHWA

atenu todavía no está postulado a la certificación de [OSHWA](https://certification.oshwa.org/). Antes de postular había que corregir las licencias de algunos archivos de terceros en las `bibliotecas/` de cada revisión: [REUSE.toml](./REUSE.toml) los marcaba como CERN-OHL-P-2.0 de piruetas junto con todo `hardware/**`, pero no son trabajo propio. Ahora cada uno tiene su propia anotación en [REUSE.toml](./REUSE.toml) y su crédito en [Modelos y huellas de terceros](#modelos-y-huellas-de-terceros).

| Archivo | Origen | Licencia | Cómo se verificó |
| --- | --- | --- | --- |
| `PJ398SM.step` (modelo 3D del jack) | [clacktronics/AudioJacks](https://github.com/clacktronics/AudioJacks), "Copyright (c) 2021 Barwise" | MIT | archivo idéntico (mismo hash) |
| `Jack_3.5mm_QingPu_WQP-PJ398SM_Vertical.kicad_mod` (huella del jack) | [clacktronics/AudioJacks](https://github.com/clacktronics/AudioJacks), convertida al formato nuevo de KiCad | MIT | mismo nombre, descripción y etiquetas |
| `ALPHA-RD901F-40.step` (modelo 3D del potenciómetro) y su fuente `ALPHA-RD901F-40.fcstd` | [dhaillant/kicad-3dmodels](https://github.com/dhaillant/kicad-3dmodels), commit `e87a021` (2018-09-09) | GPL-3.0-only | archivos idénticos (mismo hash); la licencia del repositorio es anterior a ese commit y no dice "o posterior" |
| Huella del potenciómetro (`POT_TH_Alps_RK09K_Single_Vertical` en rev-a, `Potenciometro_Alpha_RD901F_Vertical` en rev-b) | `Potentiometer_Alps_RK09K_Single_Vertical` de la biblioteca de huellas de KiCad 5/6, rotada 90° y con pads de 2 mm; en rev-b además con los pads 1 y 3 intercambiados | CC-BY-SA-4.0 con la excepción de la biblioteca de KiCad | confirmado: las 9 líneas de serigrafía, 4 de courtyard, 4 de fab y los 5 pads coinciden con la versión de KiCad 5/6, y la descripción es la misma |
| `SOD-123FL_L2.8-W1.8-LS3.7-R-RD.step` / `.wrl` y `Diodo_SOD-123FL.kicad_mod` (solo en rev-b) | EasyEDA/LCSC, convertidos con `easyeda2kicad` | sin licencia clara | quitados: atenu no los usaba, venían en la copia completa de `popusintes` |

Los dos modelos 3D llegaron a través de la biblioteca BYOM de [popusintes-esquematicos-placas](https://github.com/piruetasxyz/popusintes-esquematicos-placas), que no trae archivo de licencia ni indica de dónde salieron sus archivos.

El error de los potenciómetros de rev-a viene de la misma huella: KiCad 7 invirtió el orden de los pads de `Potentiometer_Alps_RK09K_Single_Vertical` (en KiCad 5/6 el pad 3 está en y = −5; desde KiCad 7, en y = +5). rev-a copió la versión antigua; rev-b, con los pads 1 y 3 intercambiados, queda con la misma numeración que la huella actual de KiCad.

Hecho:

- [x] Decidir el modelo 3D del potenciómetro: se mantiene el de dhaillant (GPL-3.0-only), con su fuente de FreeCAD `ALPHA-RD901F-40.fcstd` del mismo commit junto a cada `.step`, como pide la GPL. La otra opción, el modelo 3D `Potentiometer_Alps_RK09K_Single_Vertical` de KiCad, no existe: la huella de KiCad lo nombra, pero el archivo no está en la biblioteca de modelos 3D. El modelo solo se usa para la vista 3D y los renders; no cambia ningún archivo de fabricación.
- [x] Agregar a [LICENSES](./LICENSES) los textos que faltaban: `MIT.txt`, `GPL-3.0-only.txt` y `LicenseRef-KiCad-library-exception.txt`.
- [x] Agregar en [REUSE.toml](./REUSE.toml) una anotación por cada archivo de terceros, después de la de `hardware/**` para que la reemplace, en rev-a y en rev-b.
- [x] Quitar de rev-b los archivos del diodo SOD-123FL, que atenu no usa y no tienen licencia clara. El DRC con paridad de esquemático sigue sin diferencias ni conexiones pendientes.
- [x] Agregar una sección de [modelos y huellas de terceros](#modelos-y-huellas-de-terceros) a este README y a [LICENSE.md](./LICENSE.md), con créditos a clacktronics/Barwise, dhaillant y la biblioteca de KiCad.
- [x] Correr `reuse lint` (está en [requirements.txt](./requirements.txt)): cumple la especificación REUSE 3.3, sin archivos sin licencia.

Falta:

- [ ] Hacer los mismos arreglos en [popusintes-esquematicos-placas](https://github.com/piruetasxyz/popusintes-esquematicos-placas), que es la fuente de la biblioteca `popusintes`. En suma ya están hechos los del jack, del modelo 3D y de la huella del potenciómetro; le faltan sus propios archivos de terceros (los del diodo SOD-123FL, que suma sí usa, y otras huellas que parecen de EasyEDA).
