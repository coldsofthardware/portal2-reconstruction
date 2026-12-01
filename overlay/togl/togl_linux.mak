NAME=togl
SRCROOT=..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\game\bin;%path% if exist ..\devtools\bin\vpc.exe ..\devtools\bin\vpc.exe -crcstring __ -crc togl.vpc e5187bdc -crc ../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_video_base.vpc 03ef5f3e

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
DEFINES= -DUSE_SDL -DGL -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=togl -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DTOGL_DLL_EXPORT -DPROTECTED_THINGS_ENABLE -Dstrncpy=use_Q_strncpy_instead -D_snprintf=use_Q_snprintf_instead -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 ../  ../thirdparty/SDL2 /usr/include/SDL2 
CONFTYPE=dll
IMPORTLIBRARY=../lib/public/linux64/libtogl_linux.so
GAMEOUTPUTFILE=../../game/bin/libtogl_linux.so
OUTPUTFILE=$(OBJ_DIR)/togl_linux.so



CPPFILES= \
    ../public/tier0/memoverride.cpp \
    ../togl/linuxwin/cglmbuffer.cpp \
    ../togl/linuxwin/cglmfbo.cpp \
    ../togl/linuxwin/cglmprogram.cpp \
    ../togl/linuxwin/cglmquery.cpp \
    ../togl/linuxwin/cglmtex.cpp \
    ../togl/linuxwin/dx9asmtogl2.cpp \
    ../togl/linuxwin/dxabstract.cpp \
    ../togl/linuxwin/glentrypoints.cpp \
    ../togl/linuxwin/glmgr.cpp \
    ../togl/linuxwin/glmgrbasics.cpp \


LIBFILES = \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/tier2_linux.a \


LIBFILENAMES = \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/tier2_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cglmbuffer.P: ../togl/linuxwin/cglmbuffer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cglmbuffer.P


$(OBJ_DIR)/cglmbuffer.o : ../togl/linuxwin/cglmbuffer.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cglmfbo.P: ../togl/linuxwin/cglmfbo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cglmfbo.P


$(OBJ_DIR)/cglmfbo.o : ../togl/linuxwin/cglmfbo.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cglmprogram.P: ../togl/linuxwin/cglmprogram.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cglmprogram.P


$(OBJ_DIR)/cglmprogram.o : ../togl/linuxwin/cglmprogram.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cglmquery.P: ../togl/linuxwin/cglmquery.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cglmquery.P


$(OBJ_DIR)/cglmquery.o : ../togl/linuxwin/cglmquery.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cglmtex.P: ../togl/linuxwin/cglmtex.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cglmtex.P


$(OBJ_DIR)/cglmtex.o : ../togl/linuxwin/cglmtex.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dx9asmtogl2.P: ../togl/linuxwin/dx9asmtogl2.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dx9asmtogl2.P


$(OBJ_DIR)/dx9asmtogl2.o : ../togl/linuxwin/dx9asmtogl2.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dxabstract.P: ../togl/linuxwin/dxabstract.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dxabstract.P


$(OBJ_DIR)/dxabstract.o : ../togl/linuxwin/dxabstract.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/glentrypoints.P: ../togl/linuxwin/glentrypoints.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/glentrypoints.P


$(OBJ_DIR)/glentrypoints.o : ../togl/linuxwin/glentrypoints.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/glmgr.P: ../togl/linuxwin/glmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/glmgr.P


$(OBJ_DIR)/glmgr.o : ../togl/linuxwin/glmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/glmgrbasics.P: ../togl/linuxwin/glmgrbasics.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/glmgrbasics.P


$(OBJ_DIR)/glmgrbasics.o : ../togl/linuxwin/glmgrbasics.cpp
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
DEFINES= -DUSE_SDL -DGL -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=togl -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DTOGL_DLL_EXPORT -DPROTECTED_THINGS_ENABLE -Dstrncpy=use_Q_strncpy_instead -D_snprintf=use_Q_snprintf_instead -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 ../  ../thirdparty/SDL2 /usr/include/SDL2 
CONFTYPE=dll
IMPORTLIBRARY=../lib/public/linux64/libtogl_linux.so
GAMEOUTPUTFILE=../../game/bin/libtogl_linux.so
OUTPUTFILE=$(OBJ_DIR)/togl_linux.so



CPPFILES= \
    ../public/tier0/memoverride.cpp \
    ../togl/linuxwin/cglmbuffer.cpp \
    ../togl/linuxwin/cglmfbo.cpp \
    ../togl/linuxwin/cglmprogram.cpp \
    ../togl/linuxwin/cglmquery.cpp \
    ../togl/linuxwin/cglmtex.cpp \
    ../togl/linuxwin/dx9asmtogl2.cpp \
    ../togl/linuxwin/dxabstract.cpp \
    ../togl/linuxwin/glentrypoints.cpp \
    ../togl/linuxwin/glmgr.cpp \
    ../togl/linuxwin/glmgrbasics.cpp \


LIBFILES = \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/tier2_linux.a \


LIBFILENAMES = \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/tier2_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cglmbuffer.P: ../togl/linuxwin/cglmbuffer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cglmbuffer.P


$(OBJ_DIR)/cglmbuffer.o : ../togl/linuxwin/cglmbuffer.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cglmfbo.P: ../togl/linuxwin/cglmfbo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cglmfbo.P


$(OBJ_DIR)/cglmfbo.o : ../togl/linuxwin/cglmfbo.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cglmprogram.P: ../togl/linuxwin/cglmprogram.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cglmprogram.P


$(OBJ_DIR)/cglmprogram.o : ../togl/linuxwin/cglmprogram.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cglmquery.P: ../togl/linuxwin/cglmquery.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cglmquery.P


$(OBJ_DIR)/cglmquery.o : ../togl/linuxwin/cglmquery.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cglmtex.P: ../togl/linuxwin/cglmtex.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cglmtex.P


$(OBJ_DIR)/cglmtex.o : ../togl/linuxwin/cglmtex.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dx9asmtogl2.P: ../togl/linuxwin/dx9asmtogl2.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dx9asmtogl2.P


$(OBJ_DIR)/dx9asmtogl2.o : ../togl/linuxwin/dx9asmtogl2.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dxabstract.P: ../togl/linuxwin/dxabstract.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dxabstract.P


$(OBJ_DIR)/dxabstract.o : ../togl/linuxwin/dxabstract.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/glentrypoints.P: ../togl/linuxwin/glentrypoints.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/glentrypoints.P


$(OBJ_DIR)/glentrypoints.o : ../togl/linuxwin/glentrypoints.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/glmgr.P: ../togl/linuxwin/glmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/glmgr.P


$(OBJ_DIR)/glmgr.o : ../togl/linuxwin/glmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/glmgrbasics.P: ../togl/linuxwin/glmgrbasics.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/glmgrbasics.P


$(OBJ_DIR)/glmgrbasics.o : ../togl/linuxwin/glmgrbasics.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



