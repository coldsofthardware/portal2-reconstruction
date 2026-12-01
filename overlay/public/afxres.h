#pragma once

// Visual Studio Express does not install MFC or afxres.h.  Valve's resource
// scripts use afxres.h only for the standard Win32 resource constants, which
// the Windows SDK provides through winres.h.
#include <winresrc.h>

#ifndef IDC_STATIC
#define IDC_STATIC (-1)
#endif
