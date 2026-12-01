NAME=blobulator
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
FORCEINCLUDES= -include tier0/platform.h 
ifeq "$(CFG)" "debug"
DEFINES += -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=blobulator -D_DLL_EXT=.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DUSE_SDL -DBLOBULATOR_LIB -D_EXTERNAL_DLL_EXT=.so -DVPCGAMECAPS=PORTAL2 -DPROJECTDIR=$(SRCROOT)/blobulator -D_DLL_EXT=.so -DSOURCE1=1 -DVPCGAME=portal2 -D_LINUX=1 -D_POSIX=1 -DLINUX=1 -DPOSIX=1 
else
DEFINES += -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=blobulator -D_DLL_EXT=.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DUSE_SDL -DBLOBULATOR_LIB -D_EXTERNAL_DLL_EXT=.so -DVPCGAMECAPS=PORTAL2 -DPROJECTDIR=$(SRCROOT)/blobulator -D_DLL_EXT=.so -DSOURCE1=1 -DVPCGAME=portal2 -D_LINUX=1 -D_POSIX=1 -DLINUX=1 -DPOSIX=1 
endif
INCLUDEDIRS += ../common ../public ../public/tier0 ../public/tier1 ../thirdparty/SDL2 ../game/client 
CONFTYPE=lib
OUTPUTFILE=../lib/common/linux32/blobulator.a


POSTBUILDCOMMAND=true



CPPFILES= \
    bucket_implementation/cbucket_blob_renderer.cpp \
    common/blobrender.cpp \
    implicit/hashparticlecache.cpp \
    implicit/hashrenderer.cpp \
    implicit/impparticle.cpp \
    implicit/imprenderer.cpp \
    implicit/imptiler.cpp \
    implicit/infhashparticlecache.cpp \
    implicit/infhashrenderer.cpp \
    implicit/mcparticlecache.cpp \
    implicit/mcrenderer.cpp \
    implicit/projectingparticlecache.cpp \
    implicit/sideprojectingparticlecache.cpp \
    implicit/sweeprenderer.cpp \
    implicit/syncro.cpp \
    implicit/userfunctions.cpp \
    implicit/volumetricparticlecache.cpp \
    implicit/volumetricsweeprenderer.cpp \
    job_implementation/job_cfragmented_vertex_buffer.cpp \
    job_implementation/job_cjob_cache.cpp \
    job_implementation/job_csection.cpp \
    job_implementation/job_csection_blob_renderer.cpp \
    job_implementation/job_cthread_data.cpp \
    light_bucket_implementation/light_cfragmented_vertex_buffer.cpp \
    light_bucket_implementation/light_cjob_cache.cpp \
    light_bucket_implementation/light_csection.cpp \
    light_bucket_implementation/light_csection_blob_renderer.cpp \
    light_bucket_implementation/light_cthread_data.cpp \
    physics/physparticle.cpp \
    physics/physparticlecache.cpp \
    physics/phystiler.cpp \
    section_implementation/cfragmented_vertex_buffer.cpp \
    section_implementation/cjob_cache.cpp \
    section_implementation/csection_blob_renderer.cpp \
    section_implementation/cthread_data.cpp \
    util/Constants.cpp \
    util/fasttrunc.cpp \
    vertexbuffers/indextristripvertexbuffer.cpp \
    vertexbuffers/indextrivertexbuffer.cpp \
    vertexbuffers/localbuffer.cpp \
    vertexbuffers/mtindextrivertexbuffer.cpp \
    vertexbuffers/sortedindextrivertexbuffer.cpp \
    vertexbuffers/tristripvertexbuffer.cpp \


LIBFILES = \


LIBFILENAMES = \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



OTHER_DEPENDENCIES = \


$(OBJ_DIR)/_other_deps.P : $(OTHER_DEPENDENCIES)
	$(GEN_OTHER_DEPS)

-include $(OBJ_DIR)/_other_deps.P



ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cbucket_blob_renderer.P
endif

$(OBJ_DIR)/cbucket_blob_renderer.o : $(PWD)/bucket_implementation/cbucket_blob_renderer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/blobrender.P
endif

$(OBJ_DIR)/blobrender.o : $(PWD)/common/blobrender.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hashparticlecache.P
endif

$(OBJ_DIR)/hashparticlecache.o : $(PWD)/implicit/hashparticlecache.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hashrenderer.P
endif

$(OBJ_DIR)/hashrenderer.o : $(PWD)/implicit/hashrenderer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/impparticle.P
endif

$(OBJ_DIR)/impparticle.o : $(PWD)/implicit/impparticle.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/imprenderer.P
endif

$(OBJ_DIR)/imprenderer.o : $(PWD)/implicit/imprenderer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/imptiler.P
endif

$(OBJ_DIR)/imptiler.o : $(PWD)/implicit/imptiler.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/infhashparticlecache.P
endif

$(OBJ_DIR)/infhashparticlecache.o : $(PWD)/implicit/infhashparticlecache.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/infhashrenderer.P
endif

$(OBJ_DIR)/infhashrenderer.o : $(PWD)/implicit/infhashrenderer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mcparticlecache.P
endif

