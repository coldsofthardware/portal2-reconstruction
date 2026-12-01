NAME=vscript
SRCROOT=..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\game\bin;%path% if exist ..\devtools\bin\vpc.exe ..\devtools\bin\vpc.exe -crcstring __ -crc vscript.vpc 364bab48 -crc ../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_video_base.vpc 03ef5f3e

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
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vscript -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DVSCRIPT_DLL_EXPORT -DLUA_MOD_CASE_INSENSITIVE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 ./languages/squirrel/include ./languages/squirrel/sqplus ./languages/lua/lua-5.1.4/src 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/vscript_linux.so
OUTPUTFILE=$(OBJ_DIR)/vscript_linux.so



CPPFILES= \
    ../public/tier0/memoverride.cpp \
    ./languages/lua/lua-5.1.4/src/lapi.c \
    ./languages/lua/lua-5.1.4/src/lauxlib.c \
    ./languages/lua/lua-5.1.4/src/lbaselib.c \
    ./languages/lua/lua-5.1.4/src/lcode.c \
    ./languages/lua/lua-5.1.4/src/ldblib.c \
    ./languages/lua/lua-5.1.4/src/ldebug.c \
    ./languages/lua/lua-5.1.4/src/ldo.c \
    ./languages/lua/lua-5.1.4/src/ldump.c \
    ./languages/lua/lua-5.1.4/src/lfunc.c \
    ./languages/lua/lua-5.1.4/src/lgc.c \
    ./languages/lua/lua-5.1.4/src/linit.c \
    ./languages/lua/lua-5.1.4/src/liolib.c \
    ./languages/lua/lua-5.1.4/src/llex.c \
    ./languages/lua/lua-5.1.4/src/lmathlib.c \
    ./languages/lua/lua-5.1.4/src/lmem.c \
    ./languages/lua/lua-5.1.4/src/loadlib.c \
    ./languages/lua/lua-5.1.4/src/lobject.c \
    ./languages/lua/lua-5.1.4/src/lopcodes.c \
    ./languages/lua/lua-5.1.4/src/loslib.c \
    ./languages/lua/lua-5.1.4/src/lparser.c \
    ./languages/lua/lua-5.1.4/src/lstate.c \
    ./languages/lua/lua-5.1.4/src/lstring.c \
    ./languages/lua/lua-5.1.4/src/lstrlib.c \
    ./languages/lua/lua-5.1.4/src/ltable.c \
    ./languages/lua/lua-5.1.4/src/ltablib.c \
    ./languages/lua/lua-5.1.4/src/ltm.c \
    ./languages/lua/lua-5.1.4/src/lundump.c \
    ./languages/lua/lua-5.1.4/src/lvm.c \
    ./languages/lua/lua-5.1.4/src/lzio.c \
    ./languages/lua/lua-5.1.4/src/print.c \
    ./languages/lua/vlua/vec3.cpp \
    ./languages/lua/vlua/vlua.cpp \
    ./languages/squirrel/sqdbg/sqdbgserver.cpp \
    ./languages/squirrel/sqdbg/sqrdbg.cpp \
    ./languages/squirrel/sqplus/SqPlus.cpp \
    ./languages/squirrel/sqplus/SquirrelBindingsUtils.cpp \
    ./languages/squirrel/sqplus/SquirrelObject.cpp \
    ./languages/squirrel/sqplus/SquirrelVM.cpp \
    ./languages/squirrel/sqstdlib/sqstdaux.cpp \
    ./languages/squirrel/sqstdlib/sqstdblob.cpp \
    ./languages/squirrel/sqstdlib/sqstdmath.cpp \
    ./languages/squirrel/sqstdlib/sqstdrex.cpp \
    ./languages/squirrel/sqstdlib/sqstdstream.cpp \
    ./languages/squirrel/sqstdlib/sqstdstring.cpp \
    ./languages/squirrel/squirrel/sqapi.cpp \
    ./languages/squirrel/squirrel/sqbaselib.cpp \
    ./languages/squirrel/squirrel/sqclass.cpp \
    ./languages/squirrel/squirrel/sqcompiler.cpp \
    ./languages/squirrel/squirrel/sqdebug.cpp \
    ./languages/squirrel/squirrel/sqfuncstate.cpp \
    ./languages/squirrel/squirrel/sqlexer.cpp \
    ./languages/squirrel/squirrel/sqmem.cpp \
    ./languages/squirrel/squirrel/sqobject.cpp \
    ./languages/squirrel/squirrel/sqstate.cpp \
    ./languages/squirrel/squirrel/sqtable.cpp \
    ./languages/squirrel/squirrel/sqvm.cpp \
    ./languages/squirrel/vsquirrel/vsquirrel.cpp \
    vscript.cpp \


