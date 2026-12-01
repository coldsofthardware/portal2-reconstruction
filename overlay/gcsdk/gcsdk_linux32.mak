NAME=gcsdk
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
DEFINES += -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=gcsdk -D_DLL_EXT=.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DUSE_SDL -D_EXTERNAL_DLL_EXT=.so -DVPCGAMECAPS=PORTAL2 -DPROJECTDIR=$(SRCROOT)/gcsdk -D_DLL_EXT=.so -DSOURCE1=1 -DVPCGAME=portal2 -D_LINUX=1 -D_POSIX=1 -DLINUX=1 -DPOSIX=1 
else
DEFINES += -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=gcsdk -D_DLL_EXT=.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DUSE_SDL -D_EXTERNAL_DLL_EXT=.so -DVPCGAMECAPS=PORTAL2 -DPROJECTDIR=$(SRCROOT)/gcsdk -D_DLL_EXT=.so -DSOURCE1=1 -DVPCGAME=portal2 -D_LINUX=1 -D_POSIX=1 -DLINUX=1 -DPOSIX=1 
endif
INCLUDEDIRS += ../common ../public ../public/tier0 ../public/tier1 ../thirdparty/SDL2 ../gcsdk/generated_proto ../thirdparty/protobuf-2.3.0/src ../gcsdk/generated_proto ../thirdparty/protobuf-2.3.0/src ../gcsdk/steamextra .. ../public ../public/gcsdk . 
CONFTYPE=lib
OUTPUTFILE=../lib/public/linux32/gcsdk.a


POSTBUILDCOMMAND=true



CPPFILES= \
    ../gcsdk/generated_proto/gcsdk_gcmessages.pb.cc \
    gcclient.cpp \
    gcclient_sharedobjectcache.cpp \
    gcconstants.cpp \
    gclogger.cpp \
    gcmsg.cpp \
    gcsystemmsgs.cpp \
    job.cpp \
    jobmgr.cpp \
    jobtime.cpp \
    messagelist.cpp \
    msgprotobuf.cpp \
    netpacket.cpp \
    netpacketpool.cpp \
    protobufsharedobject.cpp \
    sharedobject.cpp \
    sharedobjectcache.cpp \
    stdafx.cpp \
    steamextra/misc.cpp \
    steamextra/rtime.cpp \
    steamextra/steamid.cpp \
    steamextra/tier1/hashglobals.cpp \
    steamextra/tier1/tsmempool.cpp \
    steamextra/tier1/tsmultimempool.cpp \
    string_misc.cpp \


LIBFILES = \


LIBFILENAMES = \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



OTHER_DEPENDENCIES = \
	../gcsdk/generated_proto/gcsdk_gcmessages.pb.cc \
	../gcsdk/generated_proto/gcsdk_gcmessages.pb.h \
	../gcsdk/generated_proto/steammessages.pb.cc \
	../gcsdk/generated_proto/steammessages.pb.h


$(OBJ_DIR)/_other_deps.P : $(OTHER_DEPENDENCIES)
	$(GEN_OTHER_DEPS)

-include $(OBJ_DIR)/_other_deps.P


../gcsdk/generated_proto/gcsdk_gcmessages.pb.cc ../gcsdk/generated_proto/gcsdk_gcmessages.pb.h : $(SRCROOT)/gcsdk/gcsdk_gcmessages.proto
	 @echo "Running Protocol Buffer Compiler on gcsdk_gcmessages.proto...";mkdir -p $(OBJ_DIR) 2> /dev/null;mkdir ../gcsdk/generated_proto 2> /dev/null;../gcsdk/bin/linux/protoc --proto_path=../thirdparty/protobuf-2.3.0/src --proto_path=$(SRCROOT)/gcsdk/ --proto_path=../gcsdk --cpp_out=../gcsdk/generated_proto $(SRCROOT)/gcsdk/gcsdk_gcmessages.proto


ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gcsdk_gcmessages.pb.P
endif

