NAME=vbsp
SRCROOT=../..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\..\game\bin;%path% if exist ..\..\devtools\bin\vpc.exe ..\..\devtools\bin\vpc.exe -crcstring __ -crc vbsp.vpc a0bd540f -crc ../../vpc_scripts/source_exe_con_base.vpc d3d5dac0 -crc ../../vpc_scripts/source_exe_posix_base.vpc 6fd8321a -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/loadaddress.vpc 801ae6a8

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
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vbsp -D_DLL_EXT=_linux.so -DDEDICATED -D_LINUX -DLINUX -DPOSIX -D_POSIX -DMACRO_MATHLIB -DPROTECTED_THINGS_DISABLE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../../common ../../public ../../public/tier0 ../../public/tier1 ../common ../vmpi 
CONFTYPE=exe
OUTPUTFILE=../../../game/bin/vbsp_linux



CPPFILES= \
    ../../common/vmfentitysupport.cpp \
    ../../common/vmfmeshdatasupport.cpp \
    ../../filesystem/linux_support.cpp \
    ../../public/builddisp.cpp \
    ../../public/chunkfile.cpp \
    ../../public/collisionutils.cpp \
    ../../public/disp_common.cpp \
    ../../public/disp_powerinfo.cpp \
    ../../public/filesystem_helpers.cpp \
    ../../public/filesystem_init.cpp \
    ../../public/loadcmdline.cpp \
    ../../public/lumpfiles.cpp \
    ../../public/tier0/memoverride.cpp \
    ../../public/zip_utils.cpp \
    ../common/bsplib.cpp \
    ../common/cmdlib.cpp \
    ../common/filesystem_tools.cpp \
    ../common/map_shared.cpp \
    ../common/mstristrip.cpp \
    ../common/pacifier.cpp \
    ../common/physdll.cpp \
    ../common/polylib.cpp \
    ../common/scriplib.cpp \
    ../common/threads_posix.cpp \
    ../common/utilmatlib.cpp \
    boundbox.cpp \
    brushbsp.cpp \
    csg.cpp \
    cubemap.cpp \
    detail.cpp \
    detailobjects.cpp \
    disp_ivp.cpp \
    disp_vbsp.cpp \
    faces.cpp \
    glfile.cpp \
    ivp.cpp \
    leakfile.cpp \
    manifest.cpp \
    map.cpp \
    materialpatch.cpp \
    materialsub.cpp \
    nodraw.cpp \
    normals.cpp \
    overlay.cpp \
    portals.cpp \
    prtfile.cpp \
    staticprop.cpp \
    textures.cpp \
    tree.cpp \
    vbsp.cpp \
    worldvertextransitionfixup.cpp \
    writebsp.cpp \


LIBFILES = \
    ../../lib/public/bitmap_linux.a \
    ../../lib/public/fgdlib_linux.a \
    ../../lib/public/linux64/interfaces_linux.a \
    -L../../lib/public/linux64 -ltier0_linux \
    -L../../lib/public/linux64 -lvstdlib_linux \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/vtf_linux.a \


LIBFILENAMES = \
    ../../lib/public/bitmap_linux.a \
    ../../lib/public/fgdlib_linux.a \
    ../../lib/public/linux64/interfaces_linux.a \
    ../../lib/public/linux64/libtier0_linux.so \
    ../../lib/public/linux64/libvstdlib_linux.so \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/vtf_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/vmfentitysupport.P: ../../common/vmfentitysupport.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vmfentitysupport.P


$(OBJ_DIR)/vmfentitysupport.o : ../../common/vmfentitysupport.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vmfmeshdatasupport.P: ../../common/vmfmeshdatasupport.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vmfmeshdatasupport.P


$(OBJ_DIR)/vmfmeshdatasupport.o : ../../common/vmfmeshdatasupport.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/linux_support.P: ../../filesystem/linux_support.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/linux_support.P


$(OBJ_DIR)/linux_support.o : ../../filesystem/linux_support.cpp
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

$(OBJ_DIR)/mstristrip.P: ../common/mstristrip.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mstristrip.P


$(OBJ_DIR)/mstristrip.o : ../common/mstristrip.cpp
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

$(OBJ_DIR)/boundbox.P: boundbox.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/boundbox.P


$(OBJ_DIR)/boundbox.o : boundbox.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/brushbsp.P: brushbsp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/brushbsp.P


$(OBJ_DIR)/brushbsp.o : brushbsp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/csg.P: csg.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/csg.P


$(OBJ_DIR)/csg.o : csg.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cubemap.P: cubemap.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cubemap.P


$(OBJ_DIR)/cubemap.o : cubemap.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/detail.P: detail.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/detail.P