LIBFILES = \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \


LIBFILENAMES = \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lapi.P: ./languages/lua/lua-5.1.4/src/lapi.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lapi.P


$(OBJ_DIR)/lapi.o : ./languages/lua/lua-5.1.4/src/lapi.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lauxlib.P: ./languages/lua/lua-5.1.4/src/lauxlib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lauxlib.P


$(OBJ_DIR)/lauxlib.o : ./languages/lua/lua-5.1.4/src/lauxlib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lbaselib.P: ./languages/lua/lua-5.1.4/src/lbaselib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lbaselib.P


$(OBJ_DIR)/lbaselib.o : ./languages/lua/lua-5.1.4/src/lbaselib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lcode.P: ./languages/lua/lua-5.1.4/src/lcode.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lcode.P


$(OBJ_DIR)/lcode.o : ./languages/lua/lua-5.1.4/src/lcode.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ldblib.P: ./languages/lua/lua-5.1.4/src/ldblib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ldblib.P


$(OBJ_DIR)/ldblib.o : ./languages/lua/lua-5.1.4/src/ldblib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ldebug.P: ./languages/lua/lua-5.1.4/src/ldebug.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ldebug.P


$(OBJ_DIR)/ldebug.o : ./languages/lua/lua-5.1.4/src/ldebug.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ldo.P: ./languages/lua/lua-5.1.4/src/ldo.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ldo.P


$(OBJ_DIR)/ldo.o : ./languages/lua/lua-5.1.4/src/ldo.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ldump.P: ./languages/lua/lua-5.1.4/src/ldump.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ldump.P


$(OBJ_DIR)/ldump.o : ./languages/lua/lua-5.1.4/src/ldump.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lfunc.P: ./languages/lua/lua-5.1.4/src/lfunc.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lfunc.P


$(OBJ_DIR)/lfunc.o : ./languages/lua/lua-5.1.4/src/lfunc.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lgc.P: ./languages/lua/lua-5.1.4/src/lgc.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lgc.P


$(OBJ_DIR)/lgc.o : ./languages/lua/lua-5.1.4/src/lgc.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/linit.P: ./languages/lua/lua-5.1.4/src/linit.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/linit.P


$(OBJ_DIR)/linit.o : ./languages/lua/lua-5.1.4/src/linit.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/liolib.P: ./languages/lua/lua-5.1.4/src/liolib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/liolib.P


$(OBJ_DIR)/liolib.o : ./languages/lua/lua-5.1.4/src/liolib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/llex.P: ./languages/lua/lua-5.1.4/src/llex.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/llex.P


$(OBJ_DIR)/llex.o : ./languages/lua/lua-5.1.4/src/llex.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lmathlib.P: ./languages/lua/lua-5.1.4/src/lmathlib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lmathlib.P


$(OBJ_DIR)/lmathlib.o : ./languages/lua/lua-5.1.4/src/lmathlib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lmem.P: ./languages/lua/lua-5.1.4/src/lmem.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lmem.P


$(OBJ_DIR)/lmem.o : ./languages/lua/lua-5.1.4/src/lmem.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/loadlib.P: ./languages/lua/lua-5.1.4/src/loadlib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/loadlib.P


$(OBJ_DIR)/loadlib.o : ./languages/lua/lua-5.1.4/src/loadlib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lobject.P: ./languages/lua/lua-5.1.4/src/lobject.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lobject.P


$(OBJ_DIR)/lobject.o : ./languages/lua/lua-5.1.4/src/lobject.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lopcodes.P: ./languages/lua/lua-5.1.4/src/lopcodes.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lopcodes.P


