#!/usr/bin/env python3
import os, re, subprocess, sys
from pathlib import Path

ROOT = Path(os.environ.get('PORTAL2_SOURCE_ROOT', os.getcwd())).resolve()
PROJECTS = [
    ('ivp/havana/havok/hk_base', 'hk_base'),
    ('ivp/havana/havok/hk_math', 'hk_math'),
    ('ivp/havana', 'havana_constraints'),
    ('ivp/ivp_compact_builder', 'ivp_compactbuilder'),
    ('ivp/ivp_physics', 'ivp_physics'),
]

def block(text, name):
    m = re.search(r'^\s*%s\s*=\s*\[' % name, text, re.M)
    if not m: return []
    start = m.end(); depth = 1; i = start
    while i < len(text) and depth:
        if text[i] == '[': depth += 1
        elif text[i] == ']': depth -= 1
        i += 1
    return re.findall(r"['\"]([^'\"]+)['\"]", text[start:i-1])

base_flags = [
    '-m32','-march=pentium4','-mtune=core2','-msse2','-mfpmath=sse','-fPIC',
    '-O2','-g0','-std=gnu++11','-fpermissive','-Wno-narrowing','-Wno-write-strings',
    '-Wno-unused-parameter','-Wno-sign-compare','-fno-strict-aliasing',
    '-DNDEBUG','-DGNUC','-DPOSIX','-D_POSIX','-D_LINUX','-DLINUX','-DCOMPILER_GCC',
    '-DVPHYSICS_EXPORTS','-DHAVANA_CONSTRAINTS','-DHAVOK_MOPP','-DIVP_VERSION_SDK',
]
base_includes = [
    ROOT/'public', ROOT/'public/tier0', ROOT/'public/tier1', ROOT/'common',
    ROOT/'ivp/ivp_intern', ROOT/'ivp/ivp_collision', ROOT/'ivp/ivp_physics',
    ROOT/'ivp/ivp_surface_manager', ROOT/'ivp/ivp_utility', ROOT/'ivp/ivp_controller',
    ROOT/'ivp/ivp_compact_builder', ROOT/'ivp/havana/havok', ROOT/'ivp/havana',
]

def compile_project(rel, name):
    pdir = ROOT/rel
    text = (pdir/'wscript').read_text(errors='ignore')
    sources = block(text, 'source')
    includes = block(text, 'includes')
    outdir = pdir/f'obj_{name}_linux32'
    outdir.mkdir(exist_ok=True)
    objs=[]; failed=[]
    incargs=[]
    for inc in base_includes:
        incargs += ['-I', str(inc)]
    for inc in includes:
        incargs += ['-I', str((pdir/inc).resolve())]
    for src in sources:
        sp = (pdir/src).resolve()
        if not sp.exists():
            print(f'MISSING {name}: {src}')
            failed.append(src); continue
        obj = outdir/(sp.name + '.o')
        cmd = ['g++'] + base_flags + incargs + ['-c', str(sp), '-o', str(obj)]
        r = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        if r.returncode:
            print(f'FAIL {name}: {src}')
            print('\n'.join(r.stdout.splitlines()[-35:]))
            failed.append(src)
        else:
            objs.append(str(obj))
    if not failed and objs:
        lib = ROOT/'lib/common/linux32'/f'{name}.a'
        lib.parent.mkdir(parents=True, exist_ok=True)
        subprocess.run(['ar','rcs',str(lib)]+objs, check=True)
        print(f'OK {name}: {len(objs)} objects -> {lib}')
        return True
    print(f'FAILED {name}: {len(failed)} failed/missing, {len(objs)} objects compiled')
    return False

ok=True
for rel,name in PROJECTS:
    if not compile_project(rel,name): ok=False
sys.exit(0 if ok else 1)


def build_vphysics_dll():
    pdir=ROOT/'vphysics'
    text=(pdir/'wscript').read_text(errors='ignore')
    sources=block(text,'source')
    outdir=pdir/'obj_vphysics_linux32'
    outdir.mkdir(exist_ok=True)
    incs=[pdir,ROOT/'public',ROOT/'public/tier0',ROOT/'public/tier1',ROOT/'ivp/ivp_intern',ROOT/'ivp/ivp_collision',ROOT/'ivp/ivp_physics',ROOT/'ivp/ivp_surface_manager',ROOT/'ivp/ivp_utility',ROOT/'ivp/ivp_controller',ROOT/'ivp/ivp_compact_builder',ROOT/'ivp/havana/havok',ROOT/'ivp/havana']
    incargs=[]
    for inc in incs: incargs += ['-I',str(inc)]
    objs=[]; failed=[]
    flags=base_flags+['-fvisibility=hidden']
    for src in sources:
        sp=(pdir/src).resolve()
        if not sp.exists():
            print('MISSING vphysics:',src); failed.append(src); continue
        obj=outdir/(sp.name+'.o')
        cmd=['g++']+flags+incargs+['-c',str(sp),'-o',str(obj)]
        r=subprocess.run(cmd,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        if r.returncode:
            print('FAIL vphysics:',src)
            print('\n'.join(r.stdout.splitlines()[-35:]))
            failed.append(src)
        else: objs.append(str(obj))
    if failed:
        print(f'FAILED vphysics: {len(failed)} failed/missing, {len(objs)} objects compiled')
        return False
    out=ROOT/'game/bin/vphysics.so'
    out.parent.mkdir(parents=True,exist_ok=True)
    libs=[
        ROOT/'lib/common/linux32/havana_constraints.a',ROOT/'lib/common/linux32/hk_math.a',ROOT/'lib/common/linux32/hk_base.a',ROOT/'lib/common/linux32/ivp_compactbuilder.a',ROOT/'lib/common/linux32/ivp_physics.a',
        ROOT/'lib/public/linux32/mathlib.a',ROOT/'lib/public/linux32/tier1.a',ROOT/'lib/public/linux32/tier2.a',
        ROOT/'lib/public/linux32/interfaces.a',ROOT/'lib/public/linux32/libtier0.so',ROOT/'lib/public/linux32/libvstdlib.so'
    ]
    cmd=['g++','-m32','-shared','-o',str(out)]+objs+[str(x) for x in libs]+['-lpthread','-ldl']
    r=subprocess.run(cmd,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    if r.returncode:
        print('LINK FAIL vphysics')
        print('\n'.join(r.stdout.splitlines()[-80:]))
        return False
    print('OK vphysics.so ->',out)
    return True


if '--dll' in sys.argv:
    sys.exit(0 if build_vphysics_dll() else 1)
