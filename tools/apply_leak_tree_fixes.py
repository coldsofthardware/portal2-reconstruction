#!/usr/bin/env python3
"""Apply small reconstruction fixes to the non-git leak tree before building."""

import sys
from pathlib import Path

if len(sys.argv) != 2:
    raise SystemExit('usage: apply_leak_tree_fixes.py /path/to/portal-2-source')

root = Path(sys.argv[1])


def replace_once(relative, old, new):
    path = root / relative
    if not path.is_file():
        raise SystemExit(f'missing expected leak-tree file: {relative}')
    text = path.read_text(encoding='latin-1')
    if old not in text:
        if new in text:
            print(f'already fixed: {relative}')
            return
        raise SystemExit(f'expected source fragment not found in {relative}')
    path.write_text(text.replace(old, new, 1), encoding='latin-1')
    print(f'fixed: {relative}')


# GCC 13 reports __GNUC_MINOR__ as 2, so the original GCC 4.x version test
# wrongly selects an illegal static explicit template specialization.
replace_once(
    'public/tier1/utlbuffer.h',
    '#if defined(__clang__) || ( defined(__GNUC__) && __GNUC_MINOR__ >= 4 )\n'
    '#define STATIC_ARG\n'
    '#else\n'
    '#define STATIC_ARG static\n'
    '#endif',
    '#if defined(__clang__) || defined(__GNUC__)\n'
    '#define STATIC_ARG\n'
    '#else\n'
    '#define STATIC_ARG static\n'
    '#endif',
)

# Save/restore can legitimately reach the sound operator stack without an
# operators KeyValues object; other parts of the same system already treat
# that as a null state.
replace_once(
    'engine/audio/private/snd_op_sys/sos_system.cpp',
    'CSosOperatorStack *S_GetStack( CSosOperatorStack::SosStackType_t stackType, stack_data_t &stackData )\n'
    '{\n'
    '\tKeyValues *pOperatorsKV = stackData.m_pOperatorsKV;\n\n'
    '\tKeyValues *pStackListType = pOperatorsKV->GetFirstSubKey();',
    'CSosOperatorStack *S_GetStack( CSosOperatorStack::SosStackType_t stackType, stack_data_t &stackData )\n'
    '{\n'
    '\tKeyValues *pOperatorsKV = stackData.m_pOperatorsKV;\n'
    '\tif ( !pOperatorsKV )\n'
    '\t\treturn NULL;\n\n'
    '\tKeyValues *pStackListType = pOperatorsKV->GetFirstSubKey();',
)

# Direct dev-launched maps have no match session. Retail PC behavior requires
# offline defaults rather than dereferencing null session settings.
replace_once(
    'game/client/portal2/gameui/portal2/vingamemainmenu.cpp',
    '\tchar const *szNetwork = pGameSettings->GetString( "system/network", "offline" );\n'
    '\tchar const *szGameMode = pGameSettings->GetString( "game/mode", "coop" );\n'
    '\tchar const *szGameState = pGameSettings->GetString( "game/state", "lobby" );',
    '\tchar const *szNetwork = pGameSettings ? pGameSettings->GetString( "system/network", "offline" ) : "offline";\n'
    '\tchar const *szGameMode = pGameSettings ? pGameSettings->GetString( "game/mode", "coop" ) : "coop";\n'
    '\tchar const *szGameState = pGameSettings ? pGameSettings->GetString( "game/state", "lobby" ) : "lobby";',
)
replace_once(
    'game/client/portal2/gameui/portal2/vingamemainmenu.cpp',
    '\tchar const *szNetwork = pGameSettings->GetString( "system/network", "offline" );',
    '\tchar const *szNetwork = pGameSettings ? pGameSettings->GetString( "system/network", "offline" ) : "offline";',
)

# PC lobby creation deliberately passes null settings to GenericWaitScreen.
replace_once(
    'game/client/portal2/gameui/portal2/vgenericwaitscreen.cpp',
    '\tm_pAsyncOperationAbortable = ( IMatchAsyncOperation * ) pSettings->GetPtr( "options/asyncoperation", NULL );\n'
    '\tm_pWaitscreenCallbackInterface = ( IWaitscreenCallbackInterface * ) pSettings->GetPtr( "options/waitscreencallback", NULL );\n\n'
    '#if defined( PORTAL2_PUZZLEMAKER )\n'
    '\tm_hTargetFileHandle = pSettings->GetUint64( "options/filehandle", k_UGCHandleInvalid );',
    '\tm_pAsyncOperationAbortable = pSettings ? ( IMatchAsyncOperation * ) pSettings->GetPtr( "options/asyncoperation", NULL ) : NULL;\n'
    '\tm_pWaitscreenCallbackInterface = pSettings ? ( IWaitscreenCallbackInterface * ) pSettings->GetPtr( "options/waitscreencallback", NULL ) : NULL;\n\n'
    '#if defined( PORTAL2_PUZZLEMAKER )\n'
    '\tm_hTargetFileHandle = pSettings ? pSettings->GetUint64( "options/filehandle", k_UGCHandleInvalid ) : k_UGCHandleInvalid;',
)
