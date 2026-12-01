NAME=appframework
SRCROOT=..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\game\bin;%path% if exist ..\devtools\bin\vpc.exe ..\devtools\bin\vpc.exe -crcstring __ -crc appframework.vpc e6602772 -crc ../vpc_scripts/source_lib_base.vpc 6d0d03ce -crc ../vpc_scripts/source_lib_posix_base.vpc e7def75d -crc ../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_video_base.vpc 03ef5f3e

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
GCC_ExtraLinkerFlags=-L../thirdparty/sdl/build/.libs
SymbolVisibility=hidden
OptimizerLevel=-gdwarf-2 -g2 $(OptimizerLevel_CompilerSpecific)
SystemLibraries=SDL2
DEFINES= -DUSE_SDL -DGL -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=appframework -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 ../thirdparty/SDL2 /usr/include/SDL2 
CONFTYPE=lib
OUTPUTFILE=../lib/public/appframework_linux.a



CPPFILES= \
    ../public/filesystem_init.cpp \
    appsystemgroup.cpp \
    posixapp.cpp \
    sdlmgr.cpp \


LIBFILES = \


LIBFILENAMES = \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/filesystem_init.P: ../public/filesystem_init.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_init.P


$(OBJ_DIR)/filesystem_init.o : ../public/filesystem_init.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/appsystemgroup.P: appsystemgroup.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/appsystemgroup.P


$(OBJ_DIR)/appsystemgroup.o : appsystemgroup.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/posixapp.P: posixapp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/posixapp.P


$(OBJ_DIR)/posixapp.o : posixapp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sdlmgr.P: sdlmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sdlmgr.P


$(OBJ_DIR)/sdlmgr.o : sdlmgr.cpp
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
GCC_ExtraLinkerFlags=-L../thirdparty/sdl/build/.libs
SymbolVisibility=hidden
OptimizerLevel=-gdwarf-2 -g2 $(OptimizerLevel_CompilerSpecific)
SystemLibraries=SDL2
DEFINES= -DUSE_SDL -DGL -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=appframework -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 ../thirdparty/SDL2 /usr/include/SDL2 
CONFTYPE=lib
OUTPUTFILE=../lib/public/appframework_linux.a



CPPFILES= \
    ../public/filesystem_init.cpp \
    appsystemgroup.cpp \
    posixapp.cpp \
    sdlmgr.cpp \


LIBFILES = \


LIBFILENAMES = \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/filesystem_init.P: ../public/filesystem_init.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_init.P


$(OBJ_DIR)/filesystem_init.o : ../public/filesystem_init.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/appsystemgroup.P: appsystemgroup.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/appsystemgroup.P


$(OBJ_DIR)/appsystemgroup.o : appsystemgroup.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/posixapp.P: posixapp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/posixapp.P


$(OBJ_DIR)/posixapp.o : posixapp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sdlmgr.P: sdlmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sdlmgr.P


$(OBJ_DIR)/sdlmgr.o : sdlmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



