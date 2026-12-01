NAME=launcher
SRCROOT=..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\game\bin;%path% if exist ..\devtools\bin\vpc.exe ..\devtools\bin\vpc.exe -crcstring __ -crc launcher.vpc 501ff6ac -crc ../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_video_base.vpc 03ef5f3e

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
GCC_ExtraLinkerFlags=-Wl,--enable-new-dtags -Wl,-z,origin -Wl,-rpath,'$$ORIGIN' -L/usr/lib32 -L/usr/lib -L/usr/lib/i386-linux-gnu -L../thirdparty/sdl/build/.libs
SymbolVisibility=hidden
OptimizerLevel=-gdwarf-2 -g2 $(OptimizerLevel_CompilerSpecific)
SystemLibraries=-L../lib/public/linux32 -lSDL2
DEFINES= -DUSE_SDL -DGL -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=launcher -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DLAUNCHERONLY -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1  ../thirdparty/SDL2 /usr/include/SDL2 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/launcher_linux.so
OUTPUTFILE=$(OBJ_DIR)/launcher_linux.so



CPPFILES= \
    ../public/filesystem_init.cpp \
    ../public/tier0/memoverride.cpp \
    launcher.cpp \
    reslistgenerator.cpp \


LIBFILES = \
    ../lib/public/appframework_linux.a \
    -L../lib/public -lsteam_api_linux \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \
    -L../lib/public/linux64 -ltogl_linux \


LIBFILENAMES = \
    ../lib/public/appframework_linux.a \
    ../lib/public/libsteam_api_linux.so \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \
    ../lib/public/linux64/libtogl_linux.so \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/filesystem_init.P: ../public/filesystem_init.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_init.P


$(OBJ_DIR)/filesystem_init.o : ../public/filesystem_init.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/launcher.P: launcher.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/launcher.P


$(OBJ_DIR)/launcher.o : launcher.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/reslistgenerator.P: reslistgenerator.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/reslistgenerator.P


$(OBJ_DIR)/reslistgenerator.o : reslistgenerator.cpp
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
GCC_ExtraLinkerFlags=-Wl,--enable-new-dtags -Wl,-z,origin -Wl,-rpath,'$$ORIGIN' -L/usr/lib32 -L/usr/lib -L/usr/lib/i386-linux-gnu -L../thirdparty/sdl/build/.libs
SymbolVisibility=hidden
OptimizerLevel=-gdwarf-2 -g2 $(OptimizerLevel_CompilerSpecific)
SystemLibraries=-L../lib/public/linux32 -lSDL2
DEFINES= -DUSE_SDL -DGL -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=launcher -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DLAUNCHERONLY -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1  ../thirdparty/SDL2 /usr/include/SDL2 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/launcher_linux.so
OUTPUTFILE=$(OBJ_DIR)/launcher_linux.so



CPPFILES= \
    ../public/filesystem_init.cpp \
    ../public/tier0/memoverride.cpp \
    launcher.cpp \
    reslistgenerator.cpp \


LIBFILES = \
    ../lib/public/appframework_linux.a \
    -L../lib/public -lsteam_api_linux \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \
    -L../lib/public/linux64 -ltogl_linux \


LIBFILENAMES = \
    ../lib/public/appframework_linux.a \
    ../lib/public/libsteam_api_linux.so \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \
    ../lib/public/linux64/libtogl_linux.so \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/filesystem_init.P: ../public/filesystem_init.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_init.P


$(OBJ_DIR)/filesystem_init.o : ../public/filesystem_init.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/launcher.P: launcher.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/launcher.P


$(OBJ_DIR)/launcher.o : launcher.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/reslistgenerator.P: reslistgenerator.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/reslistgenerator.P


$(OBJ_DIR)/reslistgenerator.o : reslistgenerator.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



