#!/bin/bash
# WRTST 시험 (WSL): NEXTOR2·NEXTOR3 가상 하드에서 _WRDRV 가 호스트 폴더 파일을 바꾸는지.
# 전제: /root/usb 에 USB 복사본(Machines, x86msx.ini, Storage Device/VMFolder/NEXTOR2·NEXTOR3), /root/usb_ini.orig, /root/re878/msxemu/build/fehost
set -e
T=/mnt/d/에뮬만들기/msx/msx용프로그램들/X86FC/tools/test
for NX in NEXTOR2 NEXTOR3; do
  N="/root/usb/Storage Device/VMFolder/$NX"; rm -f "$N/AUTOEXEC.BAT"
  cp "$T/WRTST.COM" "$N/Mypro/"
  python3 -c "open('$N/WTEST.TXT','wb').write(b'Q'*512)"
  cp /root/usb_ini.orig /root/usb/x86msx.ini
  python3 - <<'PY'
p='/root/usb/x86msx.ini'; b=open(p,'rb').read()
b=b.replace(b'Resume2=1',b'Resume2=0').replace(b'Resume=1',b'Resume=0'); open(p,'wb').write(b)
PY
  cd /root/re878/msxemu
  ACT=""; [ "$NX" = NEXTOR3 ] && ACT="FEACT=vhdkind:73 FEACT_F=1"
  env $ACT ROOT=/root/usb MACHINE="MSXturboR - Panasonic FS-A1GT" FEVHD=$NX FEVHD_F=2 \
   FETYPE="c:|cd mypro|wrtst|" FETYPE_F=1500 START=120 W=1280 H=800 KEYS=wait GAP=1 TAIL=1800 SHOT=/tmp/wr timeout 900 ./build/fehost > /tmp/wr.log 2>&1
  echo "== $NX: 호스트 WTEST.TXT 앞 8바이트 = $(head -c 8 "$N/WTEST.TXT")  (Z 면 쓰기 성공, Q 면 반영 안 됨)"
  ffmpeg -v error -y -i /tmp/wr_99.ppm "$T/wrtst_$NX.png" 2>/dev/null; echo "화면: $T/wrtst_$NX.png"
done
# 화면 저장: 마지막 화면 PPM → PNG (ffmpeg)
