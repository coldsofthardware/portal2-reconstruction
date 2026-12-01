NAME=tier0
SRCROOT=..
TARGET_PLATFORM=linux32
TARGET_PLATFORM_EXT=
USE_VALVE_BINDIR=0
PWD:=$(shell pwd)
# If no configuration is specified, "release" will be used.
ifeq "$(CFG)" ""
	CFG = release
endif

GCC_ExtraCompilerFlags=
GCC_ExtraLinkerFlags=
SymbolVisibility=hidden
OptimizerLevel=-gdwarf-2 -g2 $(OptimizerLevel_CompilerSpecific)
SystemLibraries=
DLL_EXT=.so
SYM_EXT=.dbg
FORCEINCLUDES= 
ifeq "$(CFG)" "debug"
DEFINES += -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=tier0 -D_DLL_EXT=.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DUSE_SDL -DTIER0_DLL_EXPORT -DCROSS_PLATFORM_VERSION=1 -DPOSIX -D_EXTERNAL_DLL_EXT=.so -DVPCGAMECAPS=PORTAL2 -DPROJECTDIR=$(SRCROOT)/tier0 -D_DLL_EXT=.so -DSOURCE1=1 -DVPCGAME=portal2 -D_LINUX=1 -D_POSIX=1 -DLINUX=1 -DPOSIX=1 
else
DEFINES += -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=tier0 -D_DLL_EXT=.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DUSE_SDL -DTIER0_DLL_EXPORT -DCROSS_PLATFORM_VERSION=1 -DPOSIX -D_EXTERNAL_DLL_EXT=.so -DVPCGAMECAPS=PORTAL2 -DPROJECTDIR=$(SRCROOT)/tier0 -D_DLL_EXT=.so -DSOURCE1=1 -DVPCGAME=portal2 -D_LINUX=1 -D_POSIX=1 -DLINUX=1 -DPOSIX=1 
endif
INCLUDEDIRS += ../common ../public ../public/tier0 ../public/tier1 ../thirdparty/SDL2 
CONFTYPE=dll
IMPORTLIBRARY=../lib/public/linux32/libtier0.so
GAMEOUTPUTFILE=../../game/bin/libtier0.so
OUTPUTFILE=$(OBJ_DIR)/tier0.so


POSTBUILDCOMMAND=true



CPPFILES= \
    ../tier1/pathmatch.cpp \
    assert_dialog.cpp \
    commandline.cpp \
    cpu.cpp \
    cputopology.cpp \
    cpu_posix.cpp \
    dbg.cpp \
    dynfunction.cpp \
    etwprof.cpp \
    fasttimer.cpp \
    logging.cpp \
    mem.cpp \
    memdbg.cpp \
    memstd.cpp \
    memvalidate.cpp \
    memvirt.cpp \
    mem_helpers.cpp \
    minidump.cpp \
    miniprofiler.cpp \
    platform_independent.cpp \
    platform_posix.cpp \
    platwindow.cpp \
    pme_posix.cpp \
    progressbar.cpp \
    security.cpp \
    stackstats.cpp \
    stacktools.cpp \
    systeminformation.cpp \
    threadtools.cpp \
    tier0_strtools.cpp \
    tslist.cpp \
    vatoms.cpp \
    vprof.cpp \


LIBFILES = \


LIBFILENAMES = \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



OTHER_DEPENDENCIES = \


$(OBJ_DIR)/_other_deps.P : $(OTHER_DEPENDENCIES)
	$(GEN_OTHER_DEPS)

-include $(OBJ_DIR)/_other_deps.P



ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/pathmatch.P
endif

$(OBJ_DIR)/pathmatch.o : $(PWD)/../tier1/pathmatch.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/assert_dialog.P
endif

$(OBJ_DIR)/assert_dialog.o : $(PWD)/assert_dialog.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/commandline.P
endif

$(OBJ_DIR)/commandline.o : $(PWD)/commandline.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cpu.P
endif

$(OBJ_DIR)/cpu.o : $(PWD)/cpu.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cputopology.P
endif

$(OBJ_DIR)/cputopology.o : $(PWD)/cputopology.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cpu_posix.P
endif

$(OBJ_DIR)/cpu_posix.o : $(PWD)/cpu_posix.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/dbg.P
endif

$(OBJ_DIR)/dbg.o : $(PWD)/dbg.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/dynfunction.P
endif

$(OBJ_DIR)/dynfunction.o : $(PWD)/dynfunction.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/etwprof.P
endif

$(OBJ_DIR)/etwprof.o : $(PWD)/etwprof.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fasttimer.P
endif

$(OBJ_DIR)/fasttimer.o : $(PWD)/fasttimer.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/logging.P
endif

$(OBJ_DIR)/logging.o : $(PWD)/logging.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mem.P
endif

$(OBJ_DIR)/mem.o : $(PWD)/mem.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/memdbg.P
endif

$(OBJ_DIR)/memdbg.o : $(PWD)/memdbg.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/memstd.P
endif

$(OBJ_DIR)/memstd.o : $(PWD)/memstd.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/memvalidate.P
endif

$(OBJ_DIR)/memvalidate.o : $(PWD)/memvalidate.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/memvirt.P
endif

$(OBJ_DIR)/memvirt.o : $(PWD)/memvirt.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mem_helpers.P
endif

$(OBJ_DIR)/mem_helpers.o : $(PWD)/mem_helpers.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/minidump.P
endif

$(OBJ_DIR)/minidump.o : $(PWD)/minidump.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/miniprofiler.P
endif

$(OBJ_DIR)/miniprofiler.o : $(PWD)/miniprofiler.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/platform_independent.P
endif

$(OBJ_DIR)/platform_independent.o : $(PWD)/platform_independent.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/platform_posix.P
endif

$(OBJ_DIR)/platform_posix.o : $(PWD)/platform_posix.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/platwindow.P
endif

$(OBJ_DIR)/platwindow.o : $(PWD)/platwindow.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/pme_posix.P
endif

$(OBJ_DIR)/pme_posix.o : $(PWD)/pme_posix.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/progressbar.P
endif

$(OBJ_DIR)/progressbar.o : $(PWD)/progressbar.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/security.P
endif

$(OBJ_DIR)/security.o : $(PWD)/security.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/stackstats.P
endif

$(OBJ_DIR)/stackstats.o : $(PWD)/stackstats.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/stacktools.P
endif

$(OBJ_DIR)/stacktools.o : $(PWD)/stacktools.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/systeminformation.P
endif

$(OBJ_DIR)/systeminformation.o : $(PWD)/systeminformation.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/threadtools.P
endif

$(OBJ_DIR)/threadtools.o : $(PWD)/threadtools.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/tier0_strtools.P
endif

$(OBJ_DIR)/tier0_strtools.o : $(PWD)/tier0_strtools.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/tslist.P
endif

$(OBJ_DIR)/tslist.o : $(PWD)/tslist.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vatoms.P
endif

$(OBJ_DIR)/vatoms.o : $(PWD)/vatoms.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vprof.P
endif

$(OBJ_DIR)/vprof.o : $(PWD)/vprof.cpp $(PWD)/tier0_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)