$(OBJ_DIR)/mcparticlecache.o : $(PWD)/implicit/mcparticlecache.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mcrenderer.P
endif

$(OBJ_DIR)/mcrenderer.o : $(PWD)/implicit/mcrenderer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/projectingparticlecache.P
endif

$(OBJ_DIR)/projectingparticlecache.o : $(PWD)/implicit/projectingparticlecache.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sideprojectingparticlecache.P
endif

$(OBJ_DIR)/sideprojectingparticlecache.o : $(PWD)/implicit/sideprojectingparticlecache.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sweeprenderer.P
endif

$(OBJ_DIR)/sweeprenderer.o : $(PWD)/implicit/sweeprenderer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/syncro.P
endif

$(OBJ_DIR)/syncro.o : $(PWD)/implicit/syncro.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/userfunctions.P
endif

$(OBJ_DIR)/userfunctions.o : $(PWD)/implicit/userfunctions.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/volumetricparticlecache.P
endif

$(OBJ_DIR)/volumetricparticlecache.o : $(PWD)/implicit/volumetricparticlecache.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/volumetricsweeprenderer.P
endif

$(OBJ_DIR)/volumetricsweeprenderer.o : $(PWD)/implicit/volumetricsweeprenderer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/job_cfragmented_vertex_buffer.P
endif

$(OBJ_DIR)/job_cfragmented_vertex_buffer.o : $(PWD)/job_implementation/job_cfragmented_vertex_buffer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/job_cjob_cache.P
endif

$(OBJ_DIR)/job_cjob_cache.o : $(PWD)/job_implementation/job_cjob_cache.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/job_csection.P
endif

$(OBJ_DIR)/job_csection.o : $(PWD)/job_implementation/job_csection.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/job_csection_blob_renderer.P
endif

$(OBJ_DIR)/job_csection_blob_renderer.o : $(PWD)/job_implementation/job_csection_blob_renderer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/job_cthread_data.P
endif

$(OBJ_DIR)/job_cthread_data.o : $(PWD)/job_implementation/job_cthread_data.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/light_cfragmented_vertex_buffer.P
endif

$(OBJ_DIR)/light_cfragmented_vertex_buffer.o : $(PWD)/light_bucket_implementation/light_cfragmented_vertex_buffer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/light_cjob_cache.P
endif

$(OBJ_DIR)/light_cjob_cache.o : $(PWD)/light_bucket_implementation/light_cjob_cache.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/light_csection.P
endif

$(OBJ_DIR)/light_csection.o : $(PWD)/light_bucket_implementation/light_csection.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/light_csection_blob_renderer.P
endif

$(OBJ_DIR)/light_csection_blob_renderer.o : $(PWD)/light_bucket_implementation/light_csection_blob_renderer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/light_cthread_data.P
endif

$(OBJ_DIR)/light_cthread_data.o : $(PWD)/light_bucket_implementation/light_cthread_data.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/physparticle.P
endif

$(OBJ_DIR)/physparticle.o : $(PWD)/physics/physparticle.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/physparticlecache.P
endif

$(OBJ_DIR)/physparticlecache.o : $(PWD)/physics/physparticlecache.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/phystiler.P
endif

$(OBJ_DIR)/phystiler.o : $(PWD)/physics/phystiler.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cfragmented_vertex_buffer.P
endif

$(OBJ_DIR)/cfragmented_vertex_buffer.o : $(PWD)/section_implementation/cfragmented_vertex_buffer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cjob_cache.P
endif

$(OBJ_DIR)/cjob_cache.o : $(PWD)/section_implementation/cjob_cache.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/csection_blob_renderer.P
endif

$(OBJ_DIR)/csection_blob_renderer.o : $(PWD)/section_implementation/csection_blob_renderer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cthread_data.P
endif

$(OBJ_DIR)/cthread_data.o : $(PWD)/section_implementation/cthread_data.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/Constants.P
endif

$(OBJ_DIR)/Constants.o : $(PWD)/util/Constants.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fasttrunc.P
endif

$(OBJ_DIR)/fasttrunc.o : $(PWD)/util/fasttrunc.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/indextristripvertexbuffer.P
endif

$(OBJ_DIR)/indextristripvertexbuffer.o : $(PWD)/vertexbuffers/indextristripvertexbuffer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/indextrivertexbuffer.P
endif

$(OBJ_DIR)/indextrivertexbuffer.o : $(PWD)/vertexbuffers/indextrivertexbuffer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/localbuffer.P
endif

$(OBJ_DIR)/localbuffer.o : $(PWD)/vertexbuffers/localbuffer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mtindextrivertexbuffer.P
endif

$(OBJ_DIR)/mtindextrivertexbuffer.o : $(PWD)/vertexbuffers/mtindextrivertexbuffer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sortedindextrivertexbuffer.P
endif

$(OBJ_DIR)/sortedindextrivertexbuffer.o : $(PWD)/vertexbuffers/sortedindextrivertexbuffer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/tristripvertexbuffer.P
endif

$(OBJ_DIR)/tristripvertexbuffer.o : $(PWD)/vertexbuffers/tristripvertexbuffer.cpp $(PWD)/blobulator_linux32.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)
