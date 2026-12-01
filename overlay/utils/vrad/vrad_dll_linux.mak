NAME=vrad_dll
SRCROOT=../..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\..\game\bin;%path% if exist ..\..\devtools\bin\vpc.exe ..\..\devtools\bin\vpc.exe -crcstring __ -crc vrad_dll.vpc 25cd751d -crc ../../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/source_video_base.vpc 03ef5f3e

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
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vrad_dll -D_DLL_EXT=_linux.so -DDEDICATED -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DPROTECTED_THINGS_DISABLE -DVRAD -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../../common ../../public ../../public/tier0 ../../public/tier1 ../common 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../../game/bin/vrad_dll_linux.so
OUTPUTFILE=$(OBJ_DIR)/vrad_dll_linux.so



CPPFILES= \
    ../../filesystem/linux_support.cpp \
    ../../public/bsptreedata.cpp \
    ../../public/builddisp.cpp \
    ../../public/chunkfile.cpp \
    ../../public/collisionutils.cpp \
    ../../public/dispcoll_common.cpp \
    ../../public/disp_common.cpp \
    ../../public/disp_powerinfo.cpp \
    ../../public/filesystem_helpers.cpp \
    ../../public/filesystem_init.cpp \
    ../../public/loadcmdline.cpp \
    ../../public/lumpfiles.cpp \
    ../../public/scratchpad3d.cpp \
    ../../public/scratchpadutils.cpp \
    ../../public/tier0/memoverride.cpp \
    ../../public/zip_utils.cpp \
    ../common/bsplib.cpp \
    ../common/cmdlib.cpp \
    ../common/filesystem_tools.cpp \
    ../common/map_shared.cpp \
    ../common/pacifier.cpp \
    ../common/physdll.cpp \
    ../common/polylib.cpp \
    ../common/scriplib.cpp \
    ../common/threads_posix.cpp \
    ../common/utilmatlib.cpp \
    disp_vrad.cpp \
    imagepacker.cpp \
    incremental.cpp \
    leaf_ambient_lighting.cpp \
    lightmap.cpp \
    macro_texture.cpp \
    radial.cpp \
    samplehash.cpp \
    trace.cpp \
    vismat.cpp \
    vrad.cpp \
    vraddetailprops.cpp \
    vraddisps.cpp \
    vraddll.cpp \
    vradstaticprops.cpp \
    vrad_dispcoll.cpp \


LIBFILES = \
    ../../lib/public/bitmap_linux.a \
    ../../lib/public/linux64/interfaces_linux.a \
    -L../../lib/public/linux64 -ltier0_linux \
    -L../../lib/public/linux64 -lvstdlib_linux \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/raytrace_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/vtf_linux.a \


LIBFILENAMES = \
    ../../lib/public/bitmap_linux.a \
    ../../lib/public/linux64/interfaces_linux.a \
    ../../lib/public/linux64/libtier0_linux.so \
    ../../lib/public/linux64/libvstdlib_linux.so \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/raytrace_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/vtf_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/linux_support.P: ../../filesystem/linux_support.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/linux_support.P


$(OBJ_DIR)/linux_support.o : ../../filesystem/linux_support.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bsptreedata.P: ../../public/bsptreedata.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bsptreedata.P


$(OBJ_DIR)/bsptreedata.o : ../../public/bsptreedata.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/builddisp.P: ../../public/builddisp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/builddisp.P


$(OBJ_DIR)/builddisp.o : ../../public/builddisp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/chunkfile.P: ../../public/chunkfile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/chunkfile.P


$(OBJ_DIR)/chunkfile.o : ../../public/chunkfile.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/collisionutils.P: ../../public/collisionutils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/collisionutils.P


$(OBJ_DIR)/collisionutils.o : ../../public/collisionutils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dispcoll_common.P: ../../public/dispcoll_common.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dispcoll_common.P


$(OBJ_DIR)/dispcoll_common.o : ../../public/dispcoll_common.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_common.P: ../../public/disp_common.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_common.P


$(OBJ_DIR)/disp_common.o : ../../public/disp_common.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_powerinfo.P: ../../public/disp_powerinfo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_powerinfo.P


$(OBJ_DIR)/disp_powerinfo.o : ../../public/disp_powerinfo.cpp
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

$(OBJ_DIR)/scratchpad3d.P: ../../public/scratchpad3d.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/scratchpad3d.P


$(OBJ_DIR)/scratchpad3d.o : ../../public/scratchpad3d.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/scratchpadutils.P: ../../public/scratchpadutils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/scratchpadutils.P


$(OBJ_DIR)/scratchpadutils.o : ../../public/scratchpadutils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../../public/tier0/memoverride.cpp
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

$(OBJ_DIR)/map_shared.P: ../common/map_shared.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/map_shared.P


$(OBJ_DIR)/map_shared.o : ../common/map_shared.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/pacifier.P: ../common/pacifier.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/pacifier.P


