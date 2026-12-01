// Minimal Linux PuzzleMaker implementation scaffold.
// This is intentionally inactive: it preserves the client ABI and game-system
// integration while the editor implementation is reconstructed.
#include "tier1/utlstring.h"
#include "puzzlemaker/puzzlemaker.h"
#include <cstring>

#if defined( POSIX )
#include <dlfcn.h>
#endif

class CPuzzleMakerStub final : public IPuzzleMaker
{
public:
	CPuzzleMakerStub() { std::memset( &m_Info, 0, sizeof( m_Info ) ); }

	void Connect( IFileSystem *, IVEngineClient *, IMaterialSystem *, CGlobalVarsBase *,
		IMDLCache *, IVModelInfoClient *, IVModelRender *, IStudioRender *,
		vgui::ISurface *, vgui::IInput *, vgui::IVGUILocalize *,
		IProcessUtils *, ICvar *, IGameEventManager2 * ) OVERRIDE {}
	void ApplySchemeSettings( vgui::IScheme * ) OVERRIDE {}
	void Show( bool bShow ) OVERRIDE { m_bVisible = bShow; }
	bool IsVisible() OVERRIDE { return m_bVisible; }
	bool FrameUpdate( bool ) OVERRIDE { return false; }
	void RenderPuzzleMaker( FlashlightState_t *, CTextureReference *, CTextureReference *, VMatrix * ) OVERRIDE {}
	void RenderPuzzleMakerGlow() OVERRIDE {}
	void RenderPuzzleMakerUI( int, int ) OVERRIDE {}
	bool ShouldRenderWorld() OVERRIDE { return true; }
	void UpdateSnapshot( ITexture * ) OVERRIDE {}
	bool GetDepthShadowState( FlashlightState_t & ) OVERRIDE { return false; }
	void OnKeyCodeTyped( ButtonCode_t ) OVERRIDE {}
	void OnKeyCodeReleased( ButtonCode_t ) OVERRIDE {}
	void OnMousePressed( ButtonCode_t ) OVERRIDE {}
	void OnMouseReleased( ButtonCode_t ) OVERRIDE {}
	void OnMouseDoublePressed( ButtonCode_t ) OVERRIDE {}
	void OnMouseWheeled( int ) OVERRIDE {}
	void OnCursorMoved( int, int ) OVERRIDE {}
	void NewPuzzle( bool ) OVERRIDE { std::memset( &m_Info, 0, sizeof( m_Info ) ); m_bActive = true; m_bUnsaved = false; m_bUncompiled = false; }
	void LoadPuzzle( const char *name ) OVERRIDE { m_Info.m_strPuzzleFileName = name ? name : ""; m_bActive = true; m_bUnsaved = false; m_bUncompiled = false; }
	void SavePuzzle( bool ) OVERRIDE { m_bUnsaved = false; m_bSaving = false; }
	void CompilePuzzle() OVERRIDE { m_bCompiling = false; m_bUncompiled = false; }
	void CancelCompile() OVERRIDE { m_bCompiling = false; }
	bool IsCompiling() OVERRIDE { return false; }
	void SetActive( bool bActive ) OVERRIDE { m_bActive = bActive; if ( !bActive ) m_bVisible = false; }
	bool GetActive() const OVERRIDE { return m_bActive; }
	bool HasUnsavedChanges() OVERRIDE { return m_bUnsaved; }
	bool HasUncompiledChanges() OVERRIDE { return m_bUncompiled; }
	bool HasErrors() OVERRIDE { return false; }
	bool IsOverLimits() OVERRIDE { return false; }
	bool IsSaving() OVERRIDE { return m_bSaving; }
	void TakeScreenshotAsync( void (*pt2Callback)( const char * ), bool, bool ) OVERRIDE { if ( pt2Callback ) pt2Callback( nullptr ); }
	const PuzzleFilesInfo_t &GetPuzzleInfo() const OVERRIDE { return m_Info; }
	void SetPuzzleInfo( const PuzzleFilesInfo_t &info ) OVERRIDE { m_Info = info; m_bUnsaved = true; }
	bool CanShowInGameMenu() OVERRIDE { return true; }
	void RestartSounds() OVERRIDE {}
	void StopSounds() OVERRIDE {}
	float GetCurrentCompileProgress( int *pnFailedErrorCode, CUtlString *pstrFailedProcess, PuzzleCompileSteps *peCompileStep ) OVERRIDE
	{
		if ( pnFailedErrorCode ) *pnFailedErrorCode = 0;
		if ( pstrFailedProcess ) pstrFailedProcess->Clear();
		if ( peCompileStep ) *peCompileStep = PUZZLE_COMPILE_NONE;
		return 1.0f;
	}
	void GetTagsForCurrentPuzzle( CUtlVector<const char *> & ) OVERRIDE {}
	bool RequestQuitGame( PuzzleMakerQuitReason_t ) OVERRIDE { return true; }
	bool CanQuitGame() OVERRIDE { return true; }
	void QuitGame() OVERRIDE { SetActive( false ); }
	void PostInit( CPuzzleMakerFrame * ) OVERRIDE {}
	void LevelInitPreEntity() OVERRIDE {}
	void LevelInitPostEntity() OVERRIDE {}
	void LevelShutdownPostEntity() OVERRIDE { m_bActive = false; m_bVisible = false; }
	void Shutdown() OVERRIDE {}
	void LoadPuzzle_Dev( const char *name ) OVERRIDE { LoadPuzzle( name ); }
	void SavePuzzle_Dev( const char *name ) OVERRIDE { if ( name ) m_Info.m_strPuzzleFileName = name; SavePuzzle( false ); }
	void ExportPuzzle_Dev( const char * ) OVERRIDE {}
	void PublishPuzzle_Dev() OVERRIDE {}
	void AutoSave_Dev() OVERRIDE {}
	void UpdateSaveFileVersion( KeyValues *, const char * ) OVERRIDE {}
	bool IsInCoopSession() OVERRIDE { return m_Info.m_bIsCoop; }

private:
	PuzzleFilesInfo_t m_Info;
	bool m_bActive = false;
	bool m_bVisible = false;
	bool m_bSaving = false;
	bool m_bCompiling = false;
	bool m_bUnsaved = false;
	bool m_bUncompiled = false;
};

