NAME=vvis_dll
SRCROOT=../..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\..\game\bin;%path% if exist ..\..\devtools\bin\vpc.exe ..\..\devtools\bin\vpc.exe -crcstring __ -crc vvis_dll.vpc 96f987ca -crc ../../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/source_video_base.vpc 03ef5f3e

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
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vvis_dll -D_DLL_EXT=_linux.so -DDEDICATED -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DPROTECTED_THINGS_DISABLE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../../common ../../public ../../public/tier0 ../../public/tier1 ../common ../vmpi ../vmpi/mysql/include 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../../game/bin/vvis_dll_linux.so
OUTPUTFILE=$(OBJ_DIR)/vvis_dll_linux.so



CPPFILES= \
    ../../filesystem/linux_support.cpp \
    ../../public/collisionutils.cpp \
    ../../public/filesystem_helpers.cpp \
    ../../public/filesystem_init.cpp \
    ../../public/loadcmdline.cpp \
    ../../public/lumpfiles.cpp \
    ../../public/zip_utils.cpp \
    ../common/bsplib.cpp \
    ../common/cmdlib.cpp \
    ../common/filesystem_tools.cpp \
    ../common/pacifier.cpp \
    ../common/scriplib.cpp \
    ../common/threads_posix.cpp \
    flow.cpp \
    vvis.cpp \
    waterdist.cpp \


LIBFILES = \
    ../../lib/public/linux64/interfaces_linux.a \
    -L../../lib/public/linux64 -ltier0_linux \
    -L../../lib/public/linux64 -lvstdlib_linux \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/tier2_linux.a \


LIBFILENAMES = \
    ../../lib/public/linux64/interfaces_linux.a \
    ../../lib/public/linux64/libtier0_linux.so \
    ../../lib/public/linux64/libvstdlib_linux.so \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/tier2_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/linux_support.P: ../../filesystem/linux_support.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/linux_support.P


$(OBJ_DIR)/linux_support.o : ../../filesystem/linux_support.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/collisionutils.P: ../../public/collisionutils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/collisionutils.P


$(OBJ_DIR)/collisionutils.o : ../../public/collisionutils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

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

$(OBJ_DIR)/loadcmdline.P: ../../public/loadcmdline.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/loadcmdline.P


$(OBJ_DIR)/loadcmdline.o : ../../public/loadcmdline.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lumpfiles.P: ../../public/lumpfiles.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lumpfiles.P


$(OBJ_DIR)/lumpfiles.o : ../../public/lumpfiles.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/zip_utils.P: ../../public/zip_utils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/zip_utils.P


$(OBJ_DIR)/zip_utils.o : ../../public/zip_utils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bsplib.P: ../common/bsplib.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bsplib.P


$(OBJ_DIR)/bsplib.o : ../common/bsplib.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmdlib.P: ../common/cmdlib.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmdlib.P


$(OBJ_DIR)/cmdlib.o : ../common/cmdlib.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filesystem_tools.P: ../common/filesystem_tools.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_tools.P


$(OBJ_DIR)/filesystem_tools.o : ../common/filesystem_tools.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/pacifier.P: ../common/pacifier.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/pacifier.P


$(OBJ_DIR)/pacifier.o : ../common/pacifier.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/scriplib.P: ../common/scriplib.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/scriplib.P


$(OBJ_DIR)/scriplib.o : ../common/scriplib.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/threads_posix.P: ../common/threads_posix.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/threads_posix.P


$(OBJ_DIR)/threads_posix.o : ../common/threads_posix.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/flow.P: flow.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/flow.P


$(OBJ_DIR)/flow.o : flow.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vvis.P: vvis.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vvis.P


$(OBJ_DIR)/vvis.o : vvis.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/waterdist.P: waterdist.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/waterdist.P


$(OBJ_DIR)/waterdist.o : waterdist.cpp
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
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vvis_dll -D_DLL_EXT=_linux.so -DDEDICATED -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DPROTECTED_THINGS_DISABLE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../../common ../../public ../../public/tier0 ../../public/tier1 ../common ../vmpi ../vmpi/mysql/include 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../../game/bin/vvis_dll_linux.so
OUTPUTFILE=$(OBJ_DIR)/vvis_dll_linux.so



CPPFILES= \
    ../../filesystem/linux_support.cpp \
    ../../public/collisionutils.cpp \
    ../../public/filesystem_helpers.cpp \
    ../../public/filesystem_init.cpp \
    ../../public/loadcmdline.cpp \
    ../../public/lumpfiles.cpp \
    ../../public/zip_utils.cpp \
    ../common/bsplib.cpp \
    ../common/cmdlib.cpp \
    ../common/filesystem_tools.cpp \
    ../common/pacifier.cpp \
    ../common/scriplib.cpp \
    ../common/threads_posix.cpp \
    flow.cpp \
    vvis.cpp \
    waterdist.cpp \


LIBFILES = \
    ../../lib/public/linux64/interfaces_linux.a \
    -L../../lib/public/linux64 -ltier0_linux \
    -L../../lib/public/linux64 -lvstdlib_linux \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/tier2_linux.a \


LIBFILENAMES = \
    ../../lib/public/linux64/interfaces_linux.a \
    ../../lib/public/linux64/libtier0_linux.so \
    ../../lib/public/linux64/libvstdlib_linux.so \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/tier2_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/linux_support.P: ../../filesystem/linux_support.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/linux_support.P


$(OBJ_DIR)/linux_support.o : ../../filesystem/linux_support.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/collisionutils.P: ../../public/collisionutils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/collisionutils.P


$(OBJ_DIR)/collisionutils.o : ../../public/collisionutils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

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

$(OBJ_DIR)/loadcmdline.P: ../../public/loadcmdline.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/loadcmdline.P


$(OBJ_DIR)/loadcmdline.o : ../../public/loadcmdline.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lumpfiles.P: ../../public/lumpfiles.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lumpfiles.P


$(OBJ_DIR)/lumpfiles.o : ../../public/lumpfiles.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/zip_utils.P: ../../public/zip_utils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/zip_utils.P


$(OBJ_DIR)/zip_utils.o : ../../public/zip_utils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bsplib.P: ../common/bsplib.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bsplib.P


$(OBJ_DIR)/bsplib.o : ../common/bsplib.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmdlib.P: ../common/cmdlib.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmdlib.P


$(OBJ_DIR)/cmdlib.o : ../common/cmdlib.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filesystem_tools.P: ../common/filesystem_tools.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_tools.P


$(OBJ_DIR)/filesystem_tools.o : ../common/filesystem_tools.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/pacifier.P: ../common/pacifier.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/pacifier.P


$(OBJ_DIR)/pacifier.o : ../common/pacifier.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/scriplib.P: ../common/scriplib.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/scriplib.P


$(OBJ_DIR)/scriplib.o : ../common/scriplib.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/threads_posix.P: ../common/threads_posix.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/threads_posix.P


$(OBJ_DIR)/threads_posix.o : ../common/threads_posix.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/flow.P: flow.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/flow.P


$(OBJ_DIR)/flow.o : flow.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vvis.P: vvis.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vvis.P


$(OBJ_DIR)/vvis.o : vvis.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/waterdist.P: waterdist.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/waterdist.P


$(OBJ_DIR)/waterdist.o : waterdist.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



