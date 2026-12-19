set -e
cp -r app build/win/resources/
python - <<'PY'
from pathlib import Path
r=Path('build/win')
obsolete=sorted(p for p in (r/'locales').glob('*.pak') if p.name!='en-US.pak')
with open('build/upgrade.nsh','w') as cleanup:
 for p in obsolete:
  print('Delete "$INSTDIR'+chr(92)+'locales'+chr(92)+p.name+'"',file=cleanup)
  p.unlink()
with open('build/remove.nsh','w') as f:
 for p in sorted(r.rglob('*'),key=lambda p:-len(p.parts)):
  print(('Delete' if p.is_file() else 'RMDir')+' "$INSTDIR'+chr(92)+str(p.relative_to(r)).replace('/',chr(92))+'"',file=f)
PY
NSISDIR=$PWD/build/usr/share/nsis build/usr/bin/makensis -V3 setup.nsi > build/pkglog
tail -10 build/pkglog