$(OBJ_DIR)/lopcodes.o : ./languages/lua/lua-5.1.4/src/lopcodes.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/loslib.P: ./languages/lua/lua-5.1.4/src/loslib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/loslib.P


$(OBJ_DIR)/loslib.o : ./languages/lua/lua-5.1.4/src/loslib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lparser.P: ./languages/lua/lua-5.1.4/src/lparser.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lparser.P


$(OBJ_DIR)/lparser.o : ./languages/lua/lua-5.1.4/src/lparser.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lstate.P: ./languages/lua/lua-5.1.4/src/lstate.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lstate.P


$(OBJ_DIR)/lstate.o : ./languages/lua/lua-5.1.4/src/lstate.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lstring.P: ./languages/lua/lua-5.1.4/src/lstring.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lstring.P


$(OBJ_DIR)/lstring.o : ./languages/lua/lua-5.1.4/src/lstring.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lstrlib.P: ./languages/lua/lua-5.1.4/src/lstrlib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lstrlib.P


$(OBJ_DIR)/lstrlib.o : ./languages/lua/lua-5.1.4/src/lstrlib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ltable.P: ./languages/lua/lua-5.1.4/src/ltable.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ltable.P


$(OBJ_DIR)/ltable.o : ./languages/lua/lua-5.1.4/src/ltable.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ltablib.P: ./languages/lua/lua-5.1.4/src/ltablib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ltablib.P


$(OBJ_DIR)/ltablib.o : ./languages/lua/lua-5.1.4/src/ltablib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ltm.P: ./languages/lua/lua-5.1.4/src/ltm.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ltm.P


$(OBJ_DIR)/ltm.o : ./languages/lua/lua-5.1.4/src/ltm.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lundump.P: ./languages/lua/lua-5.1.4/src/lundump.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lundump.P


$(OBJ_DIR)/lundump.o : ./languages/lua/lua-5.1.4/src/lundump.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lvm.P: ./languages/lua/lua-5.1.4/src/lvm.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lvm.P


$(OBJ_DIR)/lvm.o : ./languages/lua/lua-5.1.4/src/lvm.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lzio.P: ./languages/lua/lua-5.1.4/src/lzio.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lzio.P


$(OBJ_DIR)/lzio.o : ./languages/lua/lua-5.1.4/src/lzio.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/print.P: ./languages/lua/lua-5.1.4/src/print.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/print.P


$(OBJ_DIR)/print.o : ./languages/lua/lua-5.1.4/src/print.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vec3.P: ./languages/lua/vlua/vec3.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vec3.P


$(OBJ_DIR)/vec3.o : ./languages/lua/vlua/vec3.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vlua.P: ./languages/lua/vlua/vlua.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vlua.P


$(OBJ_DIR)/vlua.o : ./languages/lua/vlua/vlua.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqdbgserver.P: ./languages/squirrel/sqdbg/sqdbgserver.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqdbgserver.P


$(OBJ_DIR)/sqdbgserver.o : ./languages/squirrel/sqdbg/sqdbgserver.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqrdbg.P: ./languages/squirrel/sqdbg/sqrdbg.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqrdbg.P


$(OBJ_DIR)/sqrdbg.o : ./languages/squirrel/sqdbg/sqrdbg.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/SqPlus.P: ./languages/squirrel/sqplus/SqPlus.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/SqPlus.P


$(OBJ_DIR)/SqPlus.o : ./languages/squirrel/sqplus/SqPlus.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/SquirrelBindingsUtils.P: ./languages/squirrel/sqplus/SquirrelBindingsUtils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/SquirrelBindingsUtils.P


$(OBJ_DIR)/SquirrelBindingsUtils.o : ./languages/squirrel/sqplus/SquirrelBindingsUtils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/SquirrelObject.P: ./languages/squirrel/sqplus/SquirrelObject.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/SquirrelObject.P


$(OBJ_DIR)/SquirrelObject.o : ./languages/squirrel/sqplus/SquirrelObject.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/SquirrelVM.P: ./languages/squirrel/sqplus/SquirrelVM.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/SquirrelVM.P


$(OBJ_DIR)/SquirrelVM.o : ./languages/squirrel/sqplus/SquirrelVM.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqstdaux.P: ./languages/squirrel/sqstdlib/sqstdaux.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqstdaux.P


