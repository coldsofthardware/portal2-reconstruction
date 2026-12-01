NAME=datacache
SRCROOT=..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\game\bin;%path% if exist ..\devtools\bin\vpc.exe ..\devtools\bin\vpc.exe -crcstring __ -crc datacache.vpc 72057ee7 -crc ../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_video_base.vpc 03ef5f3e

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
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=datacache -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DMDLCACHE_DLL_EXPORT -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/datacache_linux.so
OUTPUTFILE=$(OBJ_DIR)/datacache_linux.so



CPPFILES= \
    ../common/studiobyteswap.cpp \
    ../public/studio.cpp \
    ../public/studio_virtualmodel.cpp \
    ../public/tier0/memoverride.cpp \
    ../utils/common/datalinker.cpp \
    datacache.cpp \
    mdlcache.cpp \
    precachesystem.cpp \
    resourceaccesscontrol.cpp \


LIBFILES = \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \


LIBFILENAMES = \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/studiobyteswap.P: ../common/studiobyteswap.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/studiobyteswap.P


$(OBJ_DIR)/studiobyteswap.o : ../common/studiobyteswap.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/studio.P: ../public/studio.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/studio.P


$(OBJ_DIR)/studio.o : ../public/studio.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/studio_virtualmodel.P: ../public/studio_virtualmodel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/studio_virtualmodel.P


$(OBJ_DIR)/studio_virtualmodel.o : ../public/studio_virtualmodel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/datalinker.P: ../utils/common/datalinker.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/datalinker.P


$(OBJ_DIR)/datalinker.o : ../utils/common/datalinker.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/datacache.P: datacache.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/datacache.P


$(OBJ_DIR)/datacache.o : datacache.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mdlcache.P: mdlcache.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mdlcache.P


$(OBJ_DIR)/mdlcache.o : mdlcache.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/precachesystem.P: precachesystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/precachesystem.P


$(OBJ_DIR)/precachesystem.o : precachesystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/resourceaccesscontrol.P: resourceaccesscontrol.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/resourceaccesscontrol.P


$(OBJ_DIR)/resourceaccesscontrol.o : resourceaccesscontrol.cpp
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
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=datacache -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DMDLCACHE_DLL_EXPORT -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/datacache_linux.so
OUTPUTFILE=$(OBJ_DIR)/datacache_linux.so



CPPFILES= \
    ../common/studiobyteswap.cpp \
    ../public/studio.cpp \
    ../public/studio_virtualmodel.cpp \
    ../public/tier0/memoverride.cpp \
    ../utils/common/datalinker.cpp \
    datacache.cpp \
    mdlcache.cpp \
    precachesystem.cpp \
    resourceaccesscontrol.cpp \


LIBFILES = \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \


LIBFILENAMES = \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/studiobyteswap.P: ../common/studiobyteswap.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/studiobyteswap.P


$(OBJ_DIR)/studiobyteswap.o : ../common/studiobyteswap.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/studio.P: ../public/studio.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/studio.P


$(OBJ_DIR)/studio.o : ../public/studio.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/studio_virtualmodel.P: ../public/studio_virtualmodel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/studio_virtualmodel.P


$(OBJ_DIR)/studio_virtualmodel.o : ../public/studio_virtualmodel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/datalinker.P: ../utils/common/datalinker.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/datalinker.P


$(OBJ_DIR)/datalinker.o : ../utils/common/datalinker.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/datacache.P: datacache.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/datacache.P


$(OBJ_DIR)/datacache.o : datacache.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mdlcache.P: mdlcache.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mdlcache.P


$(OBJ_DIR)/mdlcache.o : mdlcache.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/precachesystem.P: precachesystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/precachesystem.P


$(OBJ_DIR)/precachesystem.o : precachesystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/resourceaccesscontrol.P: resourceaccesscontrol.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/resourceaccesscontrol.P


$(OBJ_DIR)/resourceaccesscontrol.o : resourceaccesscontrol.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



