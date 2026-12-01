// Linux hybrid-build localization module. Implements the Portal 2 Localize_001
// interface without the missing original localize project.
#include "localize/ilocalize.h"
#include "interfaces/interfaces.h"
#include "tier1/interface.h"
#include "tier1/strtools.h"
#include "tier1/utlvector.h"
#include "tier1/utlstring.h"
#include "unicodefilehelpers.h"
#include "filesystem.h"
#include <wchar.h>
#include <string.h>

struct LocalizeEntry_t
{
	CUtlString name;
	CUtlString file;
	CUtlVector<wchar_t> value;
};

static int UCS2ToWideString( const ucs2 *input, wchar_t *output, int outputChars )
{
	if ( !output || outputChars <= 0 )
		return 0;
	if ( !input )
	{
		output[0] = 0;
		return 1;
	}

	int written = 0;
	while ( *input && written < outputChars - 1 )
	{
		unsigned int codepoint = *input++;
		if ( codepoint >= 0xD800 && codepoint <= 0xDBFF && input[0] >= 0xDC00 && input[0] <= 0xDFFF )
		{
			codepoint = 0x10000 + ( ( codepoint - 0xD800 ) << 10 ) + ( input[0] - 0xDC00 );
			++input;
		}
		output[written++] = (wchar_t)codepoint;
	}
	output[written] = 0;
	return written + 1;
}

class CLocalizeLinux final : public CBaseAppSystem<ILocalize>
{
public:
	bool AddFile( const char *fileName, const char *pPathID = NULL, bool bIncludeFallbackSearchPaths = false ) OVERRIDE
	{
		Msg( "localize_linux: AddFile request %s path=%s\n", fileName ? fileName : "(null)", pPathID ? pPathID : "(null)" );
		if ( !fileName || !fileName[0] )
			return false;

		// Source localization files are requested as *_%language%.txt. The
		// original localize module resolves that to the selected language and
		// always falls back to English. This hybrid build uses English first.
		if ( const char *pLanguageToken = strstr( fileName, "%language%" ) )
		{
			char resolved[MAX_PATH];
			int prefixLength = (int)( pLanguageToken - fileName );
			Q_snprintf( resolved, sizeof( resolved ), "%.*senglish%s", prefixLength, fileName, pLanguageToken + strlen( "%language%" ) );
			Msg( "localize_linux: resolved %s to %s\n", fileName, resolved );
			return AddFile( resolved, pPathID, bIncludeFallbackSearchPaths );
		}

		m_Files.AddToTail( fileName );
		if ( !g_pFullFileSystem )
			return true;

		FileHandle_t file = g_pFullFileSystem->Open( fileName, "rb", pPathID );
		if ( !file )
		{
			Msg( "localize_linux: open failed %s\n", fileName );
			return false;
		}

		int fileSize = g_pFullFileSystem->Size( file );
		if ( fileSize <= 0 )
		{
			g_pFullFileSystem->Close( file );
			return false;
		}

		CUtlVector<unsigned char> fileBytes;
		fileBytes.SetCount( fileSize + 2 );
		int bytesRead = g_pFullFileSystem->ReadEx( fileBytes.Base(), fileSize + 2, fileSize, file );
		g_pFullFileSystem->Close( file );
		if ( bytesRead != fileSize )
		{
			Msg( "localize_linux: short read %s got=%d want=%d\n", fileName, bytesRead, fileSize );
			return false;
		}

		fileBytes[fileSize] = 0;
		fileBytes[fileSize + 1] = 0;

		// Valve localization files are UTF-16LE with a byte-order mark.
		if ( fileBytes[0] != 0xFF || fileBytes[1] != 0xFE )
		{
			Msg( "localize_linux: bad BOM %s bytes=%02x %02x size=%d\n", fileName, fileBytes[0], fileBytes[1], fileSize );
			return false;
		}

		ucs2 *data = (ucs2 *)( fileBytes.Base() + 2 );
		bool bParsed = ParseUnicodeLocalizationFile( data, fileName );
		Msg( "localize_linux: %s parsed=%d entries=%d\n", fileName, bParsed ? 1 : 0, m_Entries.Count() );
		return bParsed;
	}

	void RemoveAll() OVERRIDE { m_Entries.PurgeAndDeleteElements(); m_Files.RemoveAll(); }

	wchar_t *Find( const char *tokenName ) OVERRIDE
	{
		LocalizeEntry_t *e = FindEntry( tokenName );
		return e ? e->value.Base() : NULL;
	}

	const wchar_t *FindSafe( const char *tokenName ) OVERRIDE
	{
		wchar_t *p = Find( tokenName );
		if ( p )
			return p;
		static wchar_t missing[256];
		char tmp[220];
		Q_snprintf( tmp, sizeof(tmp), "#%s", tokenName ? tokenName : "" );
		ConvertANSIToUnicode( tmp, missing, sizeof(missing) );
		return missing;
	}

