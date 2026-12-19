#!/bin/sh

if [ ! -d .kibot ]; then
  git clone https://github.com/DccDiyTools/kibot.git .kibot
else
  git -C .kibot pull
fi

# LOCAL_LIBS=""
# if [ -d /Applications/KiCad/KiCad.app/Contents/SharedSupport ]; then
#   LOCAL_LIBS="-v /Applications/KiCad/KiCad.app/Contents/SharedSupport:/usr/share/kicad/"
# fi

if [ ! -d ~/Documents/PcbDraw-Lib ]; then
  git clone https://github.com/yaqwsx/PcbDraw-Lib.git ~/Documents/PcbDraw-Lib
else
  git -C ~/Documents/PcbDraw-Lib pull
fi

if [ ! -d ~/Documents/DDT-PcbDraw-Lib ]; then
  git clone git@github.com:DccDiyTools/DDT-PcbDraw-Lib.git ~/Documents/DDT-PcbDraw-Lib
else
  git -C ~/Documents/DDT-PcbDraw-Lib pull
fi

docker run -it --rm \
  -v $(pwd):/work \
  -v $(pwd)/.kibot:/opt/kibot \
  -v ~/Documents/PcbDraw-Lib:/opt/PcbDraw-Lib \
  -v ~/Documents/DDT-PcbDraw-Lib:/opt/DDT-PcbDraw-Lib \
  -w /work \
  -e KIBOT_ROOT_SCRIPTS=/opt/kibot/kibot \
  -e PCBDRAW_LIB_PATH=/opt/PcbDraw-Lib:/opt/DDT-PcbDraw-Lib \
  ghcr.io/inti-cmnb/kicad10_auto_full:latest 

  #pip3 install git+https://github.com/yaqwsx/PcbDraw/@v1.4.0
  #
  # pcbdraw plot PowerSelectorBoard.kicad_pcb  pcb.svg -l KiCAD-base,pcbdraw,KiCAD-DDT
  #
  # pcbdraw libtemplate footprint --front /usr/share/kicad/footprints/Package_TO_SOT_SMD.pretty/SOT-89-3.kicad_mod /opt/DDT-PcbDraw-Lib/KiCAD-DDT/Package_TO_SOT_SMD/SOT-89-3.svg
  # pcbdraw libtemplate footprint --front /usr/share/kicad/footprints/Potentiometer_SMD.pretty/Potentiometer_Bourns_TC33X_Vertical.kicad_mod /opt/DDT-PcbDraw-Lib/KiCAD-DDT/Potentiometer_SMD/Potentiometer_Bourns_TC33X_Vertical.svg