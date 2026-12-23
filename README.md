**Discord:** https://discord.gg/5xEezr7ku | **Destek / Support:** [Ko-fi](https://ko-fi.com/volkytolky) · [Buy Me a Coffee](https://buymeacoffee.com/volkybaba) · [Patreon](https://patreon.com/volkytolky) · [YouTube](https://youtube.com/@Volkybaba)

![Screenshot](screenshot.png)

## Türkçe

### Notlar

Bu portun üzerine kurulduğu, Star Wars: X-Wing vs. TIE Fighter oyununun açık kaynak yeniden uygulaması OpenXvT ve kullandığı aeron çatısı için [elyosh](https://github.com/elyosh)'a teşekkürler.

Bu port, Collector's Series'in (1998) X-Wing tarafını XvT motoru üzerinde Vulkan ile aarch64 üzerinde yerel olarak çalıştırır. Oyun verisi dahil DEĞİLDİR — yasal olarak sahip olduğunuz kopyayı kendiniz sağlamalısınız (kurulum talimatları için port.json'a bakın). Tours I–V'in tamamı .TIE görevleri olarak bu veri setinde yoktur; 32 .TIE dosyasının hepsi eğitim/senaryo görevleridir ve başlatıcı bunlardan combat, melee, tournament, battle ve campaign listeleri oluşturur. DOS X-Wing turları veri ağacı içinde .XWI/.BRF olarak bulunur ve ayrı VolkyXWCD portu (OpenXW) tarafından oynatılır.

Başlatıcı, ilk çalıştırmada oyun verisini hazırlar: VolkyTolky pilotunu oluşturur, combat (11 Rebel + 7 Imperial), melee (9), tournament (Rebel 6 + Imperial 3), battle (11 Rebel + 7 Imperial) ve campaign (11 Rebel + 7 Imperial) listelerini yazar ve gerektiğinde Pb1los07.wav dosya adını düzeltir. FRONTTXT.TXT'ye asla dokunulmaz.

El konsolunda oynamak için eklenen özellikler:
- Fn (guide) düğmesi ekran görüntüsü alır (conf/TotallyOpen/OpenXvT/ içinde frontscreen / moviescreen / flightscreen BMP'leri)
- Start duraklatır, Select ayarlar menüsünü açar (ve kapatır)
- Uçuş içi ayarlar menüsünden Abort Mission
- D-pad menülerde gezinir; analog çubuklar uçuşta yönlendirir

### Kontroller

| Düğme | Eylem |
|--|--|
| Left / Right analog | Fare imleci / uçuş yönlendirme |
| A | Sol tık / ateş |
| B | Sağ tık |
| X | Space |
| Y | Enter |
| Start | Enter / duraklat |
| Select | Escape / ayarlar menüsü |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Ok tuşları |
| Fn (guide) | Ekran görüntüsü |

### Derleme

git clone https://github.com/elyosh/OpenXvT.git
cd OpenXvT
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXVT_VERSION=0.50 -DXVT_BASE_GAME -DXVT_XWCOLL
cmake --build build --target OpenXvT -j4

## English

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

## Español

### Notas

Gracias a [elyosh](https://github.com/elyosh) por OpenXvT, la reimplementación de código abierto de Star Wars: X-Wing vs. TIE Fighter en la que se basa este port, y por el framework aeron que utiliza.

Este port ejecuta el lado X-Wing de Collector's Series (1998) sobre el motor XvT, de forma nativa en aarch64 con Vulkan. Los datos del juego NO están incluidos: debes proporcionar tu propia copia legal (consulta las instrucciones de instalación en port.json). Los Tours I–V completos como misiones .TIE no están en este conjunto de datos; los 32 archivos .TIE son todos misiones de entrenamiento/escenario, y el lanzador crea a partir de ellos listas de combat, melee, tournament, battle y campaign. Los tours de X-Wing de DOS viven como .XWI/.BRF dentro del árbol de datos y los ejecuta el port aparte VolkyXWCD (OpenXW).

El lanzador prepara los datos del juego en el primer inicio: crea el piloto VolkyTolky, escribe las listas de combat (11 Rebel + 7 Imperial), melee (9), tournament (Rebel 6 + Imperial 3), battle (11 Rebel + 7 Imperial) y campaign (11 Rebel + 7 Imperial), y corrige el nombre de archivo Pb1los07.wav cuando es necesario. FRONTTXT.TXT nunca se toca.

Características añadidas para jugar en portátil:
- El botón Fn (guide) toma capturas (BMP frontscreen / moviescreen / flightscreen en conf/TotallyOpen/OpenXvT/)
- Start pausa, Select abre el menú de ajustes (y lo cierra)
- Abort Mission desde el menú de ajustes en vuelo
- El D-pad navega por los menús; los sticks analógicos dirigen en vuelo

### Controles

| Botón | Acción |
|--|--|
| Left / Right analog | Cursor del ratón / dirección en vuelo |
| A | Clic izquierdo / disparar |
| B | Clic derecho |
| X | Space |
| Y | Enter |
| Start | Enter / pausa |
| Select | Escape / menú de ajustes |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Teclas de flecha |
| Fn (guide) | Captura de pantalla |

### Compilación

git clone https://github.com/elyosh/OpenXvT.git
cd OpenXvT
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXVT_VERSION=0.50 -DXVT_BASE_GAME -DXVT_XWCOLL
cmake --build build --target OpenXvT -j4

## Português (BR)

### Notas

Obrigado a [elyosh](https://github.com/elyosh) por OpenXvT, a reimplementação de código aberto de Star Wars: X-Wing vs. TIE Fighter na qual este port se baseia, e pelo framework aeron que ele usa.

Este port executa o lado X-Wing da Collector's Series (1998) no motor XvT, nativamente em aarch64 com Vulkan. Os dados do jogo NÃO estão incluídos — você deve fornecer sua própria cópia legal (veja as instruções de instalação em port.json). Os Tours I–V completos como missões .TIE não estão neste conjunto de dados; os 32 arquivos .TIE são todos missões de treinamento/cenário, e o lançador cria a partir deles listas de combat, melee, tournament, battle e campaign. Os tours do X-Wing de DOS ficam como .XWI/.BRF dentro da árvore de dados e são executados pelo port separado VolkyXWCD (OpenXW).

O lançador prepara os dados do jogo na primeira execução: cria o piloto VolkyTolky, escreve as listas de combat (11 Rebel + 7 Imperial), melee (9), tournament (Rebel 6 + Imperial 3), battle (11 Rebel + 7 Imperial) e campaign (11 Rebel + 7 Imperial), e corrige o nome do arquivo Pb1los07.wav quando necessário. FRONTTXT.TXT nunca é tocado.

Recursos adicionados para jogar no portátil:
- O botão Fn (guide) tira capturas (BMPs frontscreen / moviescreen / flightscreen em conf/TotallyOpen/OpenXvT/)
- Start pausa, Select abre o menu de configurações (e o fecha)
- Abort Mission no menu de configurações em voo
- O D-pad navega nos menus; os analógicos direcionam em voo

### Controles

| Botão | Ação |
|--|--|
| Left / Right analog | Cursor do mouse / direção em voo |
| A | Clique esquerdo / atirar |
| B | Clique direito |
| X | Space |
| Y | Enter |
| Start | Enter / pausa |
| Select | Escape / menu de configurações |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Teclas de seta |
| Fn (guide) | Captura de tela |

### Compilação

git clone https://github.com/elyosh/OpenXvT.git
cd OpenXvT
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXVT_VERSION=0.50 -DXVT_BASE_GAME -DXVT_XWCOLL
cmake --build build --target OpenXvT -j4

## 中文

### 说明

感谢 [elyosh](https://github.com/elyosh) 提供 OpenXvT——本移植所基于的 Star Wars: X-Wing vs. TIE Fighter 开源重新实现——以及它使用的 aeron 框架。

本移植在 aarch64 上使用 Vulkan，基于 XvT 引擎原生运行 Collector's Series (1998) 的 X-Wing 部分。游戏数据不包含在内——你必须提供自己合法拥有的副本（安装说明见 port.json）。 Tours I–V 的完整 .TIE 任务不在此数据集中；32 个 .TIE 文件全是训练/场景任务，启动器据此构建 combat、melee、tournament、battle 和 campaign 列表。DOS 版 X-Wing 巡回任务以 .XWI/.BRF 形式位于数据树中，由单独的 VolkyXWCD 移植（OpenXW）运行。

启动器在首次运行时设置游戏数据：创建 VolkyTolky 飞行员，写入 combat（11 Rebel + 7 Imperial）、melee（9）、tournament（Rebel 6 + Imperial 3）、battle（11 Rebel + 7 Imperial）和 campaign（11 Rebel + 7 Imperial）列表，并在需要时修复 Pb1los07.wav 文件名。FRONTTXT.TXT 从不被改动。

为掌机游玩添加的功能：
- Fn (guide) 按钮可截图（conf/TotallyOpen/OpenXvT/ 中的 frontscreen / moviescreen / flightscreen BMP）
- Start 暂停，Select 打开设置菜单（也可关闭）
- 从飞行中设置菜单 Abort Mission
- D-pad 在菜单中导航；模拟摇杆在飞行中操控

### 操作

| 按钮 | 动作 |
|--|--|
| Left / Right analog | 鼠标光标 / 飞行操控 |
| A | 左键点击 / 开火 |
| B | 右键点击 |
| X | Space |
| Y | Enter |
| Start | Enter / 暂停 |
| Select | Escape / 设置菜单 |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | 方向键 |
| Fn (guide) | 截图 |

### 编译

git clone https://github.com/elyosh/OpenXvT.git
cd OpenXvT
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXVT_VERSION=0.50 -DXVT_BASE_GAME -DXVT_XWCOLL
cmake --build build --target OpenXvT -j4

## 日本語

### ノート

このポートの基盤である Star Wars: X-Wing vs. TIE Fighter のオープンソース再実装 OpenXvT と、それが使用する aeron フレームワークについて [elyosh](https://github.com/elyosh) に感謝します。

このポートは Collector's Series (1998) の X-Wing 側を XvT エンジン上で、Vulkan により aarch64 ネイティブ実行します。ゲームデータは含まれていません — 合法的に所有するコピーを自分で用意してください（インストール手順は port.json を参照）。 Tours I–V 全体は .TIE ミッションとしてこのデータセットにはありません。32個の .TIE ファイルはすべて訓練/シナリオミッションで、ランチャーはそれらから combat、melee、tournament、battle、campaign のリストを作成します。DOS 版 X-Wing ツアーはデータツリー内に .XWI/.BRF として存在し、別ポート VolkyXWCD (OpenXW) でプレイされます。

ランチャーは初回起動時にゲームデータをセットアップします：VolkyTolky パイロットを作成し、combat（11 Rebel + 7 Imperial）、melee（9）、tournament（Rebel 6 + Imperial 3）、battle（11 Rebel + 7 Imperial）、campaign（11 Rebel + 7 Imperial）のリストを書き、必要に応じて Pb1los07.wav のファイル名を修正します。FRONTTXT.TXT には決して触れません。

携帯機でのプレイ用に追加された機能：
- Fn (guide) ボタンでスクリーンショットを撮ります（conf/TotallyOpen/OpenXvT/ 内の frontscreen / moviescreen / flightscreen BMP）
- Start で一時停止、Select で設定メニューを開きます（閉じることもできます）
- 飛行中の設定メニューから Abort Mission
- D-pad でメニューを操作し、アナログスティックで飛行中に操縦します

### 操作

| ボタン | アクション |
|--|--|
| Left / Right analog | マウスカーソル / 飛行操縦 |
| A | 左クリック / 発射 |
| B | 右クリック |
| X | Space |
| Y | Enter |
| Start | Enter / 一時停止 |
| Select | Escape / 設定メニュー |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | 矢印キー |
| Fn (guide) | スクリーンショット |

### コンパイル

git clone https://github.com/elyosh/OpenXvT.git
cd OpenXvT
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXVT_VERSION=0.50 -DXVT_BASE_GAME -DXVT_XWCOLL
cmake --build build --target OpenXvT -j4

## 한국어

### 참고 사항

이 포트의 기반인 Star Wars: X-Wing vs. TIE Fighter의 오픈 소스 재구현 OpenXvT과 그것이 사용하는 aeron 프레임워크에 대해 [elyosh](https://github.com/elyosh)에게 감사드립니다.

이 포트는 Collector's Series (1998)의 X-Wing 쪽을 XvT 엔진에서 Vulkan으로 aarch64 네이티브 실행합니다. 게임 데이터는 포함되어 있지 않습니다 — 합법적으로 소유한 복사본을 직접 제공해야 합니다(설치 안내는 port.json 참조). Tours I–V 전체는 .TIE 임무로 이 데이터 세트에 없습니다. 32개의 .TIE 파일은 모두 훈련/시나리오 임무이며, 런처는 그것들로 combat, melee, tournament, battle, campaign 목록을 만듭니다. DOS X-Wing 투어는 데이터 트리 안에 .XWI/.BRF로 있으며 별도 VolkyXWCD 포트(OpenXW)에서 플레이됩니다.

런처는 첫 실행 시 게임 데이터를 설정합니다: VolkyTolky 파일럿을 만들고, combat(11 Rebel + 7 Imperial), melee(9), tournament(Rebel 6 + Imperial 3), battle(11 Rebel + 7 Imperial), campaign(11 Rebel + 7 Imperial) 목록을 쓰며, 필요할 때 Pb1los07.wav 파일 이름을 수정합니다. FRONTTXT.TXT는 절대 건드리지 않습니다.

휴대용 플레이를 위해 추가된 기능:
- Fn (guide) 버튼으로 스크린샷을 찍습니다(conf/TotallyOpen/OpenXvT/ 안의 frontscreen / moviescreen / flightscreen BMP)
- Start는 일시 정지, Select는 설정 메뉴를 열고 닫습니다
- 비행 중 설정 메뉴에서 Abort Mission
- D-pad로 메뉴를 탐색하고, 아날로그 스틱으로 비행 중 조종합니다

### 조작

| 버튼 | 동작 |
|--|--|
| Left / Right analog | 마우스 커서 / 비행 조종 |
| A | 왼쪽 클릭 / 발사 |
| B | 오른쪽 클릭 |
| X | Space |
| Y | Enter |
| Start | Enter / 일시 정지 |
| Select | Escape / 설정 메뉴 |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | 방향키 |
| Fn (guide) | 스크린샷 |

### 컴파일

git clone https://github.com/elyosh/OpenXvT.git
cd OpenXvT
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXVT_VERSION=0.50 -DXVT_BASE_GAME -DXVT_XWCOLL
cmake --build build --target OpenXvT -j4
