NAME=inputsystem
SRCROOT=..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\game\bin;%path% if exist ..\devtools\bin\vpc.exe ..\devtools\bin\vpc.exe -crcstring __ -crc inputsystem.vpc 12db5c57 -crc ../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_video_base.vpc 03ef5f3e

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
SystemLibraries=-L../lib/public/linux32 -lSDL2
DEFINES= -DUSE_SDL -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=inputsystem -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DNO_STRING_T -DVERSION_SAFE_STEAM_API_INTERFACES -DPROTECTED_THINGS_ENABLE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1  ../thirdparty/SDL2 /usr/include/SDL2 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/inputsystem_linux.so
OUTPUTFILE=$(OBJ_DIR)/inputsystem_linux.so



CPPFILES= \
    ../public/tier0/memoverride.cpp \
    inputstacksystem.cpp \
    inputsystem.cpp \
    joystick_linux.cpp \
    key_translation.cpp \
    steamcontroller.cpp \


LIBFILES = \
    -L../lib/public -lsteam_api_linux \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \


LIBFILENAMES = \
    ../lib/public/libsteam_api_linux.so \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/inputstacksystem.P: inputstacksystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/inputstacksystem.P


$(OBJ_DIR)/inputstacksystem.o : inputstacksystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/inputsystem.P: inputsystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/inputsystem.P


$(OBJ_DIR)/inputsystem.o : inputsystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/joystick_linux.P: joystick_linux.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/joystick_linux.P


$(OBJ_DIR)/joystick_linux.o : joystick_linux.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/key_translation.P: key_translation.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/key_translation.P


$(OBJ_DIR)/key_translation.o : key_translation.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/steamcontroller.P: steamcontroller.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/steamcontroller.P


$(OBJ_DIR)/steamcontroller.o : steamcontroller.cpp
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
SystemLibraries=-L../lib/public/linux32 -lSDL2
DEFINES= -DUSE_SDL -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=inputsystem -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DNO_STRING_T -DVERSION_SAFE_STEAM_API_INTERFACES -DPROTECTED_THINGS_ENABLE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1  ../thirdparty/SDL2 /usr/include/SDL2 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/inputsystem_linux.so
OUTPUTFILE=$(OBJ_DIR)/inputsystem_linux.so



CPPFILES= \
    ../public/tier0/memoverride.cpp \
    inputstacksystem.cpp \
    inputsystem.cpp \
    joystick_linux.cpp \
    key_translation.cpp \
    steamcontroller.cpp \


LIBFILES = \
    -L../lib/public -lsteam_api_linux \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \


LIBFILENAMES = \
    ../lib/public/libsteam_api_linux.so \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/tier2_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/inputstacksystem.P: inputstacksystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/inputstacksystem.P


$(OBJ_DIR)/inputstacksystem.o : inputstacksystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/inputsystem.P: inputsystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/inputsystem.P


$(OBJ_DIR)/inputsystem.o : inputsystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/joystick_linux.P: joystick_linux.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/joystick_linux.P


$(OBJ_DIR)/joystick_linux.o : joystick_linux.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/key_translation.P: key_translation.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/key_translation.P


$(OBJ_DIR)/key_translation.o : key_translation.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/steamcontroller.P: steamcontroller.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/steamcontroller.P


$(OBJ_DIR)/steamcontroller.o : steamcontroller.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



