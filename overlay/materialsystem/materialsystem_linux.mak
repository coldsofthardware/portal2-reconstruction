NAME=materialsystem
SRCROOT=..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\game\bin;%path% if exist ..\devtools\bin\vpc.exe ..\devtools\bin\vpc.exe -crcstring __ -crc materialsystem.vpc 8f1d37c1 -crc ../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_video_base.vpc 03ef5f3e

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
DEFINES= -DUSE_SDL -DGL -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=materialsystem -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DDEFINE_MATERIALSYSTEM_INTERFACE -DMATERIALSYSTEM_EXPORTS -DPROTECTED_THINGS_ENABLE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 ../materialsystem  ../thirdparty/SDL2 /usr/include/SDL2 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/materialsystem_linux.so
OUTPUTFILE=$(OBJ_DIR)/materialsystem_linux.so



CPPFILES= \
    ../public/filesystem_helpers.cpp \
    ../public/tier0/memoverride.cpp \
    ccolorcorrection.cpp \
    cmaterial.cpp \
    cmaterialdict.cpp \
    cmaterialsubrect.cpp \
    cmaterialsystem.cpp \
    cmaterialvar.cpp \
    cmaterial_queuefriendly.cpp \
    cmatlightmaps.cpp \
    cmatnullrendercontext.cpp \
    cmatpaintmaps.cpp \
    cmatqueuedrendercontext.cpp \
    cmatrendercontext.cpp \
    colorspace.cpp \
    ctexture.cpp \
    imagepacker.cpp \
    materialsystem_global.cpp \
    mat_stub.cpp \
    morph.cpp \
    occlusionquerymgr.cpp \
    pch_materialsystem.cpp \
    shadersystem.cpp \
    subdmgr.cpp \
    texturemanager.cpp \


LIBFILES = \
    ../lib/public/bitmap_linux.a \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/shaderlib_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/vtf_linux.a \


LIBFILENAMES = \
    ../lib/public/bitmap_linux.a \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/shaderlib_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/vtf_linux.a \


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

$(OBJ_DIR)/ccolorcorrection.P: ccolorcorrection.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ccolorcorrection.P


$(OBJ_DIR)/ccolorcorrection.o : ccolorcorrection.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmaterial.P: cmaterial.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmaterial.P


$(OBJ_DIR)/cmaterial.o : cmaterial.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmaterialdict.P: cmaterialdict.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmaterialdict.P


$(OBJ_DIR)/cmaterialdict.o : cmaterialdict.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmaterialsubrect.P: cmaterialsubrect.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmaterialsubrect.P


$(OBJ_DIR)/cmaterialsubrect.o : cmaterialsubrect.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmaterialsystem.P: cmaterialsystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmaterialsystem.P


$(OBJ_DIR)/cmaterialsystem.o : cmaterialsystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmaterialvar.P: cmaterialvar.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmaterialvar.P


$(OBJ_DIR)/cmaterialvar.o : cmaterialvar.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmaterial_queuefriendly.P: cmaterial_queuefriendly.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmaterial_queuefriendly.P


$(OBJ_DIR)/cmaterial_queuefriendly.o : cmaterial_queuefriendly.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmatlightmaps.P: cmatlightmaps.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmatlightmaps.P


$(OBJ_DIR)/cmatlightmaps.o : cmatlightmaps.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmatnullrendercontext.P: cmatnullrendercontext.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmatnullrendercontext.P


$(OBJ_DIR)/cmatnullrendercontext.o : cmatnullrendercontext.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmatpaintmaps.P: cmatpaintmaps.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmatpaintmaps.P


$(OBJ_DIR)/cmatpaintmaps.o : cmatpaintmaps.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmatqueuedrendercontext.P: cmatqueuedrendercontext.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmatqueuedrendercontext.P


$(OBJ_DIR)/cmatqueuedrendercontext.o : cmatqueuedrendercontext.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmatrendercontext.P: cmatrendercontext.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmatrendercontext.P


$(OBJ_DIR)/cmatrendercontext.o : cmatrendercontext.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/colorspace.P: colorspace.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/colorspace.P


$(OBJ_DIR)/colorspace.o : colorspace.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ctexture.P: ctexture.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ctexture.P


$(OBJ_DIR)/ctexture.o : ctexture.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/imagepacker.P: imagepacker.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/imagepacker.P


$(OBJ_DIR)/imagepacker.o : imagepacker.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/materialsystem_global.P: materialsystem_global.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/materialsystem_global.P


$(OBJ_DIR)/materialsystem_global.o : materialsystem_global.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mat_stub.P: mat_stub.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mat_stub.P


$(OBJ_DIR)/mat_stub.o : mat_stub.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/morph.P: morph.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/morph.P


$(OBJ_DIR)/morph.o : morph.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/occlusionquerymgr.P: occlusionquerymgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/occlusionquerymgr.P


$(OBJ_DIR)/occlusionquerymgr.o : occlusionquerymgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/pch_materialsystem.P: pch_materialsystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/pch_materialsystem.P


$(OBJ_DIR)/pch_materialsystem.h.P: pch_materialsystem.h
	$(GEN_DEP_PCH_FILE)

-include $(OBJ_DIR)/pch_materialsystem.h.P

$(OBJ_DIR)/pch_materialsystem.h.gch : pch_materialsystem.h
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/pch_materialsystem.o : pch_materialsystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shadersystem.P: shadersystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shadersystem.P


$(OBJ_DIR)/shadersystem.o : shadersystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/subdmgr.P: subdmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/subdmgr.P