$(OBJ_DIR)/gcsdk_gcmessages.pb.o : $(PWD)/../gcsdk/generated_proto/gcsdk_gcmessages.pb.cc $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)
../gcsdk/generated_proto/steammessages.pb.cc ../gcsdk/generated_proto/steammessages.pb.h : $(SRCROOT)/gcsdk/steammessages.proto
	 @echo "Running Protocol Buffer Compiler on steammessages.proto...";mkdir -p $(OBJ_DIR) 2> /dev/null;mkdir ../gcsdk/generated_proto 2> /dev/null;../gcsdk/bin/linux/protoc --proto_path=../thirdparty/protobuf-2.3.0/src --proto_path=$(SRCROOT)/gcsdk/ --proto_path=../gcsdk --cpp_out=../gcsdk/generated_proto $(SRCROOT)/gcsdk/steammessages.proto


ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gcclient.P
endif

$(OBJ_DIR)/gcclient.o : $(PWD)/gcclient.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gcclient_sharedobjectcache.P
endif

$(OBJ_DIR)/gcclient_sharedobjectcache.o : $(PWD)/gcclient_sharedobjectcache.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gcconstants.P
endif

$(OBJ_DIR)/gcconstants.o : $(PWD)/gcconstants.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gclogger.P
endif

$(OBJ_DIR)/gclogger.o : $(PWD)/gclogger.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gcmsg.P
endif

$(OBJ_DIR)/gcmsg.o : $(PWD)/gcmsg.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gcsystemmsgs.P
endif

$(OBJ_DIR)/gcsystemmsgs.o : $(PWD)/gcsystemmsgs.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/job.P
endif

$(OBJ_DIR)/job.o : $(PWD)/job.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/jobmgr.P
endif

$(OBJ_DIR)/jobmgr.o : $(PWD)/jobmgr.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/jobtime.P
endif

$(OBJ_DIR)/jobtime.o : $(PWD)/jobtime.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/messagelist.P
endif

$(OBJ_DIR)/messagelist.o : $(PWD)/messagelist.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/msgprotobuf.P
endif

$(OBJ_DIR)/msgprotobuf.o : $(PWD)/msgprotobuf.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/netpacket.P
endif

$(OBJ_DIR)/netpacket.o : $(PWD)/netpacket.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/netpacketpool.P
endif

$(OBJ_DIR)/netpacketpool.o : $(PWD)/netpacketpool.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/protobufsharedobject.P
endif

$(OBJ_DIR)/protobufsharedobject.o : $(PWD)/protobufsharedobject.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sharedobject.P
endif

$(OBJ_DIR)/sharedobject.o : $(PWD)/sharedobject.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sharedobjectcache.P
endif

$(OBJ_DIR)/sharedobjectcache.o : $(PWD)/sharedobjectcache.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/stdafx.P
endif

$(OBJ_DIR)/stdafx.o : $(PWD)/stdafx.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/misc.P
endif

$(OBJ_DIR)/misc.o : $(PWD)/steamextra/misc.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/rtime.P
endif

$(OBJ_DIR)/rtime.o : $(PWD)/steamextra/rtime.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/steamid.P
endif

$(OBJ_DIR)/steamid.o : $(PWD)/steamextra/steamid.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hashglobals.P
endif

$(OBJ_DIR)/hashglobals.o : $(PWD)/steamextra/tier1/hashglobals.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/tsmempool.P
endif

$(OBJ_DIR)/tsmempool.o : $(PWD)/steamextra/tier1/tsmempool.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/tsmultimempool.P
endif

$(OBJ_DIR)/tsmultimempool.o : $(PWD)/steamextra/tier1/tsmultimempool.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/string_misc.P
endif

$(OBJ_DIR)/string_misc.o : $(PWD)/string_misc.cpp $(PWD)/gcsdk_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)