$(OBJ_DIR)/pacifier.o : ../common/pacifier.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/physdll.P: ../common/physdll.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/physdll.P


$(OBJ_DIR)/physdll.o : ../common/physdll.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/polylib.P: ../common/polylib.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/polylib.P


$(OBJ_DIR)/polylib.o : ../common/polylib.cpp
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

$(OBJ_DIR)/utilmatlib.P: ../common/utilmatlib.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/utilmatlib.P


$(OBJ_DIR)/utilmatlib.o : ../common/utilmatlib.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_vrad.P: disp_vrad.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_vrad.P


$(OBJ_DIR)/disp_vrad.o : disp_vrad.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/imagepacker.P: imagepacker.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/imagepacker.P


$(OBJ_DIR)/imagepacker.o : imagepacker.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/incremental.P: incremental.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/incremental.P


$(OBJ_DIR)/incremental.o : incremental.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/leaf_ambient_lighting.P: leaf_ambient_lighting.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/leaf_ambient_lighting.P


$(OBJ_DIR)/leaf_ambient_lighting.o : leaf_ambient_lighting.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lightmap.P: lightmap.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lightmap.P


$(OBJ_DIR)/lightmap.o : lightmap.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/macro_texture.P: macro_texture.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/macro_texture.P


$(OBJ_DIR)/macro_texture.o : macro_texture.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/radial.P: radial.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/radial.P


$(OBJ_DIR)/radial.o : radial.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/samplehash.P: samplehash.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/samplehash.P


$(OBJ_DIR)/samplehash.o : samplehash.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/trace.P: trace.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/trace.P


$(OBJ_DIR)/trace.o : trace.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vismat.P: vismat.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vismat.P


$(OBJ_DIR)/vismat.o : vismat.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vrad.P: vrad.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vrad.P


$(OBJ_DIR)/vrad.o : vrad.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vraddetailprops.P: vraddetailprops.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vraddetailprops.P


$(OBJ_DIR)/vraddetailprops.o : vraddetailprops.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vraddisps.P: vraddisps.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vraddisps.P


$(OBJ_DIR)/vraddisps.o : vraddisps.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vraddll.P: vraddll.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vraddll.P


$(OBJ_DIR)/vraddll.o : vraddll.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vradstaticprops.P: vradstaticprops.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vradstaticprops.P


$(OBJ_DIR)/vradstaticprops.o : vradstaticprops.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vrad_dispcoll.P: vrad_dispcoll.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vrad_dispcoll.P


$(OBJ_DIR)/vrad_dispcoll.o : vrad_dispcoll.cpp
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
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vrad_dll -D_DLL_EXT=_linux.so -DDEDICATED -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DPROTECTED_THINGS_DISABLE -DVRAD -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../../common ../../public ../../public/tier0 ../../public/tier1 ../common 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../../game/bin/vrad_dll_linux.so
OUTPUTFILE=$(OBJ_DIR)/vrad_dll_linux.so



CPPFILES= \
    ../../filesystem/linux_support.cpp \
    ../../public/bsptreedata.cpp \
    ../../public/builddisp.cpp \
    ../../public/chunkfile.cpp \
    ../../public/collisionutils.cpp \
    ../../public/dispcoll_common.cpp \
    ../../public/disp_common.cpp \
    ../../public/disp_powerinfo.cpp \
    ../../public/filesystem_helpers.cpp \
    ../../public/filesystem_init.cpp \
    ../../public/loadcmdline.cpp \
    ../../public/lumpfiles.cpp \
    ../../public/scratchpad3d.cpp \
    ../../public/scratchpadutils.cpp \
    ../../public/tier0/memoverride.cpp \
    ../../public/zip_utils.cpp \
    ../common/bsplib.cpp \
    ../common/cmdlib.cpp \
    ../common/filesystem_tools.cpp \
    ../common/map_shared.cpp \
    ../common/pacifier.cpp \
    ../common/physdll.cpp \
    ../common/polylib.cpp \
    ../common/scriplib.cpp \
    ../common/threads_posix.cpp \
    ../common/utilmatlib.cpp \
    disp_vrad.cpp \
    imagepacker.cpp \
    incremental.cpp \
    leaf_ambient_lighting.cpp \
    lightmap.cpp \
    macro_texture.cpp \
    radial.cpp \
    samplehash.cpp \
    trace.cpp \
    vismat.cpp \
    vrad.cpp \
    vraddetailprops.cpp \
    vraddisps.cpp \
    vraddll.cpp \
    vradstaticprops.cpp \
    vrad_dispcoll.cpp \


LIBFILES = \
    ../../lib/public/bitmap_linux.a \
    ../../lib/public/linux64/interfaces_linux.a \
    -L../../lib/public/linux64 -ltier0_linux \
    -L../../lib/public/linux64 -lvstdlib_linux \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/raytrace_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/vtf_linux.a \


