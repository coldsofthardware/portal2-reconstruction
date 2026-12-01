// Windows hybrid-build Bink replacement.
// The proprietary Bink SDK is not present in this source drop.  This module
// preserves the engine's IBik ABI and module interface while reporting video
// playback as unavailable.  It intentionally does not pretend to decode BIK.
#include "avi/ibik.h"
#include "interfaces/interfaces.h"
#include "tier1/interface.h"

class CBikStub : public CBaseAppSystem<IBik>
{
public:
	BIKMaterial_t CreateMaterial( const char *, const char *, const char *, int ) OVERRIDE { return BIKMATERIAL_INVALID; }
	void DestroyMaterial( BIKMaterial_t ) OVERRIDE {}
	bool Update( BIKMaterial_t ) OVERRIDE { return false; }
	bool ReadyForSwap( BIKMaterial_t ) OVERRIDE { return false; }
	IMaterial* GetMaterial( BIKMaterial_t ) OVERRIDE { return NULL; }
	void GetTexCoordRange( BIKMaterial_t, float *pMaxU, float *pMaxV ) OVERRIDE
	{
		if ( pMaxU ) *pMaxU = 0.0f;
		if ( pMaxV ) *pMaxV = 0.0f;
	}
	void GetFrameSize( BIKMaterial_t, int *pWidth, int *pHeight ) OVERRIDE
	{
		if ( pWidth ) *pWidth = 0;
		if ( pHeight ) *pHeight = 0;
	}
	int GetFrameRate( BIKMaterial_t ) OVERRIDE { return 0; }
	int GetFrameCount( BIKMaterial_t ) OVERRIDE { return 0; }
	int GetFrame( BIKMaterial_t ) OVERRIDE { return 0; }
	void SetFrame( BIKMaterial_t, float ) OVERRIDE {}
#if defined( WIN32 ) && !defined( _X360 )
	bool SetDirectSoundDevice( void * ) OVERRIDE { return false; }
	bool SetMilesSoundDevice( void * ) OVERRIDE { return false; }
#elif defined( LINUX )
	bool SetSDLDevice( int, uint16, int ) OVERRIDE { return false; }
	bool SDLMixerAudioCallback( void *, int ) OVERRIDE { return false; }
#endif
	void Pause( BIKMaterial_t ) OVERRIDE {}
	void Unpause( BIKMaterial_t ) OVERRIDE {}
	int GetGlobalMaterialAllocationNumber( void ) OVERRIDE { return 0; }
	bool PrecacheMovie( const char *, const char * = NULL ) OVERRIDE { return false; }
	void *GetPrecachedMovie( const char * ) OVERRIDE { return NULL; }
	void EvictPrecachedMovie( const char * ) OVERRIDE {}
	void EvictAllPrecachedMovies() OVERRIDE {}
	void UpdateVolume( BIKMaterial_t ) OVERRIDE {}
	bool IsMovieResidentInMemory( BIKMaterial_t ) OVERRIDE { return false; }
};

static CBikStub g_BIK;
EXPOSE_SINGLE_INTERFACE_GLOBALVAR( CBikStub, IBik, BIK_INTERFACE_VERSION, g_BIK );
