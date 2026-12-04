#!/bin/bash
# PORTMASTER: volkyxwcoll.zip, VolkyXWColl.sh
# VolkyXWColl - OpenXvT (Star Wars: X-Wing, Collector's Series, XvT engine) for PortMaster
# Native aarch64, Vulkan, no Box64. Original game data is NOT included:
# copy your original X-Wing Collector's Series (X-Wing, XvT engine) installation
# into gamedata/ so that gamedata/strings.txt etc. are DIRECTLY under gamedata/.
# Engine (XVT_BASE_GAME + XVT_XWCOLL) reads game data directly from the gamedata root.
# PortMaster version: based on the device-tested v9 script + v11 engine.
# The script sets up the game data on first run (pilot, combat/melee/tourn/
# battle/campaign lists, campawds placeholder, Pb1los07.wav fix).
# X-Wing data: TRAIN/ exists; combat/battle/melee/tourn do NOT; FRONTTXT.TXT is never touched.
XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

# GAMEDIR: $directory is the CFW default; also check /roms and /mnt/mmc (MUOS) — use the folder with the game.
for _cand in "/$directory/ports/volkyxwcoll" "/roms2/ports/volkyxwcoll" "/roms/ports/volkyxwcoll" "/mnt/mmc/ports/volkyxwcoll"; do
  if [ -f "$_cand/VolkyXWColl" ]; then
    GAMEDIR="$_cand/"
    break
  fi
done
unset _cand
GAMEDIR=${GAMEDIR:-/$directory/ports/volkyxwcoll/}
CONFDIR="$GAMEDIR/conf/"
mkdir -p "$GAMEDIR/conf" "$GAMEDIR/gamedata"
cd $GAMEDIR

# v2: motor artik kokten okuyor (XVT_BASE_GAME) — sembolik bag yok.
# Eski v1 bagi kaldiysa zararsizdir, silinmez (kullanici isterse silebilir).

# Log: tum cikti log.txt'ye (ekrana da yazilir)
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1
echo "VolkyXWColl - $(date)"
echo "GAMEDIR=$GAMEDIR"

# OpenXvT user config goes to conf/
export XDG_DATA_HOME="$CONFDIR"

# zram swap (2GB RAM + GPU memory; avoid OOM-kill)
if ! swapon --show=NAME --noheadings 2>/dev/null | grep -q '^/dev/zram0'; then
  [ -e /sys/block/zram0 ] || $ESUDO modprobe zram num_devices=1 2>/dev/null
  if [ -e /sys/block/zram0 ]; then
    $ESUDO sh -c 'echo 1 > /sys/block/zram0/reset' 2>/dev/null
    $ESUDO sh -c 'echo zstd > /sys/block/zram0/comp_algorithm' 2>/dev/null || \
      $ESUDO sh -c 'echo lz4 > /sys/block/zram0/comp_algorithm' 2>/dev/null
    $ESUDO sh -c 'echo 1536M > /sys/block/zram0/disksize' 2>/dev/null
    $ESUDO mkswap /dev/zram0 >/dev/null 2>&1
    $ESUDO swapon -p 100 /dev/zram0 2>/dev/null
    $ESUDO sysctl -w vm.swappiness=100 vm.page-cluster=0 >/dev/null 2>&1
  else
    echo "zram0 YOK (kernelde zram destegi/modulu yok)"
  fi
fi

