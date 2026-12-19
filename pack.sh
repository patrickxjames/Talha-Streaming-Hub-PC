set -e
cp -r app build/win/resources/
python - <<'PY'
from pathlib import Path
r=Path('build/win')
with open('build/remove.nsh','w') as f:
 for p in sorted(r.rglob('*'),key=lambda p:-len(p.parts)):
  print(('Delete' if p.is_file() else 'RMDir')+' "$INSTDIR'+chr(92)+str(p.relative_to(r)).replace('/',chr(92))+'"',file=f)
PY
NSISDIR=$PWD/build/usr/share/nsis build/usr/bin/makensis -V3 setup.nsi > build/pkglog
tail -10 build/pkglog
