NAME=filesystem_stdio
SRCROOT=..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\game\bin;%path% if exist ..\devtools\bin\vpc.exe ..\devtools\bin\vpc.exe -crcstring __ -crc filesystem_stdio.vpc 6a37792f -crc ../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_video_base.vpc 03ef5f3e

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
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=filesystem_stdio -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DFILESYSTEM_STDIO_EXPORTS -DDONT_PROTECT_FILEIO_FUNCTIONS -DPROTECTED_THINGS_ENABLE -D_USE_32BIT_TIME_T -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/filesystem_stdio_linux.so
OUTPUTFILE=$(OBJ_DIR)/filesystem_stdio_linux.so



CPPFILES= \
    ../public/kevvaluescompiler.cpp \
    ../public/tier0/memoverride.cpp \
    ../public/zip_utils.cpp \
    basefilesystem.cpp \
    basefilesystemasync.cpp \
    filesystemasync.cpp \
    filesystem_stdio.cpp \
    filetracker.cpp \
    linux_support.cpp \
    queuedloader.cpp \


LIBFILES = \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/vpklib_linux.a \


LIBFILENAMES = \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/vpklib_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/kevvaluescompiler.P: ../public/kevvaluescompiler.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/kevvaluescompiler.P


$(OBJ_DIR)/kevvaluescompiler.o : ../public/kevvaluescompiler.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/zip_utils.P: ../public/zip_utils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/zip_utils.P


$(OBJ_DIR)/zip_utils.o : ../public/zip_utils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/basefilesystem.P: basefilesystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/basefilesystem.P


$(OBJ_DIR)/basefilesystem.o : basefilesystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/basefilesystemasync.P: basefilesystemasync.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/basefilesystemasync.P


$(OBJ_DIR)/basefilesystemasync.o : basefilesystemasync.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filesystemasync.P: filesystemasync.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystemasync.P


$(OBJ_DIR)/filesystemasync.o : filesystemasync.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filesystem_stdio.P: filesystem_stdio.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_stdio.P


$(OBJ_DIR)/filesystem_stdio.o : filesystem_stdio.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filetracker.P: filetracker.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filetracker.P


$(OBJ_DIR)/filetracker.o : filetracker.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/linux_support.P: linux_support.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/linux_support.P


$(OBJ_DIR)/linux_support.o : linux_support.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/queuedloader.P: queuedloader.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/queuedloader.P


$(OBJ_DIR)/queuedloader.o : queuedloader.cpp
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
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=filesystem_stdio -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DFILESYSTEM_STDIO_EXPORTS -DDONT_PROTECT_FILEIO_FUNCTIONS -DPROTECTED_THINGS_ENABLE -D_USE_32BIT_TIME_T -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/filesystem_stdio_linux.so
OUTPUTFILE=$(OBJ_DIR)/filesystem_stdio_linux.so



CPPFILES= \
    ../public/kevvaluescompiler.cpp \
    ../public/tier0/memoverride.cpp \
    ../public/zip_utils.cpp \
    basefilesystem.cpp \
    basefilesystemasync.cpp \
    filesystemasync.cpp \
    filesystem_stdio.cpp \
    filetracker.cpp \
    linux_support.cpp \
    queuedloader.cpp \


LIBFILES = \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/vpklib_linux.a \


LIBFILENAMES = \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/vpklib_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/kevvaluescompiler.P: ../public/kevvaluescompiler.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/kevvaluescompiler.P


$(OBJ_DIR)/kevvaluescompiler.o : ../public/kevvaluescompiler.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/zip_utils.P: ../public/zip_utils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/zip_utils.P


$(OBJ_DIR)/zip_utils.o : ../public/zip_utils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/basefilesystem.P: basefilesystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/basefilesystem.P


$(OBJ_DIR)/basefilesystem.o : basefilesystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/basefilesystemasync.P: basefilesystemasync.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/basefilesystemasync.P


$(OBJ_DIR)/basefilesystemasync.o : basefilesystemasync.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filesystemasync.P: filesystemasync.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystemasync.P


$(OBJ_DIR)/filesystemasync.o : filesystemasync.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filesystem_stdio.P: filesystem_stdio.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_stdio.P


$(OBJ_DIR)/filesystem_stdio.o : filesystem_stdio.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filetracker.P: filetracker.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filetracker.P


$(OBJ_DIR)/filetracker.o : filetracker.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/linux_support.P: linux_support.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/linux_support.P


$(OBJ_DIR)/linux_support.o : linux_support.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/queuedloader.P: queuedloader.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/queuedloader.P


$(OBJ_DIR)/queuedloader.o : queuedloader.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



