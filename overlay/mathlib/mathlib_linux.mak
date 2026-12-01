NAME=mathlib
SRCROOT=..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\game\bin;%path% if exist ..\devtools\bin\vpc.exe ..\devtools\bin\vpc.exe -crcstring __ -crc mathlib.vpc 153cfb63 -crc ../vpc_scripts/source_lib_base.vpc 6d0d03ce -crc ../vpc_scripts/source_lib_posix_base.vpc e7def75d -crc ../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_video_base.vpc 03ef5f3e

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
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=mathlib -D_DLL_EXT=_linux.so -DDEDICATED -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DMATHLIB_LIB -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 ../public/mathlib 
CONFTYPE=lib
OUTPUTFILE=../lib/public/$PLATFORM/mathlib_linux.a



CPPFILES= \
    almostequal.cpp \
    anorms.cpp \
    box_buoyancy.cpp \
    bumpvects.cpp \
    camera.cpp \
    cholesky.cpp \
    color_conversion.cpp \
    eigen.cpp \
    expressioncalculator.cpp \
    halton.cpp \
    icekey.cpp \
    imagequant.cpp \
    kdop.cpp \
    lightdesc.cpp \
    mathlib_base.cpp \
    planefit.cpp \
    polygon.cpp \
    polyhedron.cpp \
    powsse.cpp \
    quantize.cpp \
    randsse.cpp \
    simdvectormatrix.cpp \
    simplex.cpp \
    sparse_convolution_noise.cpp \
    spherical.cpp \
    sse.cpp \
    sseconst.cpp \
    ssenoise.cpp \
    vmatrix.cpp \


LIBFILES = \


LIBFILENAMES = \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/almostequal.P: almostequal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/almostequal.P


$(OBJ_DIR)/almostequal.o : almostequal.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/anorms.P: anorms.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/anorms.P


$(OBJ_DIR)/anorms.o : anorms.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/box_buoyancy.P: box_buoyancy.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/box_buoyancy.P


$(OBJ_DIR)/box_buoyancy.o : box_buoyancy.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bumpvects.P: bumpvects.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bumpvects.P


$(OBJ_DIR)/bumpvects.o : bumpvects.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/camera.P: camera.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/camera.P


$(OBJ_DIR)/camera.o : camera.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cholesky.P: cholesky.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cholesky.P


$(OBJ_DIR)/cholesky.o : cholesky.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/color_conversion.P: color_conversion.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/color_conversion.P


$(OBJ_DIR)/color_conversion.o : color_conversion.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/eigen.P: eigen.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/eigen.P


$(OBJ_DIR)/eigen.o : eigen.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/expressioncalculator.P: expressioncalculator.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/expressioncalculator.P


$(OBJ_DIR)/expressioncalculator.o : expressioncalculator.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/halton.P: halton.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/halton.P


$(OBJ_DIR)/halton.o : halton.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/icekey.P: icekey.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/icekey.P


$(OBJ_DIR)/icekey.o : icekey.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/imagequant.P: imagequant.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/imagequant.P


$(OBJ_DIR)/imagequant.o : imagequant.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/kdop.P: kdop.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/kdop.P


$(OBJ_DIR)/kdop.o : kdop.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lightdesc.P: lightdesc.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lightdesc.P


$(OBJ_DIR)/lightdesc.o : lightdesc.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mathlib_base.P: mathlib_base.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mathlib_base.P


$(OBJ_DIR)/mathlib_base.o : mathlib_base.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/planefit.P: planefit.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/planefit.P


$(OBJ_DIR)/planefit.o : planefit.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/polygon.P: polygon.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/polygon.P


$(OBJ_DIR)/polygon.o : polygon.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/polyhedron.P: polyhedron.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/polyhedron.P


$(OBJ_DIR)/polyhedron.o : polyhedron.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/powsse.P: powsse.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/powsse.P


$(OBJ_DIR)/powsse.o : powsse.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/quantize.P: quantize.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/quantize.P


$(OBJ_DIR)/quantize.o : quantize.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/randsse.P: randsse.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/randsse.P


$(OBJ_DIR)/randsse.o : randsse.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/simdvectormatrix.P: simdvectormatrix.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/simdvectormatrix.P


$(OBJ_DIR)/simdvectormatrix.o : simdvectormatrix.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/simplex.P: simplex.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/simplex.P


$(OBJ_DIR)/simplex.o : simplex.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sparse_convolution_noise.P: sparse_convolution_noise.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sparse_convolution_noise.P


$(OBJ_DIR)/sparse_convolution_noise.o : sparse_convolution_noise.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/spherical.P: spherical.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/spherical.P


$(OBJ_DIR)/spherical.o : spherical.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sse.P: sse.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sse.P


$(OBJ_DIR)/sse.o : sse.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sseconst.P: sseconst.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sseconst.P


$(OBJ_DIR)/sseconst.o : sseconst.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ssenoise.P: ssenoise.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ssenoise.P


