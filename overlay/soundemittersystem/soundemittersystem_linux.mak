NAME=soundemittersystem
SRCROOT=..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\game\bin;%path% if exist ..\devtools\bin\vpc.exe ..\devtools\bin\vpc.exe -crcstring __ -crc soundemittersystem.vpc 947ffb34 -crc ../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_video_base.vpc 03ef5f3e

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
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=soundemittersystem -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DSOUNDEMITTERSYSTEM_EXPORTS -D_WINDOWS -DPROTECTED_THINGS_ENABLE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ./ ../common ../public ../public/tier0 ../public/tier1 ../game/shared 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/soundemittersystem_linux.so
OUTPUTFILE=$(OBJ_DIR)/soundemittersystem_linux.so



CPPFILES= \
    ../public/soundparametersinternal.cpp \
    ../public/tier0/memoverride.cpp \
    soundemittersystembase.cpp \


LIBFILES = \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \


LIBFILENAMES = \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/soundparametersinternal.P: ../public/soundparametersinternal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/soundparametersinternal.P


$(OBJ_DIR)/soundparametersinternal.o : ../public/soundparametersinternal.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/soundemittersystembase.P: soundemittersystembase.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/soundemittersystembase.P


$(OBJ_DIR)/soundemittersystembase.o : soundemittersystembase.cpp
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
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=soundemittersystem -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DSOUNDEMITTERSYSTEM_EXPORTS -D_WINDOWS -DPROTECTED_THINGS_ENABLE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ./ ../common ../public ../public/tier0 ../public/tier1 ../game/shared 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/soundemittersystem_linux.so
OUTPUTFILE=$(OBJ_DIR)/soundemittersystem_linux.so



CPPFILES= \
    ../public/soundparametersinternal.cpp \
    ../public/tier0/memoverride.cpp \
    soundemittersystembase.cpp \


LIBFILES = \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \


LIBFILENAMES = \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/soundparametersinternal.P: ../public/soundparametersinternal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/soundparametersinternal.P


$(OBJ_DIR)/soundparametersinternal.o : ../public/soundparametersinternal.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/soundemittersystembase.P: soundemittersystembase.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/soundemittersystembase.P


$(OBJ_DIR)/soundemittersystembase.o : soundemittersystembase.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