LIBFILENAMES = \
    ../../lib/public/bitmap_linux.a \
    ../../lib/public/linux64/interfaces_linux.a \
    ../../lib/public/linux64/libtier0_linux.so \
    ../../lib/public/linux64/libvstdlib_linux.so \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/raytrace_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/vtf_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/linux_support.P: ../../filesystem/linux_support.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/linux_support.P


$(OBJ_DIR)/linux_support.o : ../../filesystem/linux_support.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bsptreedata.P: ../../public/bsptreedata.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bsptreedata.P


$(OBJ_DIR)/bsptreedata.o : ../../public/bsptreedata.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/builddisp.P: ../../public/builddisp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/builddisp.P


$(OBJ_DIR)/builddisp.o : ../../public/builddisp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/chunkfile.P: ../../public/chunkfile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/chunkfile.P


$(OBJ_DIR)/chunkfile.o : ../../public/chunkfile.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/collisionutils.P: ../../public/collisionutils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/collisionutils.P


$(OBJ_DIR)/collisionutils.o : ../../public/collisionutils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dispcoll_common.P: ../../public/dispcoll_common.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dispcoll_common.P


$(OBJ_DIR)/dispcoll_common.o : ../../public/dispcoll_common.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_common.P: ../../public/disp_common.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_common.P


$(OBJ_DIR)/disp_common.o : ../../public/disp_common.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_powerinfo.P: ../../public/disp_powerinfo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_powerinfo.P


$(OBJ_DIR)/disp_powerinfo.o : ../../public/disp_powerinfo.cpp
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

$(OBJ_DIR)/scratchpad3d.P: ../../public/scratchpad3d.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/scratchpad3d.P


$(OBJ_DIR)/scratchpad3d.o : ../../public/scratchpad3d.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/scratchpadutils.P: ../../public/scratchpadutils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/scratchpadutils.P


$(OBJ_DIR)/scratchpadutils.o : ../../public/scratchpadutils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../../public/tier0/memoverride.cpp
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

$(OBJ_DIR)/map_shared.P: ../common/map_shared.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/map_shared.P


$(OBJ_DIR)/map_shared.o : ../common/map_shared.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/pacifier.P: ../common/pacifier.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/pacifier.P


$(OBJ_DIR)/pacifier.o : ../common/pacifier.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/physdll.P: ../common/physdll.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/physdll.P


$(OBJ_DIR)/physdll.o : ../common/physdll.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/polylib.P: ../common/polylib.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/polylib.P


$(OBJ_DIR)/polylib.o : ../common/polylib.cpp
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

$(OBJ_DIR)/utilmatlib.P: ../common/utilmatlib.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/utilmatlib.P


$(OBJ_DIR)/utilmatlib.o : ../common/utilmatlib.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_vrad.P: disp_vrad.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_vrad.P


$(OBJ_DIR)/disp_vrad.o : disp_vrad.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/imagepacker.P: imagepacker.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/imagepacker.P


$(OBJ_DIR)/imagepacker.o : imagepacker.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/incremental.P: incremental.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/incremental.P


$(OBJ_DIR)/incremental.o : incremental.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/leaf_ambient_lighting.P: leaf_ambient_lighting.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/leaf_ambient_lighting.P


$(OBJ_DIR)/leaf_ambient_lighting.o : leaf_ambient_lighting.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lightmap.P: lightmap.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lightmap.P


$(OBJ_DIR)/lightmap.o : lightmap.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/macro_texture.P: macro_texture.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/macro_texture.P


$(OBJ_DIR)/macro_texture.o : macro_texture.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/radial.P: radial.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/radial.P


$(OBJ_DIR)/radial.o : radial.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/samplehash.P: samplehash.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/samplehash.P


$(OBJ_DIR)/samplehash.o : samplehash.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/trace.P: trace.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/trace.P


$(OBJ_DIR)/trace.o : trace.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vismat.P: vismat.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vismat.P


$(OBJ_DIR)/vismat.o : vismat.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vrad.P: vrad.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vrad.P


$(OBJ_DIR)/vrad.o : vrad.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vraddetailprops.P: vraddetailprops.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vraddetailprops.P


$(OBJ_DIR)/vraddetailprops.o : vraddetailprops.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vraddisps.P: vraddisps.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vraddisps.P


$(OBJ_DIR)/vraddisps.o : vraddisps.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vraddll.P: vraddll.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vraddll.P


$(OBJ_DIR)/vraddll.o : vraddll.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vradstaticprops.P: vradstaticprops.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vradstaticprops.P


$(OBJ_DIR)/vradstaticprops.o : vradstaticprops.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vrad_dispcoll.P: vrad_dispcoll.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vrad_dispcoll.P


$(OBJ_DIR)/vrad_dispcoll.o : vrad_dispcoll.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