$(OBJ_DIR)/detail.o : detail.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/detailobjects.P: detailobjects.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/detailobjects.P


$(OBJ_DIR)/detailobjects.o : detailobjects.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_ivp.P: disp_ivp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_ivp.P


$(OBJ_DIR)/disp_ivp.o : disp_ivp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_vbsp.P: disp_vbsp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_vbsp.P


$(OBJ_DIR)/disp_vbsp.o : disp_vbsp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/faces.P: faces.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/faces.P


$(OBJ_DIR)/faces.o : faces.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/glfile.P: glfile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/glfile.P


$(OBJ_DIR)/glfile.o : glfile.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ivp.P: ivp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ivp.P


$(OBJ_DIR)/ivp.o : ivp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/leakfile.P: leakfile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/leakfile.P


$(OBJ_DIR)/leakfile.o : leakfile.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/manifest.P: manifest.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/manifest.P


$(OBJ_DIR)/manifest.o : manifest.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/map.P: map.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/map.P


$(OBJ_DIR)/map.o : map.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/materialpatch.P: materialpatch.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/materialpatch.P


$(OBJ_DIR)/materialpatch.o : materialpatch.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/materialsub.P: materialsub.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/materialsub.P


$(OBJ_DIR)/materialsub.o : materialsub.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/nodraw.P: nodraw.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/nodraw.P


$(OBJ_DIR)/nodraw.o : nodraw.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/normals.P: normals.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/normals.P


$(OBJ_DIR)/normals.o : normals.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/overlay.P: overlay.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/overlay.P


$(OBJ_DIR)/overlay.o : overlay.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/portals.P: portals.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/portals.P


$(OBJ_DIR)/portals.o : portals.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/prtfile.P: prtfile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/prtfile.P


$(OBJ_DIR)/prtfile.o : prtfile.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/staticprop.P: staticprop.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/staticprop.P


$(OBJ_DIR)/staticprop.o : staticprop.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/textures.P: textures.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/textures.P


$(OBJ_DIR)/textures.o : textures.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/tree.P: tree.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/tree.P


$(OBJ_DIR)/tree.o : tree.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vbsp.P: vbsp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vbsp.P


$(OBJ_DIR)/vbsp.o : vbsp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/worldvertextransitionfixup.P: worldvertextransitionfixup.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/worldvertextransitionfixup.P


$(OBJ_DIR)/worldvertextransitionfixup.o : worldvertextransitionfixup.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/writebsp.P: writebsp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/writebsp.P


$(OBJ_DIR)/writebsp.o : writebsp.cpp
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
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vbsp -D_DLL_EXT=_linux.so -DDEDICATED -D_LINUX -DLINUX -DPOSIX -D_POSIX -DMACRO_MATHLIB -DPROTECTED_THINGS_DISABLE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../../common ../../public ../../public/tier0 ../../public/tier1 ../common ../vmpi 
CONFTYPE=exe
OUTPUTFILE=../../../game/bin/vbsp_linux



CPPFILES= \
    ../../common/vmfentitysupport.cpp \
    ../../common/vmfmeshdatasupport.cpp \
    ../../filesystem/linux_support.cpp \
    ../../public/builddisp.cpp \
    ../../public/chunkfile.cpp \
    ../../public/collisionutils.cpp \
    ../../public/disp_common.cpp \
    ../../public/disp_powerinfo.cpp \
    ../../public/filesystem_helpers.cpp \
    ../../public/filesystem_init.cpp \
    ../../public/loadcmdline.cpp \
    ../../public/lumpfiles.cpp \
    ../../public/tier0/memoverride.cpp \
    ../../public/zip_utils.cpp \
    ../common/bsplib.cpp \
    ../common/cmdlib.cpp \
    ../common/filesystem_tools.cpp \
    ../common/map_shared.cpp \
    ../common/mstristrip.cpp \
    ../common/pacifier.cpp \
    ../common/physdll.cpp \
    ../common/polylib.cpp \
    ../common/scriplib.cpp \
    ../common/threads_posix.cpp \
    ../common/utilmatlib.cpp \
    boundbox.cpp \
    brushbsp.cpp \
    csg.cpp \
    cubemap.cpp \
    detail.cpp \
    detailobjects.cpp \
    disp_ivp.cpp \
    disp_vbsp.cpp \
    faces.cpp \
    glfile.cpp \
    ivp.cpp \
    leakfile.cpp \
    manifest.cpp \
    map.cpp \
    materialpatch.cpp \
    materialsub.cpp \
    nodraw.cpp \
    normals.cpp \
    overlay.cpp \
    portals.cpp \
    prtfile.cpp \
    staticprop.cpp \
    textures.cpp \
    tree.cpp \
    vbsp.cpp \
    worldvertextransitionfixup.cpp \
    writebsp.cpp \


