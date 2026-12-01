#!/usr/bin/env python3
import sys
from pathlib import Path

def resolve_case(base, rel):
    p = base
    for part in rel.replace('\\','/').split('/'):
        if part in ('','.'):
            continue
        if part == '..':
            p = p.parent
            continue
        q = p / part
        if q.exists():
            p = q
            continue
        if not p.is_dir():
            return None
        entries = {x.name.lower(): x.name for x in p.iterdir()}
        n = entries.get(part.lower())
        if n is None:
            return None
        p = p / n
    return p

def fix(path):
    path = Path(path)
    base = path.parent
    lines = path.read_text(errors='ignore').splitlines(True)
    out=[]; changed=0
    for line in lines:
        words=line.replace('\\',' ').split()
        newline=line
        for w in words:
            token=w.strip()
            if not (token.lower().endswith(('.cpp','.c','.cc','.h','.hpp','.inl'))):
                continue
            if token.startswith('-') or token.startswith('$('):
                continue
            cand=(base/token).resolve() if not token.startswith('/') else Path(token)
            if cand.exists():
                continue
            rel=token[2:] if token.startswith('./') else token
            r=resolve_case(base, rel)
            if r:
                try:
                    rep=str(r.relative_to(base))
                except ValueError:
                    import os
                    rep=os.path.relpath(str(r),str(base))
                newline=newline.replace(token,rep)
                changed+=1
        out.append(newline)
    path.write_text(''.join(out))
    print(path, 'fixed', changed)

for x in sys.argv[1:]:
    fix(x)