$(OBJ_DIR)/sqstdaux.o : ./languages/squirrel/sqstdlib/sqstdaux.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqstdblob.P: ./languages/squirrel/sqstdlib/sqstdblob.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqstdblob.P


$(OBJ_DIR)/sqstdblob.o : ./languages/squirrel/sqstdlib/sqstdblob.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqstdmath.P: ./languages/squirrel/sqstdlib/sqstdmath.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqstdmath.P


$(OBJ_DIR)/sqstdmath.o : ./languages/squirrel/sqstdlib/sqstdmath.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqstdrex.P: ./languages/squirrel/sqstdlib/sqstdrex.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqstdrex.P


$(OBJ_DIR)/sqstdrex.o : ./languages/squirrel/sqstdlib/sqstdrex.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqstdstream.P: ./languages/squirrel/sqstdlib/sqstdstream.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqstdstream.P


$(OBJ_DIR)/sqstdstream.o : ./languages/squirrel/sqstdlib/sqstdstream.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqstdstring.P: ./languages/squirrel/sqstdlib/sqstdstring.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqstdstring.P


$(OBJ_DIR)/sqstdstring.o : ./languages/squirrel/sqstdlib/sqstdstring.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqapi.P: ./languages/squirrel/squirrel/sqapi.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqapi.P


$(OBJ_DIR)/sqapi.o : ./languages/squirrel/squirrel/sqapi.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqbaselib.P: ./languages/squirrel/squirrel/sqbaselib.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqbaselib.P


$(OBJ_DIR)/sqbaselib.o : ./languages/squirrel/squirrel/sqbaselib.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqclass.P: ./languages/squirrel/squirrel/sqclass.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqclass.P


$(OBJ_DIR)/sqclass.o : ./languages/squirrel/squirrel/sqclass.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqcompiler.P: ./languages/squirrel/squirrel/sqcompiler.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqcompiler.P


$(OBJ_DIR)/sqcompiler.o : ./languages/squirrel/squirrel/sqcompiler.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqdebug.P: ./languages/squirrel/squirrel/sqdebug.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqdebug.P


$(OBJ_DIR)/sqdebug.o : ./languages/squirrel/squirrel/sqdebug.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqfuncstate.P: ./languages/squirrel/squirrel/sqfuncstate.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqfuncstate.P


$(OBJ_DIR)/sqfuncstate.o : ./languages/squirrel/squirrel/sqfuncstate.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqlexer.P: ./languages/squirrel/squirrel/sqlexer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqlexer.P


$(OBJ_DIR)/sqlexer.o : ./languages/squirrel/squirrel/sqlexer.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqmem.P: ./languages/squirrel/squirrel/sqmem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqmem.P


$(OBJ_DIR)/sqmem.o : ./languages/squirrel/squirrel/sqmem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqobject.P: ./languages/squirrel/squirrel/sqobject.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqobject.P


$(OBJ_DIR)/sqobject.o : ./languages/squirrel/squirrel/sqobject.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqstate.P: ./languages/squirrel/squirrel/sqstate.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqstate.P


$(OBJ_DIR)/sqstate.o : ./languages/squirrel/squirrel/sqstate.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqtable.P: ./languages/squirrel/squirrel/sqtable.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqtable.P


$(OBJ_DIR)/sqtable.o : ./languages/squirrel/squirrel/sqtable.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqvm.P: ./languages/squirrel/squirrel/sqvm.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqvm.P


$(OBJ_DIR)/sqvm.o : ./languages/squirrel/squirrel/sqvm.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)
./languages/squirrel/vsquirrel/init_nut.h : ./languages/squirrel/vsquirrel/init.nut
	perl ../devtools/bin/texttoarray.pl ./languages/squirrel/vsquirrel/init.nut g_Script_init> ./languages/squirrel/vsquirrel/init_nut.h


$(OBJ_DIR)/vsquirrel.P: ./languages/squirrel/vsquirrel/vsquirrel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vsquirrel.P


$(OBJ_DIR)/vsquirrel.o : ./languages/squirrel/vsquirrel/vsquirrel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vscript.P: vscript.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vscript.P


