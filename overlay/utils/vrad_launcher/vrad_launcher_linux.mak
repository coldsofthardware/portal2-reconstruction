NAME=vrad_launcher
SRCROOT=../..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\..\game\bin;%path% if exist ..\..\devtools\bin\vpc.exe ..\..\devtools\bin\vpc.exe -crcstring __ -crc vrad_launcher.vpc 749ce929 -crc ../../vpc_scripts/source_exe_con_base.vpc d3d5dac0 -crc ../../vpc_scripts/source_exe_posix_base.vpc 6fd8321a -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/loadaddress.vpc 801ae6a8

# If no configuration is specified, "release" will be used.
ifeq "$(CFG)" ""
CFG=release
endif

#
#
# CFG=debug
#
#

ifeq "$(CFG)" "debug"

GCC_ExtraCompilerFlags=
GCC_ExtraLinkerFlags=
SymbolVisibility=hidden
OptimizerLevel=-gdwarf-2 -g2 $(OptimizerLevel_CompilerSpecific)
SystemLibraries=
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vrad_launcher -D_DLL_EXT=_linux.so -DDEDICATED -D_LINUX -DLINUX -DPOSIX -D_POSIX -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../../common ../../public ../../public/tier0 ../../public/tier1 
CONFTYPE=exe
OUTPUTFILE=../../../game/bin/vrad_linux



CPPFILES= \
    stdafx.cpp \
    vrad_launcher.cpp \


LIBFILES = \
    ../../lib/public/linux64/interfaces_linux.a \
    -L../../lib/public/linux64 -ltier0_linux \
    -L../../lib/public/linux64 -lvstdlib_linux \
    ../../lib/public/linux64/tier1_linux.a \


LIBFILENAMES = \
    ../../lib/public/linux64/interfaces_linux.a \
    ../../lib/public/linux64/libtier0_linux.so \
    ../../lib/public/linux64/libvstdlib_linux.so \
    ../../lib/public/linux64/tier1_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/stdafx.P: stdafx.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/stdafx.P


$(OBJ_DIR)/stdafx.h.P: stdafx.h
	$(GEN_DEP_PCH_FILE)

-include $(OBJ_DIR)/stdafx.h.P

$(OBJ_DIR)/stdafx.h.gch : stdafx.h
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/stdafx.o : stdafx.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vrad_launcher.P: vrad_launcher.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vrad_launcher.P


$(OBJ_DIR)/vrad_launcher.o : vrad_launcher.cpp $(OBJ_DIR)/stdafx.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=debug)



#
#
# CFG=release
#
#

ifeq "$(CFG)" "release"

GCC_ExtraCompilerFlags=
GCC_ExtraLinkerFlags=
SymbolVisibility=hidden
OptimizerLevel=-gdwarf-2 -g2 $(OptimizerLevel_CompilerSpecific)
SystemLibraries=
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vrad_launcher -D_DLL_EXT=_linux.so -DDEDICATED -D_LINUX -DLINUX -DPOSIX -D_POSIX -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../../common ../../public ../../public/tier0 ../../public/tier1 
CONFTYPE=exe
OUTPUTFILE=../../../game/bin/vrad_linux



CPPFILES= \
    stdafx.cpp \
    vrad_launcher.cpp \


LIBFILES = \
    ../../lib/public/linux64/interfaces_linux.a \
    -L../../lib/public/linux64 -ltier0_linux \
    -L../../lib/public/linux64 -lvstdlib_linux \
    ../../lib/public/linux64/tier1_linux.a \


LIBFILENAMES = \
    ../../lib/public/linux64/interfaces_linux.a \
    ../../lib/public/linux64/libtier0_linux.so \
    ../../lib/public/linux64/libvstdlib_linux.so \
    ../../lib/public/linux64/tier1_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/stdafx.P: stdafx.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/stdafx.P


$(OBJ_DIR)/stdafx.h.P: stdafx.h
	$(GEN_DEP_PCH_FILE)

-include $(OBJ_DIR)/stdafx.h.P

$(OBJ_DIR)/stdafx.h.gch : stdafx.h
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/stdafx.o : stdafx.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vrad_launcher.P: vrad_launcher.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vrad_launcher.P


$(OBJ_DIR)/vrad_launcher.o : vrad_launcher.cpp $(OBJ_DIR)/stdafx.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



