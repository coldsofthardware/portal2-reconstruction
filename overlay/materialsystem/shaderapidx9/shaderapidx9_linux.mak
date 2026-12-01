NAME=shaderapidx9
SRCROOT=../..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\..\game\bin;%path% if exist ..\..\devtools\bin\vpc.exe ..\..\devtools\bin\vpc.exe -crcstring __ -crc shaderapidx9.vpc e7318185 -crc ../../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/source_video_base.vpc 03ef5f3e -crc shaderapidx9_inc.vpc 9eb7b06f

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
SystemLibraries=-L../../game/bin -ltogl_linux -lGL -lSDL2
DEFINES= -DUSE_SDL -DGL -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=shaderapidx9 -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DSHADERAPIDX9 -DSHADER_DLL_EXPORT -DPROTECTED_THINGS_ENABLE -Dstrncpy=use_Q_strncpy_instead -D_snprintf=use_Q_snprintf_instead -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../thirdparty/SDL2 /usr/include/SDL2 ../../common ../../public ../../public/tier0 ../../public/tier1 ../  /usr/include/x86_64-linux-gnu 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../../game/bin/shaderapidx9_linux.so
OUTPUTFILE=$(OBJ_DIR)/shaderapidx9_linux.so



CPPFILES= \
    ../../public/filesystem_helpers.cpp \
    ../../public/tier0/memoverride.cpp \
    ./cmatrixstack.cpp \
    ./colorformatdx8.cpp \
    ./cvballoctracker.cpp \
    ./d3d_async.cpp \
    ./hardwareconfig.cpp \
    ./meshbase.cpp \
    ./meshdx8.cpp \
    ./shaderapibase.cpp \
    ./shaderapidx8.cpp \
    ./shaderdevicebase.cpp \
    ./shaderdevicedx8.cpp \
    ./shadershadowdx8.cpp \
    ./texturedx8.cpp \
    ./transitiontable.cpp \
    ./vertexdecl.cpp \
    ./vertexshaderdx8.cpp \
    ./winutils.cpp \


LIBFILES = \
    ../../lib/common/linux64/bzip2_linux.a \
    ../../lib/public/bitmap_linux.a \
    ../../lib/public/linux64/interfaces_linux.a \
    -L../../lib/public/linux64 -ltier0_linux \
    -L../../lib/public/linux64 -lvstdlib_linux \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/videocfg_linux.a \
    ../../lib/public/vtf_linux.a \


LIBFILENAMES = \
    ../../lib/common/linux64/bzip2_linux.a \
    ../../lib/public/bitmap_linux.a \
    ../../lib/public/linux64/interfaces_linux.a \
    ../../lib/public/linux64/libtier0_linux.so \
    ../../lib/public/linux64/libvstdlib_linux.so \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/videocfg_linux.a \
    ../../lib/public/vtf_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/filesystem_helpers.P: ../../public/filesystem_helpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_helpers.P


$(OBJ_DIR)/filesystem_helpers.o : ../../public/filesystem_helpers.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmatrixstack.P: ./cmatrixstack.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmatrixstack.P


$(OBJ_DIR)/cmatrixstack.o : ./cmatrixstack.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/colorformatdx8.P: ./colorformatdx8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/colorformatdx8.P


$(OBJ_DIR)/colorformatdx8.o : ./colorformatdx8.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cvballoctracker.P: ./cvballoctracker.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cvballoctracker.P


$(OBJ_DIR)/cvballoctracker.o : ./cvballoctracker.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/d3d_async.P: ./d3d_async.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/d3d_async.P


$(OBJ_DIR)/d3d_async.o : ./d3d_async.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hardwareconfig.P: ./hardwareconfig.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hardwareconfig.P


$(OBJ_DIR)/hardwareconfig.o : ./hardwareconfig.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/meshbase.P: ./meshbase.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/meshbase.P


$(OBJ_DIR)/meshbase.o : ./meshbase.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/meshdx8.P: ./meshdx8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/meshdx8.P


$(OBJ_DIR)/meshdx8.o : ./meshdx8.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shaderapibase.P: ./shaderapibase.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shaderapibase.P


$(OBJ_DIR)/shaderapibase.o : ./shaderapibase.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shaderapidx8.P: ./shaderapidx8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shaderapidx8.P


$(OBJ_DIR)/shaderapidx8.o : ./shaderapidx8.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shaderdevicebase.P: ./shaderdevicebase.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shaderdevicebase.P


$(OBJ_DIR)/shaderdevicebase.o : ./shaderdevicebase.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shaderdevicedx8.P: ./shaderdevicedx8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shaderdevicedx8.P


$(OBJ_DIR)/shaderdevicedx8.o : ./shaderdevicedx8.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shadershadowdx8.P: ./shadershadowdx8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shadershadowdx8.P


$(OBJ_DIR)/shadershadowdx8.o : ./shadershadowdx8.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/texturedx8.P: ./texturedx8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/texturedx8.P


$(OBJ_DIR)/texturedx8.o : ./texturedx8.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/transitiontable.P: ./transitiontable.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/transitiontable.P


$(OBJ_DIR)/transitiontable.o : ./transitiontable.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vertexdecl.P: ./vertexdecl.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vertexdecl.P


$(OBJ_DIR)/vertexdecl.o : ./vertexdecl.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vertexshaderdx8.P: ./vertexshaderdx8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vertexshaderdx8.P