$(OBJ_DIR)/vscript.o : vscript.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \
	./languages/squirrel/vsquirrel/init_nut.h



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
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=vscript -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DVSCRIPT_DLL_EXPORT -DLUA_MOD_CASE_INSENSITIVE -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 ./languages/squirrel/include ./languages/squirrel/sqplus ./languages/lua/lua-5.1.4/src 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/vscript_linux.so
OUTPUTFILE=$(OBJ_DIR)/vscript_linux.so



CPPFILES= \
    ../public/tier0/memoverride.cpp \
    ./languages/lua/lua-5.1.4/src/lapi.c \
    ./languages/lua/lua-5.1.4/src/lauxlib.c \
    ./languages/lua/lua-5.1.4/src/lbaselib.c \
    ./languages/lua/lua-5.1.4/src/lcode.c \
    ./languages/lua/lua-5.1.4/src/ldblib.c \
    ./languages/lua/lua-5.1.4/src/ldebug.c \
    ./languages/lua/lua-5.1.4/src/ldo.c \
    ./languages/lua/lua-5.1.4/src/ldump.c \
    ./languages/lua/lua-5.1.4/src/lfunc.c \
    ./languages/lua/lua-5.1.4/src/lgc.c \
    ./languages/lua/lua-5.1.4/src/linit.c \
    ./languages/lua/lua-5.1.4/src/liolib.c \
    ./languages/lua/lua-5.1.4/src/llex.c \
    ./languages/lua/lua-5.1.4/src/lmathlib.c \
    ./languages/lua/lua-5.1.4/src/lmem.c \
    ./languages/lua/lua-5.1.4/src/loadlib.c \
    ./languages/lua/lua-5.1.4/src/lobject.c \
    ./languages/lua/lua-5.1.4/src/lopcodes.c \
    ./languages/lua/lua-5.1.4/src/loslib.c \
    ./languages/lua/lua-5.1.4/src/lparser.c \
    ./languages/lua/lua-5.1.4/src/lstate.c \
    ./languages/lua/lua-5.1.4/src/lstring.c \
    ./languages/lua/lua-5.1.4/src/lstrlib.c \
    ./languages/lua/lua-5.1.4/src/ltable.c \
    ./languages/lua/lua-5.1.4/src/ltablib.c \
    ./languages/lua/lua-5.1.4/src/ltm.c \
    ./languages/lua/lua-5.1.4/src/lundump.c \
    ./languages/lua/lua-5.1.4/src/lvm.c \
    ./languages/lua/lua-5.1.4/src/lzio.c \
    ./languages/lua/lua-5.1.4/src/print.c \
    ./languages/lua/vlua/vec3.cpp \
    ./languages/lua/vlua/vlua.cpp \
    ./languages/squirrel/sqdbg/sqdbgserver.cpp \
    ./languages/squirrel/sqdbg/sqrdbg.cpp \
    ./languages/squirrel/sqplus/SqPlus.cpp \
    ./languages/squirrel/sqplus/SquirrelBindingsUtils.cpp \
    ./languages/squirrel/sqplus/SquirrelObject.cpp \
    ./languages/squirrel/sqplus/SquirrelVM.cpp \
    ./languages/squirrel/sqstdlib/sqstdaux.cpp \
    ./languages/squirrel/sqstdlib/sqstdblob.cpp \
    ./languages/squirrel/sqstdlib/sqstdmath.cpp \
    ./languages/squirrel/sqstdlib/sqstdrex.cpp \
    ./languages/squirrel/sqstdlib/sqstdstream.cpp \
    ./languages/squirrel/sqstdlib/sqstdstring.cpp \
    ./languages/squirrel/squirrel/sqapi.cpp \
    ./languages/squirrel/squirrel/sqbaselib.cpp \
    ./languages/squirrel/squirrel/sqclass.cpp \
    ./languages/squirrel/squirrel/sqcompiler.cpp \
    ./languages/squirrel/squirrel/sqdebug.cpp \
    ./languages/squirrel/squirrel/sqfuncstate.cpp \
    ./languages/squirrel/squirrel/sqlexer.cpp \
    ./languages/squirrel/squirrel/sqmem.cpp \
    ./languages/squirrel/squirrel/sqobject.cpp \
    ./languages/squirrel/squirrel/sqstate.cpp \
    ./languages/squirrel/squirrel/sqtable.cpp \
    ./languages/squirrel/squirrel/sqvm.cpp \
    ./languages/squirrel/vsquirrel/vsquirrel.cpp \
    vscript.cpp \


