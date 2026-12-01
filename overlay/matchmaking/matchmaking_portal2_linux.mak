NAME=matchmaking
SRCROOT=..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\game\bin;%path% if exist ..\devtools\bin\vpc.exe ..\devtools\bin\vpc.exe -crcstring __ -crc matchmaking_portal2.vpc 17f1ecc9 -crc matchmaking_portal2_inc.vpc 628aa8df -crc ../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_video_base.vpc 03ef5f3e -crc matchmaking_inc.vpc 07638599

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
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=matchmaking -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DNO_STRING_T -DVECTOR -DVERSION_SAFE_STEAM_API_INTERFACES -DPROTECTED_THINGS_ENABLE -DNO_STEAM_GAMECOORDINATOR -Dstrncpy=use_Q_strncpy_instead -D_snprintf=use_Q_snprintf_instead -DMATCHMAKING_DLL -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 ../gcsdk/steamextra ../common ../common/xlast_portal2 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/portal2/bin/matchmaking_linux.so
OUTPUTFILE=$(OBJ_DIR)/matchmaking_linux.so



CPPFILES= \
    ../public/tier0/memoverride.cpp \
    portal2/mm_title.cpp \
    portal2/mm_title_gamesettingsmgr.cpp \
    portal2/mm_title_main.cpp \
    portal2/mm_title_richpresence.cpp \
    portal2/mm_title_titledata.cpp \


LIBFILES = \
    ../lib/public/gcsdk_linux.a \
    -L../lib/public -lsteam_api_linux \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/matchmakingbase_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \


LIBFILENAMES = \
    ../lib/public/gcsdk_linux.a \
    ../lib/public/libsteam_api_linux.so \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/matchmakingbase_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mm_title.P: portal2/mm_title.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mm_title.P


$(OBJ_DIR)/mm_title.o : portal2/mm_title.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mm_title_gamesettingsmgr.P: portal2/mm_title_gamesettingsmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mm_title_gamesettingsmgr.P


$(OBJ_DIR)/mm_title_gamesettingsmgr.o : portal2/mm_title_gamesettingsmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mm_title_main.P: portal2/mm_title_main.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mm_title_main.P


$(OBJ_DIR)/mm_title_main.o : portal2/mm_title_main.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mm_title_richpresence.P: portal2/mm_title_richpresence.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mm_title_richpresence.P


$(OBJ_DIR)/mm_title_richpresence.o : portal2/mm_title_richpresence.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mm_title_titledata.P: portal2/mm_title_titledata.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mm_title_titledata.P


$(OBJ_DIR)/mm_title_titledata.o : portal2/mm_title_titledata.cpp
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
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=matchmaking -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DNO_STRING_T -DVECTOR -DVERSION_SAFE_STEAM_API_INTERFACES -DPROTECTED_THINGS_ENABLE -DNO_STEAM_GAMECOORDINATOR -Dstrncpy=use_Q_strncpy_instead -D_snprintf=use_Q_snprintf_instead -DMATCHMAKING_DLL -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 ../gcsdk/steamextra ../common ../common/xlast_portal2 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/portal2/bin/matchmaking_linux.so
OUTPUTFILE=$(OBJ_DIR)/matchmaking_linux.so



CPPFILES= \
    ../public/tier0/memoverride.cpp \
    portal2/mm_title.cpp \
    portal2/mm_title_gamesettingsmgr.cpp \
    portal2/mm_title_main.cpp \
    portal2/mm_title_richpresence.cpp \
    portal2/mm_title_titledata.cpp \


LIBFILES = \
    ../lib/public/gcsdk_linux.a \
    -L../lib/public -lsteam_api_linux \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/matchmakingbase_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \


LIBFILENAMES = \
    ../lib/public/gcsdk_linux.a \
    ../lib/public/libsteam_api_linux.so \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/matchmakingbase_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mm_title.P: portal2/mm_title.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mm_title.P


$(OBJ_DIR)/mm_title.o : portal2/mm_title.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mm_title_gamesettingsmgr.P: portal2/mm_title_gamesettingsmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mm_title_gamesettingsmgr.P


$(OBJ_DIR)/mm_title_gamesettingsmgr.o : portal2/mm_title_gamesettingsmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mm_title_main.P: portal2/mm_title_main.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mm_title_main.P


$(OBJ_DIR)/mm_title_main.o : portal2/mm_title_main.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mm_title_richpresence.P: portal2/mm_title_richpresence.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mm_title_richpresence.P


$(OBJ_DIR)/mm_title_richpresence.o : portal2/mm_title_richpresence.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mm_title_titledata.P: portal2/mm_title_titledata.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mm_title_titledata.P


$(OBJ_DIR)/mm_title_titledata.o : portal2/mm_title_titledata.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