$(OBJ_DIR)/subdmgr.o : subdmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/texturemanager.P: texturemanager.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/texturemanager.P


$(OBJ_DIR)/texturemanager.o : texturemanager.cpp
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
DEFINES= -DUSE_SDL -DGL -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=materialsystem -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DDEFINE_MATERIALSYSTEM_INTERFACE -DMATERIALSYSTEM_EXPORTS -DPROTECTED_THINGS_ENABLE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 ../materialsystem  ../thirdparty/SDL2 /usr/include/SDL2 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/materialsystem_linux.so
OUTPUTFILE=$(OBJ_DIR)/materialsystem_linux.so



CPPFILES= \
    ../public/filesystem_helpers.cpp \
    ../public/tier0/memoverride.cpp \
    ccolorcorrection.cpp \
    cmaterial.cpp \
    cmaterialdict.cpp \
    cmaterialsubrect.cpp \
    cmaterialsystem.cpp \
    cmaterialvar.cpp \
    cmaterial_queuefriendly.cpp \
    cmatlightmaps.cpp \
    cmatnullrendercontext.cpp \
    cmatpaintmaps.cpp \
    cmatqueuedrendercontext.cpp \
    cmatrendercontext.cpp \
    colorspace.cpp \
    ctexture.cpp \
    imagepacker.cpp \
    materialsystem_global.cpp \
    mat_stub.cpp \
    morph.cpp \
    occlusionquerymgr.cpp \
    pch_materialsystem.cpp \
    shadersystem.cpp \
    subdmgr.cpp \
    texturemanager.cpp \


LIBFILES = \
    ../lib/public/bitmap_linux.a \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/shaderlib_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/vtf_linux.a \


LIBFILENAMES = \
    ../lib/public/bitmap_linux.a \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/shaderlib_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/vtf_linux.a \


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

$(OBJ_DIR)/ccolorcorrection.P: ccolorcorrection.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ccolorcorrection.P


$(OBJ_DIR)/ccolorcorrection.o : ccolorcorrection.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmaterial.P: cmaterial.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmaterial.P


$(OBJ_DIR)/cmaterial.o : cmaterial.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmaterialdict.P: cmaterialdict.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmaterialdict.P


$(OBJ_DIR)/cmaterialdict.o : cmaterialdict.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmaterialsubrect.P: cmaterialsubrect.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmaterialsubrect.P


$(OBJ_DIR)/cmaterialsubrect.o : cmaterialsubrect.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmaterialsystem.P: cmaterialsystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmaterialsystem.P


$(OBJ_DIR)/cmaterialsystem.o : cmaterialsystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmaterialvar.P: cmaterialvar.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmaterialvar.P


$(OBJ_DIR)/cmaterialvar.o : cmaterialvar.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmaterial_queuefriendly.P: cmaterial_queuefriendly.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmaterial_queuefriendly.P


$(OBJ_DIR)/cmaterial_queuefriendly.o : cmaterial_queuefriendly.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmatlightmaps.P: cmatlightmaps.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmatlightmaps.P


$(OBJ_DIR)/cmatlightmaps.o : cmatlightmaps.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmatnullrendercontext.P: cmatnullrendercontext.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmatnullrendercontext.P


$(OBJ_DIR)/cmatnullrendercontext.o : cmatnullrendercontext.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmatpaintmaps.P: cmatpaintmaps.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmatpaintmaps.P


$(OBJ_DIR)/cmatpaintmaps.o : cmatpaintmaps.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmatqueuedrendercontext.P: cmatqueuedrendercontext.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmatqueuedrendercontext.P


$(OBJ_DIR)/cmatqueuedrendercontext.o : cmatqueuedrendercontext.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmatrendercontext.P: cmatrendercontext.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmatrendercontext.P


$(OBJ_DIR)/cmatrendercontext.o : cmatrendercontext.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/colorspace.P: colorspace.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/colorspace.P


$(OBJ_DIR)/colorspace.o : colorspace.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ctexture.P: ctexture.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ctexture.P


$(OBJ_DIR)/ctexture.o : ctexture.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/imagepacker.P: imagepacker.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/imagepacker.P


$(OBJ_DIR)/imagepacker.o : imagepacker.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/materialsystem_global.P: materialsystem_global.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/materialsystem_global.P


$(OBJ_DIR)/materialsystem_global.o : materialsystem_global.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mat_stub.P: mat_stub.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mat_stub.P


$(OBJ_DIR)/mat_stub.o : mat_stub.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/morph.P: morph.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/morph.P


$(OBJ_DIR)/morph.o : morph.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/occlusionquerymgr.P: occlusionquerymgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/occlusionquerymgr.P


$(OBJ_DIR)/occlusionquerymgr.o : occlusionquerymgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/pch_materialsystem.P: pch_materialsystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/pch_materialsystem.P


$(OBJ_DIR)/pch_materialsystem.h.P: pch_materialsystem.h
	$(GEN_DEP_PCH_FILE)

-include $(OBJ_DIR)/pch_materialsystem.h.P

$(OBJ_DIR)/pch_materialsystem.h.gch : pch_materialsystem.h
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/pch_materialsystem.o : pch_materialsystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shadersystem.P: shadersystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shadersystem.P


$(OBJ_DIR)/shadersystem.o : shadersystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/subdmgr.P: subdmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/subdmgr.P


$(OBJ_DIR)/subdmgr.o : subdmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/texturemanager.P: texturemanager.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/texturemanager.P


$(OBJ_DIR)/texturemanager.o : texturemanager.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