LIBFILES = \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \


LIBFILENAMES = \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lapi.P: ./languages/lua/lua-5.1.4/src/lapi.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lapi.P


$(OBJ_DIR)/lapi.o : ./languages/lua/lua-5.1.4/src/lapi.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lauxlib.P: ./languages/lua/lua-5.1.4/src/lauxlib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lauxlib.P


$(OBJ_DIR)/lauxlib.o : ./languages/lua/lua-5.1.4/src/lauxlib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lbaselib.P: ./languages/lua/lua-5.1.4/src/lbaselib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lbaselib.P


$(OBJ_DIR)/lbaselib.o : ./languages/lua/lua-5.1.4/src/lbaselib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lcode.P: ./languages/lua/lua-5.1.4/src/lcode.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lcode.P


$(OBJ_DIR)/lcode.o : ./languages/lua/lua-5.1.4/src/lcode.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ldblib.P: ./languages/lua/lua-5.1.4/src/ldblib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ldblib.P


$(OBJ_DIR)/ldblib.o : ./languages/lua/lua-5.1.4/src/ldblib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ldebug.P: ./languages/lua/lua-5.1.4/src/ldebug.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ldebug.P


$(OBJ_DIR)/ldebug.o : ./languages/lua/lua-5.1.4/src/ldebug.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ldo.P: ./languages/lua/lua-5.1.4/src/ldo.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ldo.P


$(OBJ_DIR)/ldo.o : ./languages/lua/lua-5.1.4/src/ldo.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ldump.P: ./languages/lua/lua-5.1.4/src/ldump.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ldump.P


$(OBJ_DIR)/ldump.o : ./languages/lua/lua-5.1.4/src/ldump.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lfunc.P: ./languages/lua/lua-5.1.4/src/lfunc.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lfunc.P


$(OBJ_DIR)/lfunc.o : ./languages/lua/lua-5.1.4/src/lfunc.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lgc.P: ./languages/lua/lua-5.1.4/src/lgc.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lgc.P


$(OBJ_DIR)/lgc.o : ./languages/lua/lua-5.1.4/src/lgc.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/linit.P: ./languages/lua/lua-5.1.4/src/linit.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/linit.P


$(OBJ_DIR)/linit.o : ./languages/lua/lua-5.1.4/src/linit.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/liolib.P: ./languages/lua/lua-5.1.4/src/liolib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/liolib.P


$(OBJ_DIR)/liolib.o : ./languages/lua/lua-5.1.4/src/liolib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/llex.P: ./languages/lua/lua-5.1.4/src/llex.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/llex.P


$(OBJ_DIR)/llex.o : ./languages/lua/lua-5.1.4/src/llex.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lmathlib.P: ./languages/lua/lua-5.1.4/src/lmathlib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lmathlib.P


$(OBJ_DIR)/lmathlib.o : ./languages/lua/lua-5.1.4/src/lmathlib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lmem.P: ./languages/lua/lua-5.1.4/src/lmem.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lmem.P


$(OBJ_DIR)/lmem.o : ./languages/lua/lua-5.1.4/src/lmem.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/loadlib.P: ./languages/lua/lua-5.1.4/src/loadlib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/loadlib.P


$(OBJ_DIR)/loadlib.o : ./languages/lua/lua-5.1.4/src/loadlib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lobject.P: ./languages/lua/lua-5.1.4/src/lobject.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lobject.P


$(OBJ_DIR)/lobject.o : ./languages/lua/lua-5.1.4/src/lobject.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lopcodes.P: ./languages/lua/lua-5.1.4/src/lopcodes.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lopcodes.P


$(OBJ_DIR)/lopcodes.o : ./languages/lua/lua-5.1.4/src/lopcodes.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/loslib.P: ./languages/lua/lua-5.1.4/src/loslib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/loslib.P