# v14: Gercek format pilot (oyunda uretildi, "qeeeeeeeeeq" -> "VolkyTolky").
# .pl2 = tam modern PilotData (296238 B, dogru format); .plt = temel kayit (253754 B).
# Oyun pilotu .plt ile bulur, tam veriyi .pl2 den yukler; ikisi de lazim.
# Betik conf'ta plt yoksa ikisini de gomulu sablondan olusturur.
PILOT_CONFDIR="$GAMEDIR/conf/TotallyOpen/OpenXvT"
mkdir -p "$PILOT_CONFDIR"
if ! ls "$PILOT_CONFDIR"/*.plt >/dev/null 2>&1; then
  echo "plt yok, gercek format pilot olusturuluyor: VolkyTolky"
  echo "H4sIAOnU7moC/+3bQQpAUBAGYJzkncEN7C3lArwVsVNOT7JQUkpS6vsWs3iLf6a3nJp67Lu52kpyIU0AAAAAAAAAAOD/sg97FU0M+dCGMk6x9/UAAAAAAHBSH7etYX/Z7lnvdvnLyVvTyJX7RS4AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADyxAgGix2E63wMA" | base64 -d | gunzip > "$PILOT_CONFDIR/VolkyTolky0.plt"
  echo "H4sIAOnU7moC/+3bMQrCMBQG4NYzeICcwdHNXbfSvdS4WCoUK3h6pTgopVAHCRa+b8iQwJ/weFuS8tKc78UwZBPyDJavfHd5OFRtf6rqa9/FbvvlOgAAAAAArBLutatj2LTHsI+32Cg9AAAAAACwaJ8v9l8zw1+VubuXx8ivTiNXbopcAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACAf7BWAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABJ7AlLKi/EuhQQA" | base64 -d | gunzip > "$PILOT_CONFDIR/VolkyTolky0.pl2"
  if [ -s "$PILOT_CONFDIR/VolkyTolky0.plt" ] && [ -s "$PILOT_CONFDIR/VolkyTolky0.pl2" ]; then
    echo "VolkyTolky pilot olusturuldu (.plt + .pl2)"
  else
    echo "UYARI: VolkyTolky pilot olusturulamadi"
  fi
fi

# X-WING: lastpilot bos ise VolkyTolky yap (yoksa Fly Solo "pilot sec" diyalogu verir).
_USERCFG="$GAMEDIR/conf/TotallyOpen/OpenXvT/config.yaml"
if [ -f "$_USERCFG" ] && grep -q 'lastpilot: ""' "$_USERCFG"; then
  sed -i 's/lastpilot: ""/lastpilot: "VolkyTolky"/' "$_USERCFG" && echo "lastpilot VolkyTolky yapildi"
fi
unset _USERCFG

# X-WING: gamepad screenshot (Fn) yoksa ekle (yoksa Fn ekran goruntusu almaz).
_USERCFG="$GAMEDIR/conf/TotallyOpen/OpenXvT/config.yaml"
if [ -f "$_USERCFG" ] && ! grep -q 'screenshot: guide' "$_USERCFG" && grep -q '^      escape: back$' "$_USERCFG"; then
  sed -i '/^      escape: back$/a\      screenshot: guide' "$_USERCFG" && echo "gamepad screenshot (guide) eklendi"
fi
unset _USERCFG

# ANA OYUN: .txt dosyalari gamedata/ KOKUNDE (BoP klasoru yok). Buyuk
# harfli .TXT'leri kucuk harfe cevir (bulunurluk icin).
for _txt in "$GAMEDIR/gamedata"/*.TXT; do
  [ -f "$_txt" ] || continue
  [ -L "$_txt" ] && continue
  _base=$(basename "$_txt")
  _lower=$(printf '%s' "${_base%.*}" | tr 'A-Z' 'a-z').txt
  if [ "$_base" != "$_lower" ]; then
    mv "$_txt" "$GAMEDIR/gamedata/$_lower" 2>/dev/null && echo "kucuk harfe cevrildi: $_base -> $_lower"
  fi
done
unset _txt _base _lower

# X-WING: FRONTTXT.TXT'ye DOKUNULMAZ. X-Wing fronttxt'i XvT'ninkinden
# farkli bir dosya; XvT enum-sirali duzeltmesi burada uygulanmaz.
# Orijinal FRONTTXT.TXT oldugu gibi kalir.


# X-WING: CAMPAIGN klasoru OLUSTURULMAZ. X-Wing verisinde combat/
# klasoru yok; X-Wing tur yapisi XvT'ninkinden farkli.

# v6: .lst'ler her gorev klasoru icin .tie dosyalarindan uretilir.
# (Sadece CAMPAIGN yetmiyordu; train/combat/melee/tourn bos kaliyordu.)
# _gen_mission_lst <klasor> [zorla]: .tie varsa rebel/imperial/mission.lst
# yazar (hepsi ayni icerik; aciklama = dosya adi; yildiz yok -> her zaman acik).
# zorla=1 ise var olani da uzerine yazar (CAMPAIGN icin); yoksa sadece eksigi yazar.
_gen_mission_lst() {
  _dir="$1"; _force="${2:-0}"
  _cnt=0
  for _f in "$_dir"/*.tie "$_dir"/*.TIE; do [ -f "$_f" ] && _cnt=$((_cnt+1)); done
  [ "$_cnt" -gt 0 ] || { unset _dir _force _cnt _f; return 0; }
  for _name in rebel.lst imperial.lst mission.lst; do
    if [ "$_force" = "1" ] || [ ! -f "$_dir/$_name" ]; then
      {
        echo "[Missions]"
        echo "//"
        _n=0
        for _f in "$_dir"/*.tie "$_dir"/*.TIE; do
          [ -f "$_f" ] || continue
          _b=$(basename "$_f")
          printf '%s\n%s\n%s\n' "$_n" "$_b" "$_b"
          _n=$((_n+1))
        done
      } > "$_dir/$_name"
      sed -i 's/$/\r/' "$_dir/$_name" && echo "$_dir/$_name yazildi ($_n gorev)"
    fi
  done
  unset _dir _force _cnt _f _n _b _name
}
# v6: BOPDIR tanimi EKSIKTI (onceki surumlerde hic atanmamis) — bu yuzden
# _gen_mission_lst ve COMBAT blogu hic calismadi (BOPDIR bos -> "/train").
# X-Wing'de BOPDIR = gamedata koku (ana oyun betigindeki gibi).
BOPDIR="$GAMEDIR/gamedata"
_gen_mission_lst "$BOPDIR/train" 0
unset _gen_mission_lst
# v5: COMBAT gorevleri (X-Wing). TRAIN/ disindaki 18 .TIE dosyasi
# tur/senaryo gorevleridir ama hicbir .lst'de listelenmez; bu yuzden
# Combat Engagements menusunde gorunmezler. combat/ klasoru olusturulur,
# 18 .TIE train/'den kopyalanir, rebel/imperial.lst betik icinden yazilir.
# Rebel (11) / Imperial (7) ayri listeler — dosya adinin son harfi
# tarafi belirler (Y/X/Z/A = Rebel, G/O/V/I/F = Imperial).
if [ -d "$BOPDIR/train" ]; then
  mkdir -p "$BOPDIR/combat"
  for _tie in 1TA03BY.TIE 1TA05BY.TIE 1TA08BX.TIE 1TI01BX.TIE 2TA02BY.TIE 2TA03BX.TIE 2TC07BY.TIE 2TE09BY.TIE 8XA00WZ.TIE 8XA01WX.TIE 8XC01BXY.TIE 1TA03BG.TIE 1TA05BO.TIE 1TA08BV.TIE 1TI01BI.TIE 2TA02BO.TIE 2TC07BG.TIE 2TE08BG.TIE; do
    [ -f "$BOPDIR/train/$_tie" ] && cp -n "$BOPDIR/train/$_tie" "$BOPDIR/combat/" 2>/dev/null
  done
  unset _tie
  cat > "$BOPDIR/combat/rebel.lst" <<'EOF'
//
[Rebel Combat Engagements]
//
0
1TA03BY.tie
Stop Imperial Escapees
1
1TA05BY.tie
Proton Torpedo Training
2
1TA08BX.tie
Rocket Attack: FRG Pelorus
3
1TI01BX.tie
StarTour 7: Inspect Freighters
4
2TA02BY.tie
Defend ATR Mako
5
2TA03BX.tie
Attack Outpost DX4
6
2TC07BY.tie
Capture Escort Carrier
7
2TE09BY.tie
Escort Freighters
8
8XA00WZ.tie
Convoy Attack
9
8XA01WX.tie
Rogue Attack
10
8XC01BXY.tie
Attack Star Destroyer
EOF
  sed -i 's/$/\r/' "$BOPDIR/combat/rebel.lst" && echo "combat/rebel.lst yazildi (11 gorev)"
  cat > "$BOPDIR/combat/imperial.lst" <<'EOF'
//
[Imperial Combat Engagements]
//
0
1TA03BG.tie
Stop Rebel Escapees
1
1TA05BO.tie
Proton Torpedo Training
2
1TA08BV.tie
Rocket Attack: FRG Inamo
3
1TI01BI.tie
StarTour 7: Inspect Freighters
4
2TA02BO.tie
Defend ATR Mako
5
2TC07BG.tie
Capture Escort Carrier
6
2TE08BG.tie
Escort Freighters
EOF
  sed -i 's/$/\r/' "$BOPDIR/combat/imperial.lst" && echo "combat/imperial.lst yazildi (7 gorev)"
fi
# v7: DIGER GOREVLER (Melee/Tournaments/Battles/Campaigns) aktive ediliyor.
# X-Wing verisinde bu klasorler yok; betik olusturur ve TRAIN/'deki
# .TIE dosyalariyla doldurur. Combat'taki 18 senaryo gorevi + Custom
# Dogfight gorevleri kullanilir.
if [ -d "$BOPDIR/train" ]; then
  # MELEE (dogfight): Custom Dogfight + 8-serisi saldiri gorevleri.
  mkdir -p "$BOPDIR/melee"
  for _tie in 2TA04BV.TIE 2TA05BX.TIE 8XA00WZ.TIE 8XA01WX.TIE 8XC01BXY.TIE 8XA01BXY.TIE 8XA04WV.TIE 8XD01BXA.TIE 8XD01WFO.TIE; do
    [ -f "$BOPDIR/train/$_tie" ] && cp -n "$BOPDIR/train/$_tie" "$BOPDIR/melee/" 2>/dev/null
  done
  unset _tie
  cat > "$BOPDIR/melee/mission.lst" <<'EOF'
//
[Melee]
//
0
2TA04BV.tie
Custom Dogfight
1
2TA05BX.tie
Custom Dogfight
2
8XA00WZ.tie
Convoy Attack
3
8XA01WX.tie
Rogue Attack
4
8XC01BXY.tie
Attack Star Destroyer
5
8XA01BXY.tie
Corvette Alley
6
8XA04WV.tie
Attack Mon Calamari Cruiser
7
8XD01BXA.tie
Defend Calamari Cruiser Liberty
8
8XD01WFO.tie
Defend Star Destroyer Allecto
EOF
  sed -i 's/$/\r/' "$BOPDIR/melee/mission.lst" && echo "melee/mission.lst yazildi (9 gorev)"
  # TOURNAMENTS: DIZI klasoru — mission.lst dogrudan .tie DEGIL,
  # tanimlayici (.lst) listeler. Motor SelectFirstSequenceMission ile
  # tanimlayicinin 1. satirini sayi (gorev adedi) olarak okur, 2. satirdaki
  # ilk gorevi alir, sonra dizini bir asagi (MELEE) indirip gorevi orada
  # arar. Bu yuzden tourn1/tourn2 tanimlayicilari + mission.lst onlari
  # gosterir. (v7'de .tie listesi vardi — Fly hicbir sey yapmiyordu.)
  mkdir -p "$BOPDIR/tourn"
  for _tie in 2TA04BV.TIE 2TA05BX.TIE 8XA00WZ.TIE 8XA01WX.TIE 8XC01BXY.TIE 8XA01BXY.TIE 8XA04WV.TIE 8XD01BXA.TIE 8XD01WFO.TIE; do
    [ -f "$BOPDIR/train/$_tie" ] && cp -n "$BOPDIR/train/$_tie" "$BOPDIR/tourn/" 2>/dev/null
  done
  unset _tie
  cat > "$BOPDIR/tourn/mission.lst" <<'EOF'
//
[Tournament]
//
0
tourn1.lst
Rebel Tournament
1
tourn2.lst
Imperial Tournament
EOF
  sed -i 's/$/\r/' "$BOPDIR/tourn/mission.lst" && echo "tourn/mission.lst yazildi (2 turnuva)"
  cat > "$BOPDIR/tourn/tourn1.lst" <<'EOF'
6
2TA05BX.tie
8XA00WZ.tie
8XA01WX.tie
8XC01BXY.tie
8XA01BXY.tie
8XD01BXA.tie
Rebel Tournament: 6 missions
Rebel Tournament: 6 missions
EOF
  sed -i 's/$/\r/' "$BOPDIR/tourn/tourn1.lst" && echo "tourn/tourn1.lst yazildi (6 gorev)"
  cat > "$BOPDIR/tourn/tourn2.lst" <<'EOF'
3
2TA04BV.tie
8XA04WV.tie
8XD01WFO.tie
Imperial Tournament: 3 missions
Imperial Tournament: 3 missions
EOF
  sed -i 's/$/\r/' "$BOPDIR/tourn/tourn2.lst" && echo "tourn/tourn2.lst yazildi (3 gorev)"
  # BATTLES: 2 savas tanimlayicisi (Rebel + Imperial). battle/mission.lst
  # tanimlayicilari listeler; her tanimlayici sayi + .tie listesi + 2 aciklama satiri.
  mkdir -p "$BOPDIR/battle"
  for _tie in 1TA03BY.TIE 1TA05BY.TIE 1TA08BX.TIE 1TI01BX.TIE 2TA02BY.TIE 2TA03BX.TIE 2TC07BY.TIE 2TE09BY.TIE 8XA00WZ.TIE 8XA01WX.TIE 8XC01BXY.TIE 1TA03BG.TIE 1TA05BO.TIE 1TA08BV.TIE 1TI01BI.TIE 2TA02BO.TIE 2TC07BG.TIE 2TE08BG.TIE; do
    [ -f "$BOPDIR/train/$_tie" ] && cp -n "$BOPDIR/train/$_tie" "$BOPDIR/battle/" 2>/dev/null
  done
  unset _tie
  cat > "$BOPDIR/battle/mission.lst" <<'EOF'
//
[Battle]
//
0
battle1.lst
Rebel Operations
1
battle2.lst
Imperial Operations
EOF
  sed -i 's/$/\r/' "$BOPDIR/battle/mission.lst" && echo "battle/mission.lst yazildi (2 savas)"
  cat > "$BOPDIR/battle/battle1.lst" <<'EOF'
11
1TA03BY.tie
1TA05BY.tie
1TA08BX.tie
1TI01BX.tie
2TA02BY.tie
2TA03BX.tie
2TC07BY.tie
2TE09BY.tie
8XA00WZ.tie
8XA01WX.tie
8XC01BXY.tie
Rebel Operations: 11 missions
Rebel Operations: 11 missions
EOF
  sed -i 's/$/\r/' "$BOPDIR/battle/battle1.lst" && echo "battle/battle1.lst yazildi (11 gorev)"
  cat > "$BOPDIR/battle/battle2.lst" <<'EOF'
7
1TA03BG.tie
1TA05BO.tie
1TA08BV.tie
1TI01BI.tie
2TA02BO.tie
2TC07BG.tie
2TE08BG.tie
Imperial Operations: 7 missions
Imperial Operations: 7 missions
EOF
  sed -i 's/$/\r/' "$BOPDIR/battle/battle2.lst" && echo "battle/battle2.lst yazildi (7 gorev)"
  # CAMPAIGNS (tur) v9: DIZI klasoru — rebel/imperial.lst dogrudan .tie
  # DEGIL, suffix tanimlayici (.lst) listeler. Motor SelectFirstSequenceMission
  # ile tanimlayicinin 1. satirini sayi, 2. satirdaki ilk gorevi alir; gorev
  # combat/ listesinde aranir (motor v11: CAMPAIGNS -> COMBAT cozumu).
  # campR{k}.lst = Rebel gorevleri k..11, campI{k}.lst = Imperial k..7 —
  # Campaigns listesinden baslangic gorevi secilir (J pilotlari desc[5]=N
  # ile ayni tanimlayiciyi acar). v7'de .tie listesi vardi — motor .tie
  # ikili dosyasini tanimlayici diye okuyup yanlis gorev aciyordu.
  _RT=(1TA03BY.tie 1TA05BY.tie 1TA08BX.tie 1TI01BX.tie 2TA02BY.tie 2TA03BX.tie 2TC07BY.tie 2TE09BY.tie 8XA00WZ.tie 8XA01WX.tie 8XC01BXY.tie)
  _RN=("Stop Imperial Escapees" "Proton Torpedo Training" "Rocket Attack: FRG Pelorus" "StarTour 7: Inspect Freighters" "Defend ATR Mako" "Attack Outpost DX4" "Capture Escort Carrier" "Escort Freighters" "Convoy Attack" "Rogue Attack" "Attack Star Destroyer")
  _IT=(1TA03BG.tie 1TA05BO.tie 1TA08BV.tie 1TI01BI.tie 2TA02BO.tie 2TC07BG.tie 2TE08BG.tie)
  _IN=("Stop Rebel Escapees" "Proton Torpedo Training" "Rocket Attack: FRG Inamo" "StarTour 7: Inspect Freighters" "Defend ATR Mako" "Capture Escort Carrier" "Escort Freighters")
  mkdir -p "$BOPDIR/campaign"
  for _tie in 1TA03BY.TIE 1TA05BY.TIE 1TA08BX.TIE 1TI01BX.TIE 2TA02BY.TIE 2TA03BX.TIE 2TC07BY.TIE 2TE09BY.TIE 8XA00WZ.TIE 8XA01WX.TIE 8XC01BXY.TIE 1TA03BG.TIE 1TA05BO.TIE 1TA08BV.TIE 1TI01BI.TIE 2TA02BO.TIE 2TC07BG.TIE 2TE08BG.TIE; do
    [ -f "$BOPDIR/train/$_tie" ] && cp -n "$BOPDIR/train/$_tie" "$BOPDIR/campaign/" 2>/dev/null
  done
  unset _tie
  { echo "//"; echo "[Rebel Campaign]"; echo "//"
    for ((_k=0; _k<=10; _k++)); do echo "$_k"; echo "campR$((_k+1)).lst"; echo "${_RN[$_k]}"; done
  } > "$BOPDIR/campaign/rebel.lst"
  for ((_k=0; _k<=10; _k++)); do
    { echo "$((11-_k))"
      for ((_j=_k; _j<=10; _j++)); do echo "${_RT[$_j]}"; done
      echo "Rebel Campaign: ${_RN[$_k]}"; echo "Rebel Campaign: ${_RN[$_k]}"
    } > "$BOPDIR/campaign/campR$((_k+1)).lst"
  done
  { echo "//"; echo "[Imperial Campaign]"; echo "//"
    for ((_k=0; _k<=6; _k++)); do echo "$_k"; echo "campI$((_k+1)).lst"; echo "${_IN[$_k]}"; done
  } > "$BOPDIR/campaign/imperial.lst"
  for ((_k=0; _k<=6; _k++)); do
    { echo "$((7-_k))"
      for ((_j=_k; _j<=6; _j++)); do echo "${_IT[$_j]}"; done
      echo "Imperial Campaign: ${_IN[$_k]}"; echo "Imperial Campaign: ${_IN[$_k]}"
    } > "$BOPDIR/campaign/campI$((_k+1)).lst"
  done
  unset _RT _RN _IT _IN _k _j
  sed -i 's/$/\r/' "$BOPDIR/campaign/"*.lst && echo "campaign/ listeler + tanimlayicilar yazildi (11 Rebel + 7 Imperial giris)"
fi


unset BOPDIR

# ANA OYUN: campawds.lst yok (ana oyunda da BoP'ta da bulunmuyor) ama probe
# onu ariyor; yoksa oyun acilmaz. frontres/ altina "0" icerikli yer tutucu yaz.
if [ -d "$GAMEDIR/gamedata/frontres" ] && [ ! -f "$GAMEDIR/gamedata/frontres/campawds.lst" ]; then
  printf '0\n' > "$GAMEDIR/gamedata/frontres/campawds.lst" && echo "frontres/campawds.lst yer tutucu yazildi"
fi

# X-WING: Pb1los07.wav ad duzeltmesi. Bazi X-Wing CD'lerinde bu ses
# dosyasi onundeki 0 eksik yazilmis (Pb1los7.wav); motor Pb1los07.wav
# aradigi icin CD kontrolu gecemez. Dogru ad yoksa yanlis adli kopyayi
# dogru ada tasi (her CD'de bu hata olabilir).
if [ -d "$GAMEDIR/gamedata/WAVE/PBC" ]; then
  if [ ! -f "$GAMEDIR/gamedata/WAVE/PBC/Pb1los07.wav" ] && [ -f "$GAMEDIR/gamedata/WAVE/PBC/Pb1los7.wav" ]; then
    mv "$GAMEDIR/gamedata/WAVE/PBC/Pb1los7.wav" "$GAMEDIR/gamedata/WAVE/PBC/Pb1los07.wav" && echo "Pb1los7.wav -> Pb1los07.wav duzeltildi"
  fi
fi

export SDL_VIDEODRIVER=kmsdrm
export SDL_RENDER_DRIVER=vulkan
export LD_LIBRARY_PATH="$GAMEDIR/lib:$LD_LIBRARY_PATH"
export VK_LOADER_DEBUG=error

# conf backup (first launch only): keep a known-good copy next to conf/ so a
# broken config can be restored. Created once, never overwritten.
if [ -d "$GAMEDIR/conf" ] && [ ! -d "$GAMEDIR/conf.bak" ]; then
  mkdir -p "$GAMEDIR/conf.bak"
  cp -r "$GAMEDIR/conf/." "$GAMEDIR/conf.bak/"
  cat > "$GAMEDIR/read.me" <<'CONFBK'
If your game doesn't start, copy the contents of this conf.bak folder into the conf folder and try.
CONFBK
fi

# v39: Fn (b10) SDL guide tusu — config v4'teki screenshot aksiyonunu tetikler.
export SDL_GAMECONTROLLERCONFIG="${sdl_controllerconfig%,},guide:b10"
$GPTOKEYB "VolkyXWColl" -c "$GAMEDIR/VolkyXWColl.gptk" &
sleep 1
pgrep -a gptokeyb || echo "UYARI: gptokeyb calismiyor"
GPTOKEYB_PID=$!

pm_platform_helper "$GAMEDIR/VolkyXWColl"

./VolkyXWColl --game-data "$GAMEDIR/gamedata" --skip-intro
EXIT_CODE=$?
echo "VolkyXWColl exit code: $EXIT_CODE"

kill $GPTOKEYB_PID 2>/dev/null
pm_finish
exit $EXIT_CODE
