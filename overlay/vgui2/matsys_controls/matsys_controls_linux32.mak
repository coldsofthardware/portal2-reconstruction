NAME=matsys_controls
SRCROOT=../..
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
DEFINES += -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=matsys_controls -D_DLL_EXT=.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DUSE_SDL -D_EXTERNAL_DLL_EXT=.so -DVPCGAMECAPS=PORTAL2 -DPROJECTDIR=$(SRCROOT)/vgui2/matsys_controls -D_DLL_EXT=.so -DSOURCE1=1 -DVPCGAME=portal2 -D_LINUX=1 -D_POSIX=1 -DLINUX=1 -DPOSIX=1 
else
DEFINES += -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=matsys_controls -D_DLL_EXT=.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DUSE_SDL -D_EXTERNAL_DLL_EXT=.so -DVPCGAMECAPS=PORTAL2 -DPROJECTDIR=$(SRCROOT)/vgui2/matsys_controls -D_DLL_EXT=.so -DSOURCE1=1 -DVPCGAME=portal2 -D_LINUX=1 -D_POSIX=1 -DLINUX=1 -DPOSIX=1 
endif
INCLUDEDIRS += ../../common ../../public ../../public/tier0 ../../public/tier1 ../../thirdparty/SDL2 
CONFTYPE=lib
OUTPUTFILE=../../lib/public/linux32/matsys_controls.a


POSTBUILDCOMMAND=true



CPPFILES= \
    assetpicker.cpp \
    baseassetpicker.cpp \
    colorpickerpanel.cpp \
    curveeditorpanel.cpp \
    gamefiletreeview.cpp \
    manipulator.cpp \
    matsyscontrols.cpp \
    mdlpanel.cpp \
    mdlpicker.cpp \
    mdlsequencepicker.cpp \
    particlepicker.cpp \
    picker.cpp \
    potterywheelpanel.cpp \
    proceduraltexturepanel.cpp \
    qcgenerator.cpp \
    sequencepicker.cpp \
    sheetsequencepanel.cpp \
    tgapicker.cpp \
    tgapreviewpanel.cpp \
    vmtpanel.cpp \
    vmtpicker.cpp \
    vmtpreviewpanel.cpp \
    vtfpicker.cpp \
    vtfpreviewpanel.cpp \


LIBFILES = \


LIBFILENAMES = \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



OTHER_DEPENDENCIES = \


$(OBJ_DIR)/_other_deps.P : $(OTHER_DEPENDENCIES)
	$(GEN_OTHER_DEPS)

-include $(OBJ_DIR)/_other_deps.P



ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/assetpicker.P
endif

$(OBJ_DIR)/assetpicker.o : $(PWD)/assetpicker.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/baseassetpicker.P
endif

$(OBJ_DIR)/baseassetpicker.o : $(PWD)/baseassetpicker.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/colorpickerpanel.P
endif

$(OBJ_DIR)/colorpickerpanel.o : $(PWD)/colorpickerpanel.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/curveeditorpanel.P
endif

$(OBJ_DIR)/curveeditorpanel.o : $(PWD)/curveeditorpanel.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gamefiletreeview.P
endif

$(OBJ_DIR)/gamefiletreeview.o : $(PWD)/gamefiletreeview.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/manipulator.P
endif

$(OBJ_DIR)/manipulator.o : $(PWD)/manipulator.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/matsyscontrols.P
endif

$(OBJ_DIR)/matsyscontrols.o : $(PWD)/matsyscontrols.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mdlpanel.P
endif

$(OBJ_DIR)/mdlpanel.o : $(PWD)/mdlpanel.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mdlpicker.P
endif

$(OBJ_DIR)/mdlpicker.o : $(PWD)/mdlpicker.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mdlsequencepicker.P
endif

$(OBJ_DIR)/mdlsequencepicker.o : $(PWD)/mdlsequencepicker.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particlepicker.P
endif

$(OBJ_DIR)/particlepicker.o : $(PWD)/particlepicker.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/picker.P
endif

$(OBJ_DIR)/picker.o : $(PWD)/picker.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/potterywheelpanel.P
endif

$(OBJ_DIR)/potterywheelpanel.o : $(PWD)/potterywheelpanel.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/proceduraltexturepanel.P
endif

$(OBJ_DIR)/proceduraltexturepanel.o : $(PWD)/proceduraltexturepanel.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/qcgenerator.P
endif

$(OBJ_DIR)/qcgenerator.o : $(PWD)/qcgenerator.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sequencepicker.P
endif

$(OBJ_DIR)/sequencepicker.o : $(PWD)/sequencepicker.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sheetsequencepanel.P
endif

$(OBJ_DIR)/sheetsequencepanel.o : $(PWD)/sheetsequencepanel.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/tgapicker.P
endif

$(OBJ_DIR)/tgapicker.o : $(PWD)/tgapicker.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/tgapreviewpanel.P
endif

$(OBJ_DIR)/tgapreviewpanel.o : $(PWD)/tgapreviewpanel.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vmtpanel.P
endif

$(OBJ_DIR)/vmtpanel.o : $(PWD)/vmtpanel.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vmtpicker.P
endif

$(OBJ_DIR)/vmtpicker.o : $(PWD)/vmtpicker.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vmtpreviewpanel.P
endif

$(OBJ_DIR)/vmtpreviewpanel.o : $(PWD)/vmtpreviewpanel.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vtfpicker.P
endif

$(OBJ_DIR)/vtfpicker.o : $(PWD)/vtfpicker.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vtfpreviewpanel.P
endif

$(OBJ_DIR)/vtfpreviewpanel.o : $(PWD)/vtfpreviewpanel.cpp $(PWD)/matsys_controls_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)