$(OBJ_DIR)/loslib.o : ./languages/lua/lua-5.1.4/src/loslib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lparser.P: ./languages/lua/lua-5.1.4/src/lparser.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lparser.P


$(OBJ_DIR)/lparser.o : ./languages/lua/lua-5.1.4/src/lparser.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lstate.P: ./languages/lua/lua-5.1.4/src/lstate.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lstate.P


$(OBJ_DIR)/lstate.o : ./languages/lua/lua-5.1.4/src/lstate.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lstring.P: ./languages/lua/lua-5.1.4/src/lstring.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lstring.P


$(OBJ_DIR)/lstring.o : ./languages/lua/lua-5.1.4/src/lstring.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lstrlib.P: ./languages/lua/lua-5.1.4/src/lstrlib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lstrlib.P


$(OBJ_DIR)/lstrlib.o : ./languages/lua/lua-5.1.4/src/lstrlib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ltable.P: ./languages/lua/lua-5.1.4/src/ltable.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ltable.P


$(OBJ_DIR)/ltable.o : ./languages/lua/lua-5.1.4/src/ltable.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ltablib.P: ./languages/lua/lua-5.1.4/src/ltablib.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ltablib.P


$(OBJ_DIR)/ltablib.o : ./languages/lua/lua-5.1.4/src/ltablib.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ltm.P: ./languages/lua/lua-5.1.4/src/ltm.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ltm.P


$(OBJ_DIR)/ltm.o : ./languages/lua/lua-5.1.4/src/ltm.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lundump.P: ./languages/lua/lua-5.1.4/src/lundump.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lundump.P


$(OBJ_DIR)/lundump.o : ./languages/lua/lua-5.1.4/src/lundump.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lvm.P: ./languages/lua/lua-5.1.4/src/lvm.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lvm.P


$(OBJ_DIR)/lvm.o : ./languages/lua/lua-5.1.4/src/lvm.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lzio.P: ./languages/lua/lua-5.1.4/src/lzio.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lzio.P


$(OBJ_DIR)/lzio.o : ./languages/lua/lua-5.1.4/src/lzio.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/print.P: ./languages/lua/lua-5.1.4/src/print.c
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/print.P


$(OBJ_DIR)/print.o : ./languages/lua/lua-5.1.4/src/print.c
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vec3.P: ./languages/lua/vlua/vec3.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vec3.P


$(OBJ_DIR)/vec3.o : ./languages/lua/vlua/vec3.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vlua.P: ./languages/lua/vlua/vlua.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vlua.P


$(OBJ_DIR)/vlua.o : ./languages/lua/vlua/vlua.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqdbgserver.P: ./languages/squirrel/sqdbg/sqdbgserver.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqdbgserver.P


$(OBJ_DIR)/sqdbgserver.o : ./languages/squirrel/sqdbg/sqdbgserver.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqrdbg.P: ./languages/squirrel/sqdbg/sqrdbg.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqrdbg.P


$(OBJ_DIR)/sqrdbg.o : ./languages/squirrel/sqdbg/sqrdbg.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/SqPlus.P: ./languages/squirrel/sqplus/SqPlus.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/SqPlus.P


$(OBJ_DIR)/SqPlus.o : ./languages/squirrel/sqplus/SqPlus.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/SquirrelBindingsUtils.P: ./languages/squirrel/sqplus/SquirrelBindingsUtils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/SquirrelBindingsUtils.P


$(OBJ_DIR)/SquirrelBindingsUtils.o : ./languages/squirrel/sqplus/SquirrelBindingsUtils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/SquirrelObject.P: ./languages/squirrel/sqplus/SquirrelObject.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/SquirrelObject.P


$(OBJ_DIR)/SquirrelObject.o : ./languages/squirrel/sqplus/SquirrelObject.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/SquirrelVM.P: ./languages/squirrel/sqplus/SquirrelVM.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/SquirrelVM.P


$(OBJ_DIR)/SquirrelVM.o : ./languages/squirrel/sqplus/SquirrelVM.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqstdaux.P: ./languages/squirrel/sqstdlib/sqstdaux.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqstdaux.P


