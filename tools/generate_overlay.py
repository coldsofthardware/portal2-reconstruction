#!/usr/bin/env python3
"""Copy source-level additions/changes from a working Portal 2 tree into overlay/.

This is a maintainer tool, not required for normal users. Binary build outputs,
object directories, runtime copies, and generated dependency build trees are
intentionally excluded.
"""
import os, shutil, sys

SRC_EXT = {
    '.cpp','.h','.hxx','.c','.cc','.cxx','.hpp','.inl','.inc','.vpc','.vgc','.mak',
    '.py','.sh','.txt','.in','.nut','.s','.S','.asm','.def','.res','.rc','.wscript',
    '.lua','.vpj','.vcd','.vs','.ps','.fx','.fxc','.cfg','.md'
}

def include(path):
    ext = os.path.splitext(path)[1]
    low = path.lower()
    if '/obj_' in low or low.startswith('obj_') or '/build-linux32/' in low or '/.deps/' in low:
        return False
    if low.startswith('game/bin/') or low.startswith('lib/common/') or low.startswith('lib/public/') or low.startswith('lib/hammer/'):
        return False
    return ext in SRC_EXT or os.path.basename(path) in {'Makefile', 'wscript', 'configure', 'config.guess', 'config.sub', 'depcomp', 'install-sh', 'missing'}

def all_files(root):
    for dp, _, files in os.walk(root):
        for name in files:
            yield os.path.relpath(os.path.join(dp, name), root)

def same_file(a, b):
    if os.path.getsize(a) != os.path.getsize(b):
        return False
    with open(a, 'rb') as fa, open(b, 'rb') as fb:
        while True:
            ba = fa.read(1024 * 1024); bb = fb.read(1024 * 1024)
            if ba != bb: return False
            if not ba: return True

def main():
    if len(sys.argv) != 4:
        raise SystemExit('usage: generate_overlay.py PRISTINE_ROOT WORKING_ROOT OVERLAY_ROOT')
    pristine, working, overlay = map(os.path.abspath, sys.argv[1:])
    old = set(all_files(pristine)); new = set(all_files(working))
    entries = []
    for rel in sorted(new):
        if not include(rel):
            continue
        src = os.path.join(working, rel)
        oldpath = os.path.join(pristine, rel)
        if rel not in old:
            kind = 'added'
        elif not same_file(oldpath, src):
            kind = 'changed'
        else:
            continue
        dst = os.path.join(overlay, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        shutil.copy2(src, dst)
        entries.append((kind, rel))
    with open(os.path.join(overlay, 'MANIFEST.txt'), 'w') as f:
        for kind, rel in entries:
            f.write(f'{kind}\t{rel}\n')
    print(f'overlay files: {len(entries)}')
    print(f'added: {sum(1 for k,_ in entries if k == "added")}')
    print(f'changed: {sum(1 for k,_ in entries if k == "changed")}')

if __name__ == '__main__':
    main()