$(OBJ_DIR)/ssenoise.o : ssenoise.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vmatrix.P: vmatrix.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vmatrix.P


$(OBJ_DIR)/vmatrix.o : vmatrix.cpp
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
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=mathlib -D_DLL_EXT=_linux.so -DDEDICATED -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DMATHLIB_LIB -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 ../public/mathlib 
CONFTYPE=lib
OUTPUTFILE=../lib/public/$PLATFORM/mathlib_linux.a



CPPFILES= \
    almostequal.cpp \
    anorms.cpp \
    box_buoyancy.cpp \
    bumpvects.cpp \
    camera.cpp \
    cholesky.cpp \
    color_conversion.cpp \
    eigen.cpp \
    expressioncalculator.cpp \
    halton.cpp \
    icekey.cpp \
    imagequant.cpp \
    kdop.cpp \
    lightdesc.cpp \
    mathlib_base.cpp \
    planefit.cpp \
    polygon.cpp \
    polyhedron.cpp \
    powsse.cpp \
    quantize.cpp \
    randsse.cpp \
    simdvectormatrix.cpp \
    simplex.cpp \
    sparse_convolution_noise.cpp \
    spherical.cpp \
    sse.cpp \
    sseconst.cpp \
    ssenoise.cpp \
    vmatrix.cpp \


LIBFILES = \


LIBFILENAMES = \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/almostequal.P: almostequal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/almostequal.P


$(OBJ_DIR)/almostequal.o : almostequal.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/anorms.P: anorms.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/anorms.P


$(OBJ_DIR)/anorms.o : anorms.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/box_buoyancy.P: box_buoyancy.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/box_buoyancy.P


$(OBJ_DIR)/box_buoyancy.o : box_buoyancy.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bumpvects.P: bumpvects.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bumpvects.P


$(OBJ_DIR)/bumpvects.o : bumpvects.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/camera.P: camera.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/camera.P


$(OBJ_DIR)/camera.o : camera.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cholesky.P: cholesky.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cholesky.P


$(OBJ_DIR)/cholesky.o : cholesky.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/color_conversion.P: color_conversion.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/color_conversion.P


$(OBJ_DIR)/color_conversion.o : color_conversion.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/eigen.P: eigen.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/eigen.P


$(OBJ_DIR)/eigen.o : eigen.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/expressioncalculator.P: expressioncalculator.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/expressioncalculator.P


$(OBJ_DIR)/expressioncalculator.o : expressioncalculator.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/halton.P: halton.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/halton.P


$(OBJ_DIR)/halton.o : halton.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/icekey.P: icekey.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/icekey.P


$(OBJ_DIR)/icekey.o : icekey.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/imagequant.P: imagequant.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/imagequant.P


$(OBJ_DIR)/imagequant.o : imagequant.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/kdop.P: kdop.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/kdop.P


$(OBJ_DIR)/kdop.o : kdop.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lightdesc.P: lightdesc.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lightdesc.P


$(OBJ_DIR)/lightdesc.o : lightdesc.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mathlib_base.P: mathlib_base.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mathlib_base.P


$(OBJ_DIR)/mathlib_base.o : mathlib_base.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/planefit.P: planefit.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/planefit.P


$(OBJ_DIR)/planefit.o : planefit.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/polygon.P: polygon.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/polygon.P


$(OBJ_DIR)/polygon.o : polygon.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/polyhedron.P: polyhedron.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/polyhedron.P


$(OBJ_DIR)/polyhedron.o : polyhedron.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/powsse.P: powsse.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/powsse.P


$(OBJ_DIR)/powsse.o : powsse.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/quantize.P: quantize.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/quantize.P


$(OBJ_DIR)/quantize.o : quantize.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/randsse.P: randsse.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/randsse.P


$(OBJ_DIR)/randsse.o : randsse.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/simdvectormatrix.P: simdvectormatrix.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/simdvectormatrix.P


$(OBJ_DIR)/simdvectormatrix.o : simdvectormatrix.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/simplex.P: simplex.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/simplex.P


$(OBJ_DIR)/simplex.o : simplex.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sparse_convolution_noise.P: sparse_convolution_noise.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sparse_convolution_noise.P


$(OBJ_DIR)/sparse_convolution_noise.o : sparse_convolution_noise.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/spherical.P: spherical.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/spherical.P


$(OBJ_DIR)/spherical.o : spherical.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sse.P: sse.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sse.P


$(OBJ_DIR)/sse.o : sse.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sseconst.P: sseconst.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sseconst.P


$(OBJ_DIR)/sseconst.o : sseconst.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/ssenoise.P: ssenoise.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/ssenoise.P


$(OBJ_DIR)/ssenoise.o : ssenoise.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vmatrix.P: vmatrix.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vmatrix.P


$(OBJ_DIR)/vmatrix.o : vmatrix.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



