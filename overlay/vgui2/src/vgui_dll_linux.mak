NAME=vgui2
SRCROOT=../..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\..\game\bin;%path% if exist ..\..\devtools\bin\vpc.exe ..\..\devtools\bin\vpc.exe -crcstring __ -crc vgui_dll.vpc 8908af06 -crc ../../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/source_video_base.vpc 03ef5f3e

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
GCC_ExtraLinkerFlags=-L../../thirdparty/sdl/build/.libs
SymbolVisibility=hidden
OptimizerLevel=-gdwarf-2 -g2 $(OptimizerLevel_CompilerSpecific)
SystemLibraries=
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vgui_dll -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DDONT_PROTECT_FILEIO_FUNCTIONS -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= /usr/include/freetype2 ../../common ../../public ../../public/tier0 ../../public/tier1 ../include 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../../game/bin/vgui2_linux.so
OUTPUTFILE=$(OBJ_DIR)/vgui2_linux.so



CPPFILES= \
    ../../public/filesystem_helpers.cpp \
    ../../public/filesystem_init.cpp \
    ../../public/tier0/memoverride.cpp \
    ../../public/unicodefilehelpers.cpp \
    bitmap.cpp \
    border.cpp \
    fileimage.cpp \
    imageborder.cpp \
    inputwin32.cpp \
    keyrepeat.cpp \
    memorybitmap.cpp \
    messagelistener.cpp \
    scalableimageborder.cpp \
    scheme.cpp \
    system_posix.cpp \
    vgui.cpp \
    vgui_internal.cpp \
    vgui_key_translation.cpp \
    vpanel.cpp \
    vpanelwrapper.cpp \


LIBFILES = \
    ../../lib/public/linux64/interfaces_linux.a \
    -L../../lib/public/linux64 -ltier0_linux \
    -L../../lib/public/linux64 -lvstdlib_linux \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/tier3_linux.a \
    ../../lib/public/vgui_surfacelib_linux.a \


LIBFILENAMES = \
    ../../lib/public/linux64/interfaces_linux.a \
    ../../lib/public/linux64/libtier0_linux.so \
    ../../lib/public/linux64/libvstdlib_linux.so \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/tier3_linux.a \
    ../../lib/public/vgui_surfacelib_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/filesystem_helpers.P: ../../public/filesystem_helpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_helpers.P


$(OBJ_DIR)/filesystem_helpers.o : ../../public/filesystem_helpers.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filesystem_init.P: ../../public/filesystem_init.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_init.P


$(OBJ_DIR)/filesystem_init.o : ../../public/filesystem_init.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/unicodefilehelpers.P: ../../public/unicodefilehelpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/unicodefilehelpers.P


$(OBJ_DIR)/unicodefilehelpers.o : ../../public/unicodefilehelpers.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bitmap.P: bitmap.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bitmap.P


$(OBJ_DIR)/bitmap.o : bitmap.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/border.P: border.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/border.P


$(OBJ_DIR)/border.o : border.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/fileimage.P: fileimage.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/fileimage.P


$(OBJ_DIR)/fileimage.o : fileimage.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/imageborder.P: imageborder.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/imageborder.P


$(OBJ_DIR)/imageborder.o : imageborder.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/inputwin32.P: inputwin32.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/inputwin32.P


$(OBJ_DIR)/inputwin32.o : inputwin32.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/keyrepeat.P: keyrepeat.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/keyrepeat.P


$(OBJ_DIR)/keyrepeat.o : keyrepeat.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memorybitmap.P: memorybitmap.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memorybitmap.P


$(OBJ_DIR)/memorybitmap.o : memorybitmap.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/messagelistener.P: messagelistener.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/messagelistener.P


$(OBJ_DIR)/messagelistener.o : messagelistener.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/scalableimageborder.P: scalableimageborder.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/scalableimageborder.P


$(OBJ_DIR)/scalableimageborder.o : scalableimageborder.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/scheme.P: scheme.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/scheme.P


$(OBJ_DIR)/scheme.o : scheme.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/system_posix.P: system_posix.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/system_posix.P


$(OBJ_DIR)/system_posix.o : system_posix.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui.P: vgui.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui.P


$(OBJ_DIR)/vgui.o : vgui.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_internal.P: vgui_internal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_internal.P


$(OBJ_DIR)/vgui_internal.o : vgui_internal.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_key_translation.P: vgui_key_translation.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_key_translation.P


$(OBJ_DIR)/vgui_key_translation.o : vgui_key_translation.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vpanel.P: vpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vpanel.P


