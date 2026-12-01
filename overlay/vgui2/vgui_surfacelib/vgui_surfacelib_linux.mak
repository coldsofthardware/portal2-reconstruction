NAME=vgui_surfacelib
SRCROOT=../..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\..\game\bin;%path% if exist ..\..\devtools\bin\vpc.exe ..\..\devtools\bin\vpc.exe -crcstring __ -crc vgui_surfacelib.vpc 8aa727ab -crc ../../vpc_scripts/source_lib_base.vpc 6d0d03ce -crc ../../vpc_scripts/source_lib_posix_base.vpc e7def75d -crc ../../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/source_video_base.vpc 03ef5f3e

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
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vgui_surfacelib -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= /usr/include/freetype2 ../../common ../../public ../../public/tier0 ../../public/tier1 
CONFTYPE=lib
OUTPUTFILE=../../lib/public/vgui_surfacelib_linux.a



CPPFILES= \
    bitmapfont.cpp \
    fontamalgam.cpp \
    fonteffects.cpp \
    fontmanager.cpp \
    fonttexturecache.cpp \
    linuxfont.cpp \
    texturedictionary.cpp \


LIBFILES = \


LIBFILENAMES = \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/bitmapfont.P: bitmapfont.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bitmapfont.P


$(OBJ_DIR)/bitmapfont.o : bitmapfont.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/fontamalgam.P: fontamalgam.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/fontamalgam.P


$(OBJ_DIR)/fontamalgam.o : fontamalgam.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/fonteffects.P: fonteffects.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/fonteffects.P


$(OBJ_DIR)/fonteffects.o : fonteffects.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/fontmanager.P: fontmanager.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/fontmanager.P


$(OBJ_DIR)/fontmanager.o : fontmanager.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/fonttexturecache.P: fonttexturecache.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/fonttexturecache.P


$(OBJ_DIR)/fonttexturecache.o : fonttexturecache.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/linuxfont.P: linuxfont.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/linuxfont.P


$(OBJ_DIR)/linuxfont.o : linuxfont.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/texturedictionary.P: texturedictionary.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/texturedictionary.P


$(OBJ_DIR)/texturedictionary.o : texturedictionary.cpp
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
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vgui_surfacelib -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= /usr/include/freetype2 ../../common ../../public ../../public/tier0 ../../public/tier1 
CONFTYPE=lib
OUTPUTFILE=../../lib/public/vgui_surfacelib_linux.a



CPPFILES= \
    bitmapfont.cpp \
    fontamalgam.cpp \
    fonteffects.cpp \
    fontmanager.cpp \
    fonttexturecache.cpp \
    linuxfont.cpp \
    texturedictionary.cpp \


LIBFILES = \


LIBFILENAMES = \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/bitmapfont.P: bitmapfont.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bitmapfont.P


$(OBJ_DIR)/bitmapfont.o : bitmapfont.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/fontamalgam.P: fontamalgam.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/fontamalgam.P


$(OBJ_DIR)/fontamalgam.o : fontamalgam.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/fonteffects.P: fonteffects.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/fonteffects.P


$(OBJ_DIR)/fonteffects.o : fonteffects.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/fontmanager.P: fontmanager.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/fontmanager.P


$(OBJ_DIR)/fontmanager.o : fontmanager.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/fonttexturecache.P: fonttexturecache.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/fonttexturecache.P


$(OBJ_DIR)/fonttexturecache.o : fonttexturecache.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/linuxfont.P: linuxfont.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/linuxfont.P


$(OBJ_DIR)/linuxfont.o : linuxfont.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/texturedictionary.P: texturedictionary.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/texturedictionary.P


$(OBJ_DIR)/texturedictionary.o : texturedictionary.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



