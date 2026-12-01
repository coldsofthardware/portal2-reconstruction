NAME=studiorender
SRCROOT=..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\game\bin;%path% if exist ..\devtools\bin\vpc.exe ..\devtools\bin\vpc.exe -crcstring __ -crc studiorender.vpc efd15313 -crc ../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_video_base.vpc 03ef5f3e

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
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=studiorender -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DSTUDIORENDER_EXPORTS -DPROTECTED_THINGS_ENABLE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/studiorender_linux.so
OUTPUTFILE=$(OBJ_DIR)/studiorender_linux.so



CPPFILES= \
    ../public/tier0/memoverride.cpp \
    flexrenderdata.cpp \
    r_studio.cpp \
    r_studiodecal.cpp \
    r_studiodraw.cpp \
    r_studiodraw_computeflexedvertex.cpp \
    r_studioflex.cpp \
    r_studiogettriangles.cpp \
    r_studiolight.cpp \
    r_studiosubd.cpp \
    r_studiosubd_patches.cpp \
    studiorender.cpp \
    studiorendercontext.cpp \


LIBFILES = \
    ../lib/public/bitmap_linux.a \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \


LIBFILENAMES = \
    ../lib/public/bitmap_linux.a \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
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

$(OBJ_DIR)/flexrenderdata.P: flexrenderdata.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/flexrenderdata.P


$(OBJ_DIR)/flexrenderdata.o : flexrenderdata.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studio.P: r_studio.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studio.P


$(OBJ_DIR)/r_studio.o : r_studio.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studiodecal.P: r_studiodecal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studiodecal.P


$(OBJ_DIR)/r_studiodecal.o : r_studiodecal.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studiodraw.P: r_studiodraw.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studiodraw.P


$(OBJ_DIR)/r_studiodraw.o : r_studiodraw.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studiodraw_computeflexedvertex.P: r_studiodraw_computeflexedvertex.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studiodraw_computeflexedvertex.P


$(OBJ_DIR)/r_studiodraw_computeflexedvertex.o : r_studiodraw_computeflexedvertex.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studioflex.P: r_studioflex.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studioflex.P


$(OBJ_DIR)/r_studioflex.o : r_studioflex.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studiogettriangles.P: r_studiogettriangles.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studiogettriangles.P


$(OBJ_DIR)/r_studiogettriangles.o : r_studiogettriangles.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studiolight.P: r_studiolight.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studiolight.P


$(OBJ_DIR)/r_studiolight.o : r_studiolight.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studiosubd.P: r_studiosubd.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studiosubd.P


$(OBJ_DIR)/r_studiosubd.o : r_studiosubd.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studiosubd_patches.P: r_studiosubd_patches.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studiosubd_patches.P


$(OBJ_DIR)/r_studiosubd_patches.o : r_studiosubd_patches.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/studiorender.P: studiorender.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/studiorender.P


$(OBJ_DIR)/studiorender.o : studiorender.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/studiorendercontext.P: studiorendercontext.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/studiorendercontext.P


$(OBJ_DIR)/studiorendercontext.o : studiorendercontext.cpp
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
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=studiorender -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DSTUDIORENDER_EXPORTS -DPROTECTED_THINGS_ENABLE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/studiorender_linux.so
OUTPUTFILE=$(OBJ_DIR)/studiorender_linux.so



CPPFILES= \
    ../public/tier0/memoverride.cpp \
    flexrenderdata.cpp \
    r_studio.cpp \
    r_studiodecal.cpp \
    r_studiodraw.cpp \
    r_studiodraw_computeflexedvertex.cpp \
    r_studioflex.cpp \
    r_studiogettriangles.cpp \
    r_studiolight.cpp \
    r_studiosubd.cpp \
    r_studiosubd_patches.cpp \
    studiorender.cpp \
    studiorendercontext.cpp \


LIBFILES = \
    ../lib/public/bitmap_linux.a \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \


LIBFILENAMES = \
    ../lib/public/bitmap_linux.a \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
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

$(OBJ_DIR)/flexrenderdata.P: flexrenderdata.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/flexrenderdata.P


$(OBJ_DIR)/flexrenderdata.o : flexrenderdata.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studio.P: r_studio.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studio.P


$(OBJ_DIR)/r_studio.o : r_studio.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studiodecal.P: r_studiodecal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studiodecal.P


$(OBJ_DIR)/r_studiodecal.o : r_studiodecal.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studiodraw.P: r_studiodraw.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studiodraw.P


$(OBJ_DIR)/r_studiodraw.o : r_studiodraw.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studiodraw_computeflexedvertex.P: r_studiodraw_computeflexedvertex.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studiodraw_computeflexedvertex.P


$(OBJ_DIR)/r_studiodraw_computeflexedvertex.o : r_studiodraw_computeflexedvertex.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studioflex.P: r_studioflex.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studioflex.P


$(OBJ_DIR)/r_studioflex.o : r_studioflex.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studiogettriangles.P: r_studiogettriangles.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studiogettriangles.P


$(OBJ_DIR)/r_studiogettriangles.o : r_studiogettriangles.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studiolight.P: r_studiolight.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studiolight.P


$(OBJ_DIR)/r_studiolight.o : r_studiolight.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studiosubd.P: r_studiosubd.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studiosubd.P


$(OBJ_DIR)/r_studiosubd.o : r_studiosubd.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_studiosubd_patches.P: r_studiosubd_patches.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_studiosubd_patches.P


$(OBJ_DIR)/r_studiosubd_patches.o : r_studiosubd_patches.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/studiorender.P: studiorender.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/studiorender.P


$(OBJ_DIR)/studiorender.o : studiorender.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/studiorendercontext.P: studiorendercontext.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/studiorendercontext.P


$(OBJ_DIR)/studiorendercontext.o : studiorendercontext.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