static CPuzzleMakerStub s_PuzzleMakerStub;
IPuzzleMaker *g_pPuzzleMaker = &s_PuzzleMakerStub;

#if defined( POSIX )
// Prefer Valve's legal depot-provided Linux implementation when it is present.
// The stub remains as a fallback so client.so still boots in source-only builds.
void PuzzleMaker_LoadNativeLinuxImplementation()
{
	static bool s_bTriedNativeLoad = false;
	if ( s_bTriedNativeLoad )
		return;
	s_bTriedNativeLoad = true;

	dlerror();
	void *pModule = dlopen( "puzzlemaker_dll.so", RTLD_NOW | RTLD_LOCAL );
	if ( !pModule )
	{
		Warning( "PuzzleMaker: native puzzlemaker_dll.so unavailable (%s); using inactive stub.\n", dlerror() );
		return;
	}

	void **ppNativePuzzleMaker = reinterpret_cast<void **>( dlsym( pModule, "g_pPuzzleMaker" ) );
	if ( ppNativePuzzleMaker && *ppNativePuzzleMaker )
	{
		g_pPuzzleMaker = reinterpret_cast<IPuzzleMaker *>( *ppNativePuzzleMaker );
		Msg( "PuzzleMaker: using native puzzlemaker_dll.so.\n" );
		return;
	}

	Warning( "PuzzleMaker: g_pPuzzleMaker export missing; using inactive stub.\n" );
	dlclose( pModule );
}
#else
void PuzzleMaker_LoadNativeLinuxImplementation() {}
#endif