$(OBJ_DIR)/vpanel.o : vpanel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vpanelwrapper.P: vpanelwrapper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vpanelwrapper.P


$(OBJ_DIR)/vpanelwrapper.o : vpanelwrapper.cpp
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
GCC_ExtraLinkerFlags=-L../../thirdparty/sdl/build/.libs
SymbolVisibility=hidden
OptimizerLevel=-gdwarf-2 -g2 $(OptimizerLevel_CompilerSpecific)
SystemLibraries=
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vgui_dll -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DDONT_PROTECT_FILEIO_FUNCTIONS -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= /usr/include/freetype2 ../../common ../../public ../../public/tier0 ../../public/tier1 ../include 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../../game/bin/vgui2_linux.so
OUTPUTFILE=$(OBJ_DIR)/vgui2_linux.so



CPPFILES= \
    ../../public/filesystem_helpers.cpp \
    ../../public/filesystem_init.cpp \
    ../../public/tier0/memoverride.cpp \
    ../../public/unicodefilehelpers.cpp \
    bitmap.cpp \
    border.cpp \
    fileimage.cpp \
    imageborder.cpp \
    inputwin32.cpp \
    keyrepeat.cpp \
    memorybitmap.cpp \
    messagelistener.cpp \
    scalableimageborder.cpp \
    scheme.cpp \
    system_posix.cpp \
    vgui.cpp \
    vgui_internal.cpp \
    vgui_key_translation.cpp \
    vpanel.cpp \
    vpanelwrapper.cpp \


LIBFILES = \
    ../../lib/public/linux64/interfaces_linux.a \
    -L../../lib/public/linux64 -ltier0_linux \
    -L../../lib/public/linux64 -lvstdlib_linux \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/tier3_linux.a \
    ../../lib/public/vgui_surfacelib_linux.a \


LIBFILENAMES = \
    ../../lib/public/linux64/interfaces_linux.a \
    ../../lib/public/linux64/libtier0_linux.so \
    ../../lib/public/linux64/libvstdlib_linux.so \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/tier3_linux.a \
    ../../lib/public/vgui_surfacelib_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/filesystem_helpers.P: ../../public/filesystem_helpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_helpers.P


$(OBJ_DIR)/filesystem_helpers.o : ../../public/filesystem_helpers.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filesystem_init.P: ../../public/filesystem_init.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_init.P


$(OBJ_DIR)/filesystem_init.o : ../../public/filesystem_init.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/unicodefilehelpers.P: ../../public/unicodefilehelpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/unicodefilehelpers.P


$(OBJ_DIR)/unicodefilehelpers.o : ../../public/unicodefilehelpers.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bitmap.P: bitmap.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bitmap.P


$(OBJ_DIR)/bitmap.o : bitmap.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/border.P: border.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/border.P


$(OBJ_DIR)/border.o : border.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/fileimage.P: fileimage.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/fileimage.P


$(OBJ_DIR)/fileimage.o : fileimage.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/imageborder.P: imageborder.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/imageborder.P


$(OBJ_DIR)/imageborder.o : imageborder.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/inputwin32.P: inputwin32.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/inputwin32.P


$(OBJ_DIR)/inputwin32.o : inputwin32.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/keyrepeat.P: keyrepeat.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/keyrepeat.P


$(OBJ_DIR)/keyrepeat.o : keyrepeat.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memorybitmap.P: memorybitmap.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memorybitmap.P


$(OBJ_DIR)/memorybitmap.o : memorybitmap.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/messagelistener.P: messagelistener.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/messagelistener.P


$(OBJ_DIR)/messagelistener.o : messagelistener.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/scalableimageborder.P: scalableimageborder.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/scalableimageborder.P


$(OBJ_DIR)/scalableimageborder.o : scalableimageborder.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/scheme.P: scheme.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/scheme.P


$(OBJ_DIR)/scheme.o : scheme.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/system_posix.P: system_posix.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/system_posix.P


$(OBJ_DIR)/system_posix.o : system_posix.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui.P: vgui.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui.P


$(OBJ_DIR)/vgui.o : vgui.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_internal.P: vgui_internal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_internal.P


$(OBJ_DIR)/vgui_internal.o : vgui_internal.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_key_translation.P: vgui_key_translation.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_key_translation.P


$(OBJ_DIR)/vgui_key_translation.o : vgui_key_translation.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vpanel.P: vpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vpanel.P


$(OBJ_DIR)/vpanel.o : vpanel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vpanelwrapper.P: vpanelwrapper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vpanelwrapper.P


$(OBJ_DIR)/vpanelwrapper.o : vpanelwrapper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