$(OBJ_DIR)/sqstdaux.o : ./languages/squirrel/sqstdlib/sqstdaux.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqstdblob.P: ./languages/squirrel/sqstdlib/sqstdblob.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqstdblob.P


$(OBJ_DIR)/sqstdblob.o : ./languages/squirrel/sqstdlib/sqstdblob.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqstdmath.P: ./languages/squirrel/sqstdlib/sqstdmath.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqstdmath.P


$(OBJ_DIR)/sqstdmath.o : ./languages/squirrel/sqstdlib/sqstdmath.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqstdrex.P: ./languages/squirrel/sqstdlib/sqstdrex.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqstdrex.P


$(OBJ_DIR)/sqstdrex.o : ./languages/squirrel/sqstdlib/sqstdrex.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqstdstream.P: ./languages/squirrel/sqstdlib/sqstdstream.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqstdstream.P


$(OBJ_DIR)/sqstdstream.o : ./languages/squirrel/sqstdlib/sqstdstream.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqstdstring.P: ./languages/squirrel/sqstdlib/sqstdstring.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqstdstring.P


$(OBJ_DIR)/sqstdstring.o : ./languages/squirrel/sqstdlib/sqstdstring.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqapi.P: ./languages/squirrel/squirrel/sqapi.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqapi.P


$(OBJ_DIR)/sqapi.o : ./languages/squirrel/squirrel/sqapi.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqbaselib.P: ./languages/squirrel/squirrel/sqbaselib.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqbaselib.P


$(OBJ_DIR)/sqbaselib.o : ./languages/squirrel/squirrel/sqbaselib.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqclass.P: ./languages/squirrel/squirrel/sqclass.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqclass.P


$(OBJ_DIR)/sqclass.o : ./languages/squirrel/squirrel/sqclass.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqcompiler.P: ./languages/squirrel/squirrel/sqcompiler.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqcompiler.P


$(OBJ_DIR)/sqcompiler.o : ./languages/squirrel/squirrel/sqcompiler.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqdebug.P: ./languages/squirrel/squirrel/sqdebug.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqdebug.P


$(OBJ_DIR)/sqdebug.o : ./languages/squirrel/squirrel/sqdebug.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqfuncstate.P: ./languages/squirrel/squirrel/sqfuncstate.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqfuncstate.P


$(OBJ_DIR)/sqfuncstate.o : ./languages/squirrel/squirrel/sqfuncstate.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqlexer.P: ./languages/squirrel/squirrel/sqlexer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqlexer.P


$(OBJ_DIR)/sqlexer.o : ./languages/squirrel/squirrel/sqlexer.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqmem.P: ./languages/squirrel/squirrel/sqmem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqmem.P


$(OBJ_DIR)/sqmem.o : ./languages/squirrel/squirrel/sqmem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqobject.P: ./languages/squirrel/squirrel/sqobject.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqobject.P


$(OBJ_DIR)/sqobject.o : ./languages/squirrel/squirrel/sqobject.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqstate.P: ./languages/squirrel/squirrel/sqstate.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqstate.P


$(OBJ_DIR)/sqstate.o : ./languages/squirrel/squirrel/sqstate.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqtable.P: ./languages/squirrel/squirrel/sqtable.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqtable.P


$(OBJ_DIR)/sqtable.o : ./languages/squirrel/squirrel/sqtable.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sqvm.P: ./languages/squirrel/squirrel/sqvm.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sqvm.P


$(OBJ_DIR)/sqvm.o : ./languages/squirrel/squirrel/sqvm.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)
./languages/squirrel/vsquirrel/init_nut.h : ./languages/squirrel/vsquirrel/init.nut
	perl ../devtools/bin/texttoarray.pl ./languages/squirrel/vsquirrel/init.nut g_Script_init> ./languages/squirrel/vsquirrel/init_nut.h


$(OBJ_DIR)/vsquirrel.P: ./languages/squirrel/vsquirrel/vsquirrel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vsquirrel.P


$(OBJ_DIR)/vsquirrel.o : ./languages/squirrel/vsquirrel/vsquirrel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vscript.P: vscript.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vscript.P


$(OBJ_DIR)/vscript.o : vscript.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \
	./languages/squirrel/vsquirrel/init_nut.h



endif # (CFG=release)



