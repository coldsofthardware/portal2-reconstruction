NAME=matchmakingbase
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
DEFINES += -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=matchmakingbase -D_DLL_EXT=.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DUSE_SDL -DNO_STRING_T -DVECTOR -DVERSION_SAFE_STEAM_API_INTERFACES -DPROTECTED_THINGS_ENABLE -DNO_STEAM_GAMECOORDINATOR -Dstrncpy=use_Q_strncpy_instead -D_snprintf=use_Q_snprintf_instead -DMATCHMAKING_DLL -D_EXTERNAL_DLL_EXT=.so -DVPCGAMECAPS=PORTAL2 -DPROJECTDIR=$(SRCROOT)/matchmaking -D_DLL_EXT=.so -DSOURCE1=1 -DVPCGAME=portal2 -D_LINUX=1 -D_POSIX=1 -DLINUX=1 -DPOSIX=1 
else
DEFINES += -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=matchmakingbase -D_DLL_EXT=.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DUSE_SDL -DNO_STRING_T -DVECTOR -DVERSION_SAFE_STEAM_API_INTERFACES -DPROTECTED_THINGS_ENABLE -DNO_STEAM_GAMECOORDINATOR -Dstrncpy=use_Q_strncpy_instead -D_snprintf=use_Q_snprintf_instead -DMATCHMAKING_DLL -D_EXTERNAL_DLL_EXT=.so -DVPCGAMECAPS=PORTAL2 -DPROJECTDIR=$(SRCROOT)/matchmaking -D_DLL_EXT=.so -DSOURCE1=1 -DVPCGAME=portal2 -D_LINUX=1 -D_POSIX=1 -DLINUX=1 -DPOSIX=1 
endif
INCLUDEDIRS += ../common ../public ../public/tier0 ../public/tier1 ../thirdparty/SDL2 ../common ../gcsdk/steamextra ../game/shared 
CONFTYPE=lib
OUTPUTFILE=../lib/public/linux32/matchmakingbase.a


POSTBUILDCOMMAND=true



CPPFILES= \
    ../public/filesystem_helpers.cpp \
    datacenter.cpp \
    ds_searcher.cpp \
    extkeyvalues.cpp \
    leaderboards.cpp \
    main.cpp \
    matchmakingqos.cpp \
    matchsystem.cpp \
    match_searcher.cpp \
    mm_dlc.cpp \
    mm_events.cpp \
    mm_extensions.cpp \
    mm_framework.cpp \
    mm_netmgr.cpp \
    mm_netmsgcontroller.cpp \
    mm_session.cpp \
    mm_session_offline_custom.cpp \
    mm_session_online_client.cpp \
    mm_session_online_host.cpp \
    mm_session_online_search.cpp \
    mm_session_online_teamsearch.cpp \
    mm_voice.cpp \
    player.cpp \
    playermanager.cpp \
    searchmanager.cpp \
    servermanager.cpp \
    steam_apihook.cpp \
    steam_datacenterjobs.cpp \
    steam_lobbyapi.cpp \
    sys_session.cpp \
    x360_lobbyapi.cpp \
    x360_netmgr.cpp \
    x360_xlsp_cmd.cpp \


LIBFILES = \
    ../lib/public/linux32/gcsdk.a \


LIBFILENAMES = \
    ../lib/public/linux32/gcsdk.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



OTHER_DEPENDENCIES = \


$(OBJ_DIR)/_other_deps.P : $(OTHER_DEPENDENCIES)
	$(GEN_OTHER_DEPS)

-include $(OBJ_DIR)/_other_deps.P



ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/filesystem_helpers.P
endif

$(OBJ_DIR)/filesystem_helpers.o : $(PWD)/../public/filesystem_helpers.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/datacenter.P
endif

$(OBJ_DIR)/datacenter.o : $(PWD)/datacenter.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/ds_searcher.P
endif