	int ConvertANSIToUnicode( const char *ansi, wchar_t *unicode, int unicodeBufferSizeInBytes ) OVERRIDE
	{
		if ( !unicode || unicodeBufferSizeInBytes <= 0 ) return 0;
		int chars = unicodeBufferSizeInBytes / sizeof(wchar_t);
		if ( !ansi ) { unicode[0] = 0; return 1; }
		int i = 0;
		for ( ; ansi[i] && i < chars - 1; ++i )
			unicode[i] = (unsigned char)ansi[i];
		unicode[i] = 0;
		return i + 1;
	}

	int ConvertUnicodeToANSI( const wchar_t *unicode, char *ansi, int ansiBufferSize ) OVERRIDE
	{
		if ( !ansi || ansiBufferSize <= 0 ) return 0;
		if ( !unicode ) { ansi[0] = 0; return 1; }
		int i = 0;
		for ( ; unicode[i] && i < ansiBufferSize - 1; ++i )
			ansi[i] = unicode[i] < 128 ? (char)unicode[i] : '?';
		ansi[i] = 0;
		return i + 1;
	}

	LocalizeStringIndex_t FindIndex( const char *tokenName ) OVERRIDE
	{
		if ( tokenName && tokenName[0] == '#' )
			++tokenName;
		for ( int i = 0; i < m_Entries.Count(); ++i )
		{
			if ( !Q_stricmp( m_Entries[i]->name, tokenName ? tokenName : "" ) )
				return i + 1;
		}
		return LOCALIZE_INVALID_STRING_INDEX;
	}

	const char *GetNameByIndex( LocalizeStringIndex_t index ) OVERRIDE { LocalizeEntry_t *e = Entry(index); return e ? e->name.Get() : ""; }
	wchar_t *GetValueByIndex( LocalizeStringIndex_t index ) OVERRIDE { LocalizeEntry_t *e = Entry(index); return e ? e->value.Base() : NULL; }
	LocalizeStringIndex_t GetFirstStringIndex() OVERRIDE { return m_Entries.Count() ? 1 : LOCALIZE_INVALID_STRING_INDEX; }
	LocalizeStringIndex_t GetNextStringIndex( LocalizeStringIndex_t index ) OVERRIDE { return ( index >= 1 && index < (LocalizeStringIndex_t)m_Entries.Count() ) ? index + 1 : LOCALIZE_INVALID_STRING_INDEX; }

	void AddString( const char *tokenName, wchar_t *unicodeString, const char *fileName ) OVERRIDE
	{
		if ( tokenName && tokenName[0] == '#' )
			++tokenName;
		LocalizeEntry_t *e = FindEntry( tokenName );
		if ( !e )
		{
			e = new LocalizeEntry_t;
			e->name = tokenName ? tokenName : "";
			m_Entries.AddToTail( e );
		}
		e->file = fileName ? fileName : "";
		e->value.RemoveAll();
		if ( unicodeString )
		{
			int n = wcslen( unicodeString );
			e->value.SetCount( n + 1 );
			memcpy( e->value.Base(), unicodeString, ( n + 1 ) * sizeof(wchar_t) );
		}
		else
		{
			e->value.SetCount( 1 );
			e->value[0] = 0;
		}
	}

	void SetValueByIndex( LocalizeStringIndex_t index, wchar_t *newValue ) OVERRIDE { if ( Entry(index) ) AddString( Entry(index)->name, newValue, Entry(index)->file ); }
	bool SaveToFile( const char *fileName ) OVERRIDE { return false; }
	int GetLocalizationFileCount() OVERRIDE { return m_Files.Count(); }
	const char *GetLocalizationFileName( int index ) OVERRIDE { return index >= 0 && index < m_Files.Count() ? m_Files[index].Get() : ""; }
	const char *GetFileNameByIndex( LocalizeStringIndex_t index ) OVERRIDE { LocalizeEntry_t *e = Entry(index); return e ? e->file.Get() : ""; }

	void ReloadLocalizationFiles() OVERRIDE
	{
		// Runtime language switching is not needed for the English hybrid boot.
	}

	void ConstructString( wchar_t *out, int bytes, const char *tokenName, KeyValues *vars ) OVERRIDE { CopyWide( out, bytes, FindSafe( tokenName ) ); }
	void ConstructString( wchar_t *out, int bytes, LocalizeStringIndex_t index, KeyValues *vars ) OVERRIDE { CopyWide( out, bytes, GetValueByIndex(index) ? GetValueByIndex(index) : L"" ); }
	void SetTextQuery( ILocalizeTextQuery *pQuery ) OVERRIDE { m_pTextQuery = pQuery; }
	void InstallChangeCallback( ILocalizationChangeCallback *pCallback ) OVERRIDE { if ( m_Callbacks.Find(pCallback) < 0 ) m_Callbacks.AddToTail(pCallback); }
	void RemoveChangeCallback( ILocalizationChangeCallback *pCallback ) OVERRIDE { m_Callbacks.FindAndRemove(pCallback); }
	wchar_t *GetAsianFrequencySequence( const char * ) OVERRIDE { return NULL; }