LIBFILES = \
    ../../lib/public/bitmap_linux.a \
    ../../lib/public/fgdlib_linux.a \
    ../../lib/public/linux64/interfaces_linux.a \
    -L../../lib/public/linux64 -ltier0_linux \
    -L../../lib/public/linux64 -lvstdlib_linux \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/vtf_linux.a \


LIBFILENAMES = \
    ../../lib/public/bitmap_linux.a \
    ../../lib/public/fgdlib_linux.a \
    ../../lib/public/linux64/interfaces_linux.a \
    ../../lib/public/linux64/libtier0_linux.so \
    ../../lib/public/linux64/libvstdlib_linux.so \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/vtf_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/vmfentitysupport.P: ../../common/vmfentitysupport.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vmfentitysupport.P


$(OBJ_DIR)/vmfentitysupport.o : ../../common/vmfentitysupport.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vmfmeshdatasupport.P: ../../common/vmfmeshdatasupport.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vmfmeshdatasupport.P


$(OBJ_DIR)/vmfmeshdatasupport.o : ../../common/vmfmeshdatasupport.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/linux_support.P: ../../filesystem/linux_support.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/linux_support.P


$(OBJ_DIR)/linux_support.o : ../../filesystem/linux_support.cpp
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

$(OBJ_DIR)/mstristrip.P: ../common/mstristrip.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mstristrip.P


$(OBJ_DIR)/mstristrip.o : ../common/mstristrip.cpp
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

$(OBJ_DIR)/boundbox.P: boundbox.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/boundbox.P


$(OBJ_DIR)/boundbox.o : boundbox.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/brushbsp.P: brushbsp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/brushbsp.P


$(OBJ_DIR)/brushbsp.o : brushbsp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/csg.P: csg.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/csg.P


$(OBJ_DIR)/csg.o : csg.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cubemap.P: cubemap.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cubemap.P


$(OBJ_DIR)/cubemap.o : cubemap.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/detail.P: detail.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/detail.P


$(OBJ_DIR)/detail.o : detail.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/detailobjects.P: detailobjects.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/detailobjects.P


$(OBJ_DIR)/detailobjects.o : detailobjects.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_ivp.P: disp_ivp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_ivp.P


$(OBJ_DIR)/disp_ivp.o : disp_ivp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_vbsp.P: disp_vbsp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_vbsp.P


$(OBJ_DIR)/disp_vbsp.o : disp_vbsp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/faces.P: faces.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/faces.P


$(OBJ_DIR)/faces.o : faces.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/glfile.P: glfile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/glfile.P


$(OBJ_DIR)/glfile.o : glfile.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ivp.P: ivp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ivp.P


$(OBJ_DIR)/ivp.o : ivp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/leakfile.P: leakfile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/leakfile.P


$(OBJ_DIR)/leakfile.o : leakfile.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/manifest.P: manifest.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/manifest.P


$(OBJ_DIR)/manifest.o : manifest.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/map.P: map.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/map.P


$(OBJ_DIR)/map.o : map.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/materialpatch.P: materialpatch.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/materialpatch.P


$(OBJ_DIR)/materialpatch.o : materialpatch.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/materialsub.P: materialsub.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/materialsub.P


$(OBJ_DIR)/materialsub.o : materialsub.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/nodraw.P: nodraw.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/nodraw.P


$(OBJ_DIR)/nodraw.o : nodraw.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/normals.P: normals.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/normals.P


$(OBJ_DIR)/normals.o : normals.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/overlay.P: overlay.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/overlay.P


$(OBJ_DIR)/overlay.o : overlay.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/portals.P: portals.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/portals.P


$(OBJ_DIR)/portals.o : portals.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/prtfile.P: prtfile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/prtfile.P


$(OBJ_DIR)/prtfile.o : prtfile.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/staticprop.P: staticprop.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/staticprop.P


$(OBJ_DIR)/staticprop.o : staticprop.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/textures.P: textures.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/textures.P


$(OBJ_DIR)/textures.o : textures.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/tree.P: tree.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/tree.P


$(OBJ_DIR)/tree.o : tree.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vbsp.P: vbsp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vbsp.P


$(OBJ_DIR)/vbsp.o : vbsp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/worldvertextransitionfixup.P: worldvertextransitionfixup.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/worldvertextransitionfixup.P


$(OBJ_DIR)/worldvertextransitionfixup.o : worldvertextransitionfixup.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/writebsp.P: writebsp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/writebsp.P


$(OBJ_DIR)/writebsp.o : writebsp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