$(OBJ_DIR)/ds_searcher.o : $(PWD)/ds_searcher.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/extkeyvalues.P
endif

$(OBJ_DIR)/extkeyvalues.o : $(PWD)/extkeyvalues.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/leaderboards.P
endif

$(OBJ_DIR)/leaderboards.o : $(PWD)/leaderboards.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/main.P
endif

$(OBJ_DIR)/main.o : $(PWD)/main.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/matchmakingqos.P
endif

$(OBJ_DIR)/matchmakingqos.o : $(PWD)/matchmakingqos.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/matchsystem.P
endif

$(OBJ_DIR)/matchsystem.o : $(PWD)/matchsystem.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/match_searcher.P
endif

$(OBJ_DIR)/match_searcher.o : $(PWD)/match_searcher.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mm_dlc.P
endif

$(OBJ_DIR)/mm_dlc.o : $(PWD)/mm_dlc.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mm_events.P
endif

$(OBJ_DIR)/mm_events.o : $(PWD)/mm_events.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mm_extensions.P
endif

$(OBJ_DIR)/mm_extensions.o : $(PWD)/mm_extensions.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mm_framework.P
endif

$(OBJ_DIR)/mm_framework.o : $(PWD)/mm_framework.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mm_netmgr.P
endif

$(OBJ_DIR)/mm_netmgr.o : $(PWD)/mm_netmgr.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mm_netmsgcontroller.P
endif

$(OBJ_DIR)/mm_netmsgcontroller.o : $(PWD)/mm_netmsgcontroller.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mm_session.P
endif

$(OBJ_DIR)/mm_session.o : $(PWD)/mm_session.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mm_session_offline_custom.P
endif

$(OBJ_DIR)/mm_session_offline_custom.o : $(PWD)/mm_session_offline_custom.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mm_session_online_client.P
endif

$(OBJ_DIR)/mm_session_online_client.o : $(PWD)/mm_session_online_client.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mm_session_online_host.P
endif

$(OBJ_DIR)/mm_session_online_host.o : $(PWD)/mm_session_online_host.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mm_session_online_search.P
endif

$(OBJ_DIR)/mm_session_online_search.o : $(PWD)/mm_session_online_search.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mm_session_online_teamsearch.P
endif

$(OBJ_DIR)/mm_session_online_teamsearch.o : $(PWD)/mm_session_online_teamsearch.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mm_voice.P
endif

$(OBJ_DIR)/mm_voice.o : $(PWD)/mm_voice.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/player.P
endif

$(OBJ_DIR)/player.o : $(PWD)/player.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/playermanager.P
endif

$(OBJ_DIR)/playermanager.o : $(PWD)/playermanager.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/searchmanager.P
endif

$(OBJ_DIR)/searchmanager.o : $(PWD)/searchmanager.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/servermanager.P
endif

$(OBJ_DIR)/servermanager.o : $(PWD)/servermanager.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/steam_apihook.P
endif

$(OBJ_DIR)/steam_apihook.o : $(PWD)/steam_apihook.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/steam_datacenterjobs.P
endif

$(OBJ_DIR)/steam_datacenterjobs.o : $(PWD)/steam_datacenterjobs.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/steam_lobbyapi.P
endif

$(OBJ_DIR)/steam_lobbyapi.o : $(PWD)/steam_lobbyapi.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sys_session.P
endif

$(OBJ_DIR)/sys_session.o : $(PWD)/sys_session.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/x360_lobbyapi.P
endif

$(OBJ_DIR)/x360_lobbyapi.o : $(PWD)/x360_lobbyapi.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/x360_netmgr.P
endif

$(OBJ_DIR)/x360_netmgr.o : $(PWD)/x360_netmgr.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/x360_xlsp_cmd.P
endif

$(OBJ_DIR)/x360_xlsp_cmd.o : $(PWD)/x360_xlsp_cmd.cpp $(PWD)/matchmakingbase_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)