	const char *FindAsUTF8( const char *tokenName ) OVERRIDE
	{
		wchar_t *w = Find( tokenName );
		if ( !w )
			return tokenName ? tokenName : "";
		static char utf8[2048];
		V_UnicodeToUTF8( w, utf8, sizeof(utf8) );
		return utf8;
	}

protected:
	void ConstructStringVArgsInternal( char *out, int bytes, const char *fmt, int, va_list ) OVERRIDE { if ( out && bytes > 0 ) Q_strncpy( out, fmt ? fmt : "", bytes ); }
	void ConstructStringVArgsInternal( wchar_t *out, int bytes, const wchar_t *fmt, int, va_list ) OVERRIDE { CopyWide( out, bytes, fmt ? fmt : L"" ); }
	void ConstructStringKeyValuesInternal( char *out, int bytes, const char *fmt, KeyValues * ) OVERRIDE { ConstructStringVArgsInternal( out, bytes, fmt, 0, NULL ); }
	void ConstructStringKeyValuesInternal( wchar_t *out, int bytes, const wchar_t *fmt, KeyValues * ) OVERRIDE { CopyWide( out, bytes, fmt ? fmt : L"" ); }

private:
	enum ParserState_t
	{
		STATE_BASE,
		STATE_TOKENS,
	};

	bool ParseUnicodeLocalizationFile( ucs2 *data, const char *fileName )
	{
		ParserState_t state = STATE_BASE;
		bool bAddedAny = false;
		while ( true )
		{
			bool bQuoted = false;
			ucs2 keyToken[128];
			data = ReadUnicodeToken( data, keyToken, ARRAYSIZE( keyToken ), bQuoted );
			if ( !keyToken[0] )
				break;

			char key[128];
			V_UCS2ToUTF8( keyToken, key, sizeof(key) );
			if ( !strnicmp( key, "//", 2 ) )
			{
				data = ReadToEndOfLine( data );
				continue;
			}

			ucs2 valueToken[4096];
			data = ReadUnicodeToken( data, valueToken, ARRAYSIZE( valueToken ), bQuoted );
			if ( !valueToken[0] && !bQuoted )
				break;

			if ( state == STATE_BASE )
			{
				if ( !stricmp( key, "Tokens" ) )
					state = STATE_TOKENS;
				else if ( !stricmp( key, "}" ) )
					break;
				continue;
			}

			if ( !stricmp( key, "}" ) )
			{
				state = STATE_BASE;
				continue;
			}

			// In non-English files Valve skips keys explicitly tagged [english].
			// This build currently loads English, where those keys are valid.
			wchar_t wideValue[4096];
			UCS2ToWideString( valueToken, wideValue, ARRAYSIZE( wideValue ) );
			AddString( key, wideValue, fileName );
			bAddedAny = true;

			// A platform/language conditional may follow the value. Consume it so
			// it is not mistaken for the next key. Conditions are currently all
			// accepted rather than evaluated; this preserves usable base text.
			bool bConditionalQuoted = false;
			ucs2 conditional[256];
			ucs2 *afterConditional = ReadUnicodeToken( data, conditional, ARRAYSIZE( conditional ), bConditionalQuoted );
			if ( !bConditionalQuoted && conditional[0] == '[' )
				data = afterConditional;
		}
		return bAddedAny;
	}

	LocalizeEntry_t *Entry( LocalizeStringIndex_t index ) { return index >= 1 && index <= (LocalizeStringIndex_t)m_Entries.Count() ? m_Entries[index - 1] : NULL; }
	LocalizeEntry_t *FindEntry( const char *tokenName ) { int i = FindIndex( tokenName ); return i == LOCALIZE_INVALID_STRING_INDEX ? NULL : Entry(i); }
	static void CopyWide( wchar_t *out, int bytes, const wchar_t *in )
	{
		if ( !out || bytes <= 0 ) return;
		int max = bytes / sizeof(wchar_t);
		int i = 0;
		for ( ; in && in[i] && i < max - 1; ++i ) out[i] = in[i];
		out[i] = 0;
	}

	CUtlVector<LocalizeEntry_t*> m_Entries;
	CUtlVector<CUtlString> m_Files;
	CUtlVector<ILocalizationChangeCallback*> m_Callbacks;
	ILocalizeTextQuery *m_pTextQuery = NULL;
};

static CLocalizeLinux g_Localize;
EXPOSE_SINGLE_INTERFACE_GLOBALVAR( CLocalizeLinux, ILocalize, LOCALIZE_INTERFACE_VERSION, g_Localize );
