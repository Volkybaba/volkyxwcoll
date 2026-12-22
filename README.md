**Discord:** https://discord.gg/5xEezr7ku | **Destek / Support:** [Ko-fi](https://ko-fi.com/volkytolky) · [Buy Me a Coffee](https://buymeacoffee.com/volkybaba) · [Patreon](https://patreon.com/volkytolky) · [YouTube](https://youtube.com/@Volkybaba)

## Notes

Thanks to [elyosh](https://github.com/elyosh) for OpenXvT, the open-source
reimplementation of Star Wars: X-Wing vs. TIE Fighter that this port is
built on, and for the aeron framework it uses.

This port runs the X-Wing side of the Collector's Series (1998) on the
XvT engine, natively on aarch64 with Vulkan. Game data is NOT included —
you must provide your own legally owned copy (see the install
instructions in port.json). The full Tours I–V as .TIE missions are not
in this data set; the 32 .TIE files are all training/scenario missions,
and the launcher builds combat, melee, tournament, battle and campaign
lists from them. The DOS X-Wing tours live as .XWI/.BRF inside the data
tree and are played by the separate VolkyXWCD port (OpenXW).

The launcher sets up the game data on first run: it creates the
VolkyTolky pilot, writes the combat (11 Rebel + 7 Imperial), melee (9),
tournament (Rebel 6 + Imperial 3), battle (11 Rebel + 7 Imperial) and
campaign (11 Rebel + 7 Imperial) lists, and fixes the Pb1los07.wav
filename when needed. FRONTTXT.TXT is never touched.

Features added for handheld play:
- Fn (guide) button takes screenshots (frontscreen / moviescreen /
  flightscreen BMPs in conf/TotallyOpen/OpenXvT/)
- Start pauses, Select opens the settings menu (and closes it)
- Abort Mission from the in-flight settings menu
- D-pad navigates menus; analog sticks steer in flight

## Controls

| Button | Action |
|--|--|
| Left / Right analog | Mouse cursor / flight steering |
| A | Left click / fire |
| B | Right click |
| X | Space |
| Y | Enter |
| Start | Enter / pause |
| Select | Escape / settings menu |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Arrow keys |
| Fn (guide) | Screenshot |

## Compile

git clone https://github.com/elyosh/OpenXvT.git
cd OpenXvT
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXVT_VERSION=0.50 -DXVT_BASE_GAME -DXVT_XWCOLL
cmake --build build --target OpenXvT -j4
