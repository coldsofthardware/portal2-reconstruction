NAME=bzip2
SRCROOT=../..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\..\game\bin;%path% if exist ..\..\devtools\bin\vpc.exe ..\..\devtools\bin\vpc.exe -crcstring __ -crc bzip2.vpc 3d2dc303 -crc ../../vpc_scripts/source_lib_base.vpc 6d0d03ce -crc ../../vpc_scripts/source_lib_posix_base.vpc e7def75d -crc ../../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/source_video_base.vpc 03ef5f3e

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
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=bzip2 -D_DLL_EXT=_linux.so -DDEDICATED -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../../common ../../public ../../public/tier0 ../../public/tier1 
CONFTYPE=lib
OUTPUTFILE=../../lib/common/linux64/bzip2_linux.a



CPPFILES= \
    blocksort.c \
    bzip2.c \
    bzlib.c \
    compress.c \
    crctable.c \
    decompress.c \
    huffman.c \
    randtable.c \


LIBFILES = \


LIBFILENAMES = \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/blocksort.P: blocksort.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/blocksort.P


$(OBJ_DIR)/blocksort.o : blocksort.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bzip2.P: bzip2.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bzip2.P


$(OBJ_DIR)/bzip2.o : bzip2.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bzlib.P: bzlib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bzlib.P


$(OBJ_DIR)/bzlib.o : bzlib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/compress.P: compress.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/compress.P


$(OBJ_DIR)/compress.o : compress.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/crctable.P: crctable.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/crctable.P


$(OBJ_DIR)/crctable.o : crctable.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/decompress.P: decompress.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/decompress.P


$(OBJ_DIR)/decompress.o : decompress.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/huffman.P: huffman.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/huffman.P


$(OBJ_DIR)/huffman.o : huffman.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/randtable.P: randtable.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/randtable.P


$(OBJ_DIR)/randtable.o : randtable.c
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
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=bzip2 -D_DLL_EXT=_linux.so -DDEDICATED -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../../common ../../public ../../public/tier0 ../../public/tier1 
CONFTYPE=lib
OUTPUTFILE=../../lib/common/linux64/bzip2_linux.a



CPPFILES= \
    blocksort.c \
    bzip2.c \
    bzlib.c \
    compress.c \
    crctable.c \
    decompress.c \
    huffman.c \
    randtable.c \


LIBFILES = \


LIBFILENAMES = \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/blocksort.P: blocksort.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/blocksort.P


$(OBJ_DIR)/blocksort.o : blocksort.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bzip2.P: bzip2.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bzip2.P


$(OBJ_DIR)/bzip2.o : bzip2.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bzlib.P: bzlib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bzlib.P


$(OBJ_DIR)/bzlib.o : bzlib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/compress.P: compress.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/compress.P


$(OBJ_DIR)/compress.o : compress.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/crctable.P: crctable.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/crctable.P


$(OBJ_DIR)/crctable.o : crctable.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/decompress.P: decompress.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/decompress.P


$(OBJ_DIR)/decompress.o : decompress.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/huffman.P: huffman.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/huffman.P


$(OBJ_DIR)/huffman.o : huffman.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/randtable.P: randtable.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/randtable.P


$(OBJ_DIR)/randtable.o : randtable.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