$(OBJ_DIR)/vertexshaderdx8.o : ./vertexshaderdx8.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/winutils.P: ./winutils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/winutils.P


$(OBJ_DIR)/winutils.o : ./winutils.cpp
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
SystemLibraries=-L../../game/bin -ltogl_linux -lGL -lSDL2
DEFINES= -DUSE_SDL -DGL -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=shaderapidx9 -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DSHADERAPIDX9 -DSHADER_DLL_EXPORT -DPROTECTED_THINGS_ENABLE -Dstrncpy=use_Q_strncpy_instead -D_snprintf=use_Q_snprintf_instead -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../thirdparty/SDL2 /usr/include/SDL2 ../../common ../../public ../../public/tier0 ../../public/tier1 ../  /usr/include/x86_64-linux-gnu 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../../game/bin/shaderapidx9_linux.so
OUTPUTFILE=$(OBJ_DIR)/shaderapidx9_linux.so



CPPFILES= \
    ../../public/filesystem_helpers.cpp \
    ../../public/tier0/memoverride.cpp \
    ./cmatrixstack.cpp \
    ./colorformatdx8.cpp \
    ./cvballoctracker.cpp \
    ./d3d_async.cpp \
    ./hardwareconfig.cpp \
    ./meshbase.cpp \
    ./meshdx8.cpp \
    ./shaderapibase.cpp \
    ./shaderapidx8.cpp \
    ./shaderdevicebase.cpp \
    ./shaderdevicedx8.cpp \
    ./shadershadowdx8.cpp \
    ./texturedx8.cpp \
    ./transitiontable.cpp \
    ./vertexdecl.cpp \
    ./vertexshaderdx8.cpp \
    ./winutils.cpp \


LIBFILES = \
    ../../lib/common/linux64/bzip2_linux.a \
    ../../lib/public/bitmap_linux.a \
    ../../lib/public/linux64/interfaces_linux.a \
    -L../../lib/public/linux64 -ltier0_linux \
    -L../../lib/public/linux64 -lvstdlib_linux \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/videocfg_linux.a \
    ../../lib/public/vtf_linux.a \


LIBFILENAMES = \
    ../../lib/common/linux64/bzip2_linux.a \
    ../../lib/public/bitmap_linux.a \
    ../../lib/public/linux64/interfaces_linux.a \
    ../../lib/public/linux64/libtier0_linux.so \
    ../../lib/public/linux64/libvstdlib_linux.so \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/tier2_linux.a \
    ../../lib/public/videocfg_linux.a \
    ../../lib/public/vtf_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/filesystem_helpers.P: ../../public/filesystem_helpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_helpers.P


$(OBJ_DIR)/filesystem_helpers.o : ../../public/filesystem_helpers.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmatrixstack.P: ./cmatrixstack.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmatrixstack.P


$(OBJ_DIR)/cmatrixstack.o : ./cmatrixstack.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/colorformatdx8.P: ./colorformatdx8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/colorformatdx8.P


$(OBJ_DIR)/colorformatdx8.o : ./colorformatdx8.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cvballoctracker.P: ./cvballoctracker.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cvballoctracker.P


$(OBJ_DIR)/cvballoctracker.o : ./cvballoctracker.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/d3d_async.P: ./d3d_async.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/d3d_async.P


$(OBJ_DIR)/d3d_async.o : ./d3d_async.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hardwareconfig.P: ./hardwareconfig.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hardwareconfig.P


$(OBJ_DIR)/hardwareconfig.o : ./hardwareconfig.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/meshbase.P: ./meshbase.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/meshbase.P


$(OBJ_DIR)/meshbase.o : ./meshbase.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/meshdx8.P: ./meshdx8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/meshdx8.P


$(OBJ_DIR)/meshdx8.o : ./meshdx8.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shaderapibase.P: ./shaderapibase.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shaderapibase.P


$(OBJ_DIR)/shaderapibase.o : ./shaderapibase.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shaderapidx8.P: ./shaderapidx8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shaderapidx8.P


$(OBJ_DIR)/shaderapidx8.o : ./shaderapidx8.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shaderdevicebase.P: ./shaderdevicebase.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shaderdevicebase.P


$(OBJ_DIR)/shaderdevicebase.o : ./shaderdevicebase.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shaderdevicedx8.P: ./shaderdevicedx8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shaderdevicedx8.P


$(OBJ_DIR)/shaderdevicedx8.o : ./shaderdevicedx8.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shadershadowdx8.P: ./shadershadowdx8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shadershadowdx8.P


$(OBJ_DIR)/shadershadowdx8.o : ./shadershadowdx8.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/texturedx8.P: ./texturedx8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/texturedx8.P


$(OBJ_DIR)/texturedx8.o : ./texturedx8.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/transitiontable.P: ./transitiontable.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/transitiontable.P


$(OBJ_DIR)/transitiontable.o : ./transitiontable.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vertexdecl.P: ./vertexdecl.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vertexdecl.P


$(OBJ_DIR)/vertexdecl.o : ./vertexdecl.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vertexshaderdx8.P: ./vertexshaderdx8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vertexshaderdx8.P


$(OBJ_DIR)/vertexshaderdx8.o : ./vertexshaderdx8.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/winutils.P: ./winutils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/winutils.P


$(OBJ_DIR)/winutils.o : ./winutils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



