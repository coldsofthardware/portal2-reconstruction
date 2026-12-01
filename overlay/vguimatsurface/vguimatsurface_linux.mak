NAME=vguimatsurface
SRCROOT=..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\game\bin;%path% if exist ..\devtools\bin\vpc.exe ..\devtools\bin\vpc.exe -crcstring __ -crc vguimatsurface.vpc 4d9fb4f6 -crc ../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_video_base.vpc 03ef5f3e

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
GCC_ExtraLinkerFlags=-L/usr/lib32 -L/usr/lib -L/usr/lib/i386-linux-gnu -L../thirdparty/sdl/build/.libs
SymbolVisibility=hidden
OptimizerLevel=-gdwarf-2 -g2 $(OptimizerLevel_CompilerSpecific)
SystemLibraries=-lfontconfig -lfreetype -L../lib/public/linux32 -lSDL2
DEFINES= -DUSE_SDL -DGL -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vguimatsurface -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -Dfopen=dont_use_fopen -DBENCHMARK -DVGUIMATSURFACE_DLL_EXPORT -DGAMEUI_EXPORTS -DDONT_PROTECT_FILEIO_FUNCTIONS -DPROTECTED_THINGS_ENABLE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= /usr/include/freetype2 ../thirdparty/SDL2 /usr/include/SDL2 ../common ../public ../public/tier0 ../public/tier1 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/vguimatsurface_linux.so
OUTPUTFILE=$(OBJ_DIR)/vguimatsurface_linux.so



CPPFILES= \
    ../public/filesystem_helpers.cpp \
    ../public/tier0/memoverride.cpp \
    ../public/vgui_controls/vgui_controls.cpp \
    ../vgui2/src/chromehtmlwindow.cpp \
    ../vgui2/src/vgui_key_translation.cpp \
    clip2d.cpp \
    cursor.cpp \
    input.cpp \
    matsystemsurface.cpp \


LIBFILES = \
    ../lib/public/bitmap_linux.a \
    ../lib/public/dmxloader_linux.a \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \
    ../lib/public/vgui_controls_linux.a \
    ../lib/public/vgui_surfacelib_linux.a \


LIBFILENAMES = \
    ../lib/public/bitmap_linux.a \
    ../lib/public/dmxloader_linux.a \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \
    ../lib/public/vgui_controls_linux.a \
    ../lib/public/vgui_surfacelib_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/filesystem_helpers.P: ../public/filesystem_helpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_helpers.P


$(OBJ_DIR)/filesystem_helpers.o : ../public/filesystem_helpers.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_controls.P: ../public/vgui_controls/vgui_controls.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_controls.P


$(OBJ_DIR)/vgui_controls.o : ../public/vgui_controls/vgui_controls.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/chromehtmlwindow.P: ../vgui2/src/chromehtmlwindow.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/chromehtmlwindow.P


$(OBJ_DIR)/chromehtmlwindow.o : ../vgui2/src/chromehtmlwindow.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_key_translation.P: ../vgui2/src/vgui_key_translation.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_key_translation.P


$(OBJ_DIR)/vgui_key_translation.o : ../vgui2/src/vgui_key_translation.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/clip2d.P: clip2d.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/clip2d.P


$(OBJ_DIR)/clip2d.o : clip2d.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cursor.P: cursor.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cursor.P


$(OBJ_DIR)/cursor.o : cursor.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/input.P: input.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/input.P


$(OBJ_DIR)/input.o : input.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/matsystemsurface.P: matsystemsurface.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/matsystemsurface.P


$(OBJ_DIR)/matsystemsurface.o : matsystemsurface.cpp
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
GCC_ExtraLinkerFlags=-L/usr/lib32 -L/usr/lib -L/usr/lib/i386-linux-gnu -L../thirdparty/sdl/build/.libs
SymbolVisibility=hidden
OptimizerLevel=-gdwarf-2 -g2 $(OptimizerLevel_CompilerSpecific)
SystemLibraries=-lfontconfig -lfreetype -L../lib/public/linux32 -lSDL2
DEFINES= -DUSE_SDL -DGL -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vguimatsurface -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -Dfopen=dont_use_fopen -DBENCHMARK -DVGUIMATSURFACE_DLL_EXPORT -DGAMEUI_EXPORTS -DDONT_PROTECT_FILEIO_FUNCTIONS -DPROTECTED_THINGS_ENABLE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= /usr/include/freetype2 ../thirdparty/SDL2 /usr/include/SDL2 ../common ../public ../public/tier0 ../public/tier1 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/vguimatsurface_linux.so
OUTPUTFILE=$(OBJ_DIR)/vguimatsurface_linux.so



CPPFILES= \
    ../public/filesystem_helpers.cpp \
    ../public/tier0/memoverride.cpp \
    ../public/vgui_controls/vgui_controls.cpp \
    ../vgui2/src/chromehtmlwindow.cpp \
    ../vgui2/src/vgui_key_translation.cpp \
    clip2d.cpp \
    cursor.cpp \
    input.cpp \
    matsystemsurface.cpp \


LIBFILES = \
    ../lib/public/bitmap_linux.a \
    ../lib/public/dmxloader_linux.a \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \
    ../lib/public/vgui_controls_linux.a \
    ../lib/public/vgui_surfacelib_linux.a \


LIBFILENAMES = \
    ../lib/public/bitmap_linux.a \
    ../lib/public/dmxloader_linux.a \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \
    ../lib/public/vgui_controls_linux.a \
    ../lib/public/vgui_surfacelib_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/filesystem_helpers.P: ../public/filesystem_helpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_helpers.P


$(OBJ_DIR)/filesystem_helpers.o : ../public/filesystem_helpers.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_controls.P: ../public/vgui_controls/vgui_controls.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_controls.P


$(OBJ_DIR)/vgui_controls.o : ../public/vgui_controls/vgui_controls.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/chromehtmlwindow.P: ../vgui2/src/chromehtmlwindow.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/chromehtmlwindow.P


$(OBJ_DIR)/chromehtmlwindow.o : ../vgui2/src/chromehtmlwindow.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_key_translation.P: ../vgui2/src/vgui_key_translation.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_key_translation.P


$(OBJ_DIR)/vgui_key_translation.o : ../vgui2/src/vgui_key_translation.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/clip2d.P: clip2d.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/clip2d.P


$(OBJ_DIR)/clip2d.o : clip2d.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cursor.P: cursor.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cursor.P


$(OBJ_DIR)/cursor.o : cursor.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/input.P: input.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/input.P


$(OBJ_DIR)/input.o : input.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/matsystemsurface.P: matsystemsurface.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/matsystemsurface.P


$(OBJ_DIR)/matsystemsurface.o : matsystemsurface.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



