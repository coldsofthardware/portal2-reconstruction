NAME=stdshader_dx9
SRCROOT=../..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\..\game\bin;%path% if exist ..\..\devtools\bin\vpc.exe ..\..\devtools\bin\vpc.exe -crcstring __ -crc stdshader_dx9.vpc d2b81e39 -crc ../../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../../vpc_scripts/version.vpc e99ef467 -crc ../../vpc_scripts/source_video_base.vpc 03ef5f3e -crc stdshader_dx9_inc.vpc e3f37ffc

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
DEFINES= -DUSE_SDL -DGL -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=stdshader_dx9 -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DSTDSHADER_DX9_DLL_EXPORT -DFAST_MATERIALVAR_ACCESS -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../../thirdparty/SDL2 /usr/include/SDL2 /usr/include/x86_64-linux-gnu ../../common ../../public ../../public/tier0 ../../public/tier1 fxctmp9 vshtmp9 .. 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../../game/bin/stdshader_dx9_linux.so
OUTPUTFILE=$(OBJ_DIR)/stdshader_dx9_linux.so



CPPFILES= \
    ../../public/tier0/memoverride.cpp \
    ./accumbuff4sample.cpp \
    ./accumbuff5sample.cpp \
    ./aftershock.cpp \
    ./aftershock_helper.cpp \
    ./basevsshader.cpp \
    ./bik_dx90.cpp \
    ./black.cpp \
    ./bloom.cpp \
    ./blurfilterx.cpp \
    ./blurfiltery.cpp \
    ./bufferclearobeystencil_dx9.cpp \
    ./cable_dx9.cpp \
    ./cloak.cpp \
    ./cloak_blended_pass_helper.cpp \
    ./cloak_dx9_helper.cpp \
    ./colorcorrection.cpp \
    ./debugmrttexture.cpp \
    ./debugtextureview.cpp \
    ./decalmodulate_dx9.cpp \
    ./depthoffield_dx9.cpp \
    ./depthwrite.cpp \
    ./downsample.cpp \
    ./downsample_nohdr.cpp \
    ./emissive_scroll_blended_pass_helper.cpp \
    ./engine_post_dx9.cpp \
    ./eyeglint_dx9.cpp \
    ./eyes_dx8_dx9_helper.cpp \
    ./eyes_dx9.cpp \
    ./eye_refract.cpp \
    ./eye_refract_helper.cpp \
    ./filmdust.cpp \
    ./filmgrain.cpp \
    ./flesh_interior_blended_pass_helper.cpp \
    ./floatcombine.cpp \
    ./floatcombine_autoexpose.cpp \
    ./floattoscreen.cpp \
    ./floattoscreen_vanilla.cpp \
    ./gamecontrols.cpp \
    ./hdrcombineto16bit.cpp \
    ./hdrselectrange.cpp \
    ./hsl_filmgrain_pass1.cpp \
    ./hsl_filmgrain_pass2.cpp \
    ./hsv.cpp \
    ./introscreenspaceeffect.cpp \
    ./lightmappedgeneric_dx9.cpp \
    ./lightmappedgeneric_dx9_helper.cpp \
    ./lightmappedpaint_dx9_helper.cpp \
    ./lightmappedreflective.cpp \
    ./modulate_dx9.cpp \
    ./monitorscreen_dx9.cpp \
    ./motion_blur_dx9.cpp \
    ./object_motion_blur_dx9.cpp \
    ./occlusion_dx9.cpp \
    ./paintblob_dx9.cpp \
    ./paintblob_helper.cpp \
    ./particlelitgeneric_dx9.cpp \
    ./particlelitgeneric_dx9_helper.cpp \
    ./particlesphere_dx9.cpp \
    ./phong_dx9_helper.cpp \
    ./portal.cpp \
    ./portalstaticoverlay.cpp \
    ./portal_refract.cpp \
    ./portal_refract_helper.cpp \
    ./prototype.cpp \
    ./prototype_helper.cpp \
    ./proto_ice.cpp \
    ./proto_ice_helper.cpp \
    ./refract.cpp \
    ./refract_dx9_helper.cpp \
    ./sample4x4.cpp \
    ./sample4x4_blend.cpp \
    ./screenspace_general.cpp \
    ./shadow.cpp \
    ./shadowbuild_dx9.cpp \
    ./shadowmodel_dx9.cpp \
    ./shatteredglass.cpp \
    ./showz.cpp \
    ./sky_hdr_dx9.cpp \
    ./solidenergy_dx9.cpp \
    ./solidenergy_dx9_helper.cpp \
    ./splinerope.cpp \
    ./spritecard.cpp \
    ./sprite_dx9.cpp \
    ./teeth.cpp \
    ./treeleaf.cpp \
    ./unlitgeneric_dx9.cpp \
    ./unlittwotexture_dx9.cpp \
    ./vertexlitgeneric_dx9.cpp \
    ./vertexlitgeneric_dx9_helper.cpp \
    ./volume_clouds.cpp \
    ./volume_clouds_helper.cpp \
    ./vortwarp_dx9.cpp \
    ./water.cpp \
    ./windowimposter_dx90.cpp \
    ./wireframe_dx9.cpp \
    ./worldimposter.cpp \
    ./worldtwotextureblend.cpp \
    ./worldvertextransition.cpp \
    ./worldvertextransition_dx8_helper.cpp \
    ./writestencil_dx9.cpp \
    ./writez_dx9.cpp \


LIBFILES = \
    ../../lib/public/linux64/interfaces_linux.a \
    -L../../lib/public/linux64 -ltier0_linux \
    -L../../lib/public/linux64 -lvstdlib_linux \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/shaderlib_linux.a \


LIBFILENAMES = \
    ../../lib/public/linux64/interfaces_linux.a \
    ../../lib/public/linux64/libtier0_linux.so \
    ../../lib/public/linux64/libvstdlib_linux.so \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/shaderlib_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/memoverride.P: ../../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/accumbuff4sample.P: ./accumbuff4sample.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/accumbuff4sample.P


$(OBJ_DIR)/accumbuff4sample.o : ./accumbuff4sample.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/accumbuff5sample.P: ./accumbuff5sample.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/accumbuff5sample.P


$(OBJ_DIR)/accumbuff5sample.o : ./accumbuff5sample.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/aftershock.P: ./aftershock.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/aftershock.P


$(OBJ_DIR)/aftershock.o : ./aftershock.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/aftershock_helper.P: ./aftershock_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/aftershock_helper.P


$(OBJ_DIR)/aftershock_helper.o : ./aftershock_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/basevsshader.P: ./basevsshader.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/basevsshader.P


$(OBJ_DIR)/basevsshader.o : ./basevsshader.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bik_dx90.P: ./bik_dx90.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bik_dx90.P


$(OBJ_DIR)/bik_dx90.o : ./bik_dx90.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/black.P: ./black.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/black.P


$(OBJ_DIR)/black.o : ./black.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bloom.P: ./bloom.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bloom.P


$(OBJ_DIR)/bloom.o : ./bloom.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/blurfilterx.P: ./blurfilterx.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/blurfilterx.P


$(OBJ_DIR)/blurfilterx.o : ./blurfilterx.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/blurfiltery.P: ./blurfiltery.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/blurfiltery.P


$(OBJ_DIR)/blurfiltery.o : ./blurfiltery.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bufferclearobeystencil_dx9.P: ./bufferclearobeystencil_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bufferclearobeystencil_dx9.P


$(OBJ_DIR)/bufferclearobeystencil_dx9.o : ./bufferclearobeystencil_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cable_dx9.P: ./cable_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cable_dx9.P


$(OBJ_DIR)/cable_dx9.o : ./cable_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cloak.P: ./cloak.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cloak.P


$(OBJ_DIR)/cloak.o : ./cloak.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cloak_blended_pass_helper.P: ./cloak_blended_pass_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cloak_blended_pass_helper.P


$(OBJ_DIR)/cloak_blended_pass_helper.o : ./cloak_blended_pass_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cloak_dx9_helper.P: ./cloak_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cloak_dx9_helper.P


$(OBJ_DIR)/cloak_dx9_helper.o : ./cloak_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/colorcorrection.P: ./colorcorrection.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/colorcorrection.P


$(OBJ_DIR)/colorcorrection.o : ./colorcorrection.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/debugmrttexture.P: ./debugmrttexture.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/debugmrttexture.P


$(OBJ_DIR)/debugmrttexture.o : ./debugmrttexture.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/debugtextureview.P: ./debugtextureview.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/debugtextureview.P


$(OBJ_DIR)/debugtextureview.o : ./debugtextureview.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/decalmodulate_dx9.P: ./decalmodulate_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/decalmodulate_dx9.P


$(OBJ_DIR)/decalmodulate_dx9.o : ./decalmodulate_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/depthoffield_dx9.P: ./depthoffield_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/depthoffield_dx9.P


$(OBJ_DIR)/depthoffield_dx9.o : ./depthoffield_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/depthwrite.P: ./depthwrite.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/depthwrite.P


$(OBJ_DIR)/depthwrite.o : ./depthwrite.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/downsample.P: ./downsample.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/downsample.P


$(OBJ_DIR)/downsample.o : ./downsample.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/downsample_nohdr.P: ./downsample_nohdr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/downsample_nohdr.P


$(OBJ_DIR)/downsample_nohdr.o : ./downsample_nohdr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/emissive_scroll_blended_pass_helper.P: ./emissive_scroll_blended_pass_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/emissive_scroll_blended_pass_helper.P


$(OBJ_DIR)/emissive_scroll_blended_pass_helper.o : ./emissive_scroll_blended_pass_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/engine_post_dx9.P: ./engine_post_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/engine_post_dx9.P


$(OBJ_DIR)/engine_post_dx9.o : ./engine_post_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/eyeglint_dx9.P: ./eyeglint_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/eyeglint_dx9.P


$(OBJ_DIR)/eyeglint_dx9.o : ./eyeglint_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/eyes_dx8_dx9_helper.P: ./eyes_dx8_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/eyes_dx8_dx9_helper.P


$(OBJ_DIR)/eyes_dx8_dx9_helper.o : ./eyes_dx8_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/eyes_dx9.P: ./eyes_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/eyes_dx9.P


$(OBJ_DIR)/eyes_dx9.o : ./eyes_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/eye_refract.P: ./eye_refract.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/eye_refract.P


$(OBJ_DIR)/eye_refract.o : ./eye_refract.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/eye_refract_helper.P: ./eye_refract_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/eye_refract_helper.P


$(OBJ_DIR)/eye_refract_helper.o : ./eye_refract_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filmdust.P: ./filmdust.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filmdust.P


$(OBJ_DIR)/filmdust.o : ./filmdust.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filmgrain.P: ./filmgrain.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filmgrain.P


$(OBJ_DIR)/filmgrain.o : ./filmgrain.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/flesh_interior_blended_pass_helper.P: ./flesh_interior_blended_pass_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/flesh_interior_blended_pass_helper.P


$(OBJ_DIR)/flesh_interior_blended_pass_helper.o : ./flesh_interior_blended_pass_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/floatcombine.P: ./floatcombine.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/floatcombine.P


$(OBJ_DIR)/floatcombine.o : ./floatcombine.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/floatcombine_autoexpose.P: ./floatcombine_autoexpose.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/floatcombine_autoexpose.P


$(OBJ_DIR)/floatcombine_autoexpose.o : ./floatcombine_autoexpose.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/floattoscreen.P: ./floattoscreen.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/floattoscreen.P


$(OBJ_DIR)/floattoscreen.o : ./floattoscreen.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/floattoscreen_vanilla.P: ./floattoscreen_vanilla.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/floattoscreen_vanilla.P


$(OBJ_DIR)/floattoscreen_vanilla.o : ./floattoscreen_vanilla.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gamecontrols.P: ./gamecontrols.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gamecontrols.P


$(OBJ_DIR)/gamecontrols.o : ./gamecontrols.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hdrcombineto16bit.P: ./hdrcombineto16bit.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hdrcombineto16bit.P


$(OBJ_DIR)/hdrcombineto16bit.o : ./hdrcombineto16bit.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hdrselectrange.P: ./hdrselectrange.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hdrselectrange.P


$(OBJ_DIR)/hdrselectrange.o : ./hdrselectrange.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hsl_filmgrain_pass1.P: ./hsl_filmgrain_pass1.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hsl_filmgrain_pass1.P


$(OBJ_DIR)/hsl_filmgrain_pass1.o : ./hsl_filmgrain_pass1.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hsl_filmgrain_pass2.P: ./hsl_filmgrain_pass2.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hsl_filmgrain_pass2.P


$(OBJ_DIR)/hsl_filmgrain_pass2.o : ./hsl_filmgrain_pass2.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hsv.P: ./hsv.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hsv.P


$(OBJ_DIR)/hsv.o : ./hsv.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/introscreenspaceeffect.P: ./introscreenspaceeffect.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/introscreenspaceeffect.P


$(OBJ_DIR)/introscreenspaceeffect.o : ./introscreenspaceeffect.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lightmappedgeneric_dx9.P: ./lightmappedgeneric_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lightmappedgeneric_dx9.P


$(OBJ_DIR)/lightmappedgeneric_dx9.o : ./lightmappedgeneric_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lightmappedgeneric_dx9_helper.P: ./lightmappedgeneric_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lightmappedgeneric_dx9_helper.P


$(OBJ_DIR)/lightmappedgeneric_dx9_helper.o : ./lightmappedgeneric_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lightmappedpaint_dx9_helper.P: ./lightmappedpaint_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lightmappedpaint_dx9_helper.P


$(OBJ_DIR)/lightmappedpaint_dx9_helper.o : ./lightmappedpaint_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lightmappedreflective.P: ./lightmappedreflective.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lightmappedreflective.P


$(OBJ_DIR)/lightmappedreflective.o : ./lightmappedreflective.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/modulate_dx9.P: ./modulate_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/modulate_dx9.P


$(OBJ_DIR)/modulate_dx9.o : ./modulate_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/monitorscreen_dx9.P: ./monitorscreen_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/monitorscreen_dx9.P


$(OBJ_DIR)/monitorscreen_dx9.o : ./monitorscreen_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/motion_blur_dx9.P: ./motion_blur_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/motion_blur_dx9.P


$(OBJ_DIR)/motion_blur_dx9.o : ./motion_blur_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/object_motion_blur_dx9.P: ./object_motion_blur_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/object_motion_blur_dx9.P


$(OBJ_DIR)/object_motion_blur_dx9.o : ./object_motion_blur_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/occlusion_dx9.P: ./occlusion_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/occlusion_dx9.P


$(OBJ_DIR)/occlusion_dx9.o : ./occlusion_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/paintblob_dx9.P: ./paintblob_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/paintblob_dx9.P


$(OBJ_DIR)/paintblob_dx9.o : ./paintblob_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/paintblob_helper.P: ./paintblob_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/paintblob_helper.P


$(OBJ_DIR)/paintblob_helper.o : ./paintblob_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/particlelitgeneric_dx9.P: ./particlelitgeneric_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/particlelitgeneric_dx9.P


$(OBJ_DIR)/particlelitgeneric_dx9.o : ./particlelitgeneric_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/particlelitgeneric_dx9_helper.P: ./particlelitgeneric_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/particlelitgeneric_dx9_helper.P


$(OBJ_DIR)/particlelitgeneric_dx9_helper.o : ./particlelitgeneric_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/particlesphere_dx9.P: ./particlesphere_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/particlesphere_dx9.P


$(OBJ_DIR)/particlesphere_dx9.o : ./particlesphere_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/phong_dx9_helper.P: ./phong_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/phong_dx9_helper.P


$(OBJ_DIR)/phong_dx9_helper.o : ./phong_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/portal.P: ./portal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/portal.P


$(OBJ_DIR)/portal.o : ./portal.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/portalstaticoverlay.P: ./portalstaticoverlay.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/portalstaticoverlay.P


$(OBJ_DIR)/portalstaticoverlay.o : ./portalstaticoverlay.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/portal_refract.P: ./portal_refract.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/portal_refract.P


$(OBJ_DIR)/portal_refract.o : ./portal_refract.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/portal_refract_helper.P: ./portal_refract_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/portal_refract_helper.P


$(OBJ_DIR)/portal_refract_helper.o : ./portal_refract_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/prototype.P: ./prototype.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/prototype.P


$(OBJ_DIR)/prototype.o : ./prototype.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/prototype_helper.P: ./prototype_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/prototype_helper.P


$(OBJ_DIR)/prototype_helper.o : ./prototype_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/proto_ice.P: ./proto_ice.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/proto_ice.P


$(OBJ_DIR)/proto_ice.o : ./proto_ice.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/proto_ice_helper.P: ./proto_ice_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/proto_ice_helper.P


$(OBJ_DIR)/proto_ice_helper.o : ./proto_ice_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/refract.P: ./refract.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/refract.P


$(OBJ_DIR)/refract.o : ./refract.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/refract_dx9_helper.P: ./refract_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/refract_dx9_helper.P


$(OBJ_DIR)/refract_dx9_helper.o : ./refract_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sample4x4.P: ./sample4x4.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sample4x4.P


$(OBJ_DIR)/sample4x4.o : ./sample4x4.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sample4x4_blend.P: ./sample4x4_blend.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sample4x4_blend.P


$(OBJ_DIR)/sample4x4_blend.o : ./sample4x4_blend.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/screenspace_general.P: ./screenspace_general.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/screenspace_general.P


$(OBJ_DIR)/screenspace_general.o : ./screenspace_general.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shadow.P: ./shadow.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shadow.P


$(OBJ_DIR)/shadow.o : ./shadow.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shadowbuild_dx9.P: ./shadowbuild_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shadowbuild_dx9.P


$(OBJ_DIR)/shadowbuild_dx9.o : ./shadowbuild_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shadowmodel_dx9.P: ./shadowmodel_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shadowmodel_dx9.P


$(OBJ_DIR)/shadowmodel_dx9.o : ./shadowmodel_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shatteredglass.P: ./shatteredglass.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shatteredglass.P


$(OBJ_DIR)/shatteredglass.o : ./shatteredglass.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/showz.P: ./showz.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/showz.P


$(OBJ_DIR)/showz.o : ./showz.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sky_hdr_dx9.P: ./sky_hdr_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sky_hdr_dx9.P


$(OBJ_DIR)/sky_hdr_dx9.o : ./sky_hdr_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/solidenergy_dx9.P: ./solidenergy_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/solidenergy_dx9.P


$(OBJ_DIR)/solidenergy_dx9.o : ./solidenergy_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/solidenergy_dx9_helper.P: ./solidenergy_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/solidenergy_dx9_helper.P


$(OBJ_DIR)/solidenergy_dx9_helper.o : ./solidenergy_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/splinerope.P: ./splinerope.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/splinerope.P


$(OBJ_DIR)/splinerope.o : ./splinerope.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/spritecard.P: ./spritecard.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/spritecard.P


$(OBJ_DIR)/spritecard.o : ./spritecard.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sprite_dx9.P: ./sprite_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sprite_dx9.P


$(OBJ_DIR)/sprite_dx9.o : ./sprite_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/teeth.P: ./teeth.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/teeth.P


$(OBJ_DIR)/teeth.o : ./teeth.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/treeleaf.P: ./treeleaf.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/treeleaf.P


$(OBJ_DIR)/treeleaf.o : ./treeleaf.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/unlitgeneric_dx9.P: ./unlitgeneric_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/unlitgeneric_dx9.P


$(OBJ_DIR)/unlitgeneric_dx9.o : ./unlitgeneric_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/unlittwotexture_dx9.P: ./unlittwotexture_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/unlittwotexture_dx9.P


$(OBJ_DIR)/unlittwotexture_dx9.o : ./unlittwotexture_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vertexlitgeneric_dx9.P: ./vertexlitgeneric_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vertexlitgeneric_dx9.P


$(OBJ_DIR)/vertexlitgeneric_dx9.o : ./vertexlitgeneric_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vertexlitgeneric_dx9_helper.P: ./vertexlitgeneric_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vertexlitgeneric_dx9_helper.P


$(OBJ_DIR)/vertexlitgeneric_dx9_helper.o : ./vertexlitgeneric_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/volume_clouds.P: ./volume_clouds.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/volume_clouds.P


$(OBJ_DIR)/volume_clouds.o : ./volume_clouds.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/volume_clouds_helper.P: ./volume_clouds_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/volume_clouds_helper.P


$(OBJ_DIR)/volume_clouds_helper.o : ./volume_clouds_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vortwarp_dx9.P: ./vortwarp_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vortwarp_dx9.P


$(OBJ_DIR)/vortwarp_dx9.o : ./vortwarp_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/water.P: ./water.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/water.P


$(OBJ_DIR)/water.o : ./water.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/windowimposter_dx90.P: ./windowimposter_dx90.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/windowimposter_dx90.P


$(OBJ_DIR)/windowimposter_dx90.o : ./windowimposter_dx90.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/wireframe_dx9.P: ./wireframe_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/wireframe_dx9.P


$(OBJ_DIR)/wireframe_dx9.o : ./wireframe_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/worldimposter.P: ./worldimposter.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/worldimposter.P


$(OBJ_DIR)/worldimposter.o : ./worldimposter.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/worldtwotextureblend.P: ./worldtwotextureblend.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/worldtwotextureblend.P


$(OBJ_DIR)/worldtwotextureblend.o : ./worldtwotextureblend.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/worldvertextransition.P: ./worldvertextransition.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/worldvertextransition.P


$(OBJ_DIR)/worldvertextransition.o : ./worldvertextransition.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/worldvertextransition_dx8_helper.P: ./worldvertextransition_dx8_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/worldvertextransition_dx8_helper.P


$(OBJ_DIR)/worldvertextransition_dx8_helper.o : ./worldvertextransition_dx8_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/writestencil_dx9.P: ./writestencil_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/writestencil_dx9.P


$(OBJ_DIR)/writestencil_dx9.o : ./writestencil_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/writez_dx9.P: ./writez_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/writez_dx9.P


$(OBJ_DIR)/writez_dx9.o : ./writez_dx9.cpp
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
DEFINES= -DUSE_SDL -DGL -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=stdshader_dx9 -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DSTDSHADER_DX9_DLL_EXPORT -DFAST_MATERIALVAR_ACCESS -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../../thirdparty/SDL2 /usr/include/SDL2 /usr/include/x86_64-linux-gnu ../../common ../../public ../../public/tier0 ../../public/tier1 fxctmp9 vshtmp9 .. 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../../game/bin/stdshader_dx9_linux.so
OUTPUTFILE=$(OBJ_DIR)/stdshader_dx9_linux.so



CPPFILES= \
    ../../public/tier0/memoverride.cpp \
    ./accumbuff4sample.cpp \
    ./accumbuff5sample.cpp \
    ./aftershock.cpp \
    ./aftershock_helper.cpp \
    ./basevsshader.cpp \
    ./bik_dx90.cpp \
    ./black.cpp \
    ./bloom.cpp \
    ./blurfilterx.cpp \
    ./blurfiltery.cpp \
    ./bufferclearobeystencil_dx9.cpp \
    ./cable_dx9.cpp \
    ./cloak.cpp \
    ./cloak_blended_pass_helper.cpp \
    ./cloak_dx9_helper.cpp \
    ./colorcorrection.cpp \
    ./debugmrttexture.cpp \
    ./debugtextureview.cpp \
    ./decalmodulate_dx9.cpp \
    ./depthoffield_dx9.cpp \
    ./depthwrite.cpp \
    ./downsample.cpp \
    ./downsample_nohdr.cpp \
    ./emissive_scroll_blended_pass_helper.cpp \
    ./engine_post_dx9.cpp \
    ./eyeglint_dx9.cpp \
    ./eyes_dx8_dx9_helper.cpp \
    ./eyes_dx9.cpp \
    ./eye_refract.cpp \
    ./eye_refract_helper.cpp \
    ./filmdust.cpp \
    ./filmgrain.cpp \
    ./flesh_interior_blended_pass_helper.cpp \
    ./floatcombine.cpp \
    ./floatcombine_autoexpose.cpp \
    ./floattoscreen.cpp \
    ./floattoscreen_vanilla.cpp \
    ./gamecontrols.cpp \
    ./hdrcombineto16bit.cpp \
    ./hdrselectrange.cpp \
    ./hsl_filmgrain_pass1.cpp \
    ./hsl_filmgrain_pass2.cpp \
    ./hsv.cpp \
    ./introscreenspaceeffect.cpp \
    ./lightmappedgeneric_dx9.cpp \
    ./lightmappedgeneric_dx9_helper.cpp \
    ./lightmappedpaint_dx9_helper.cpp \
    ./lightmappedreflective.cpp \
    ./modulate_dx9.cpp \
    ./monitorscreen_dx9.cpp \
    ./motion_blur_dx9.cpp \
    ./object_motion_blur_dx9.cpp \
    ./occlusion_dx9.cpp \
    ./paintblob_dx9.cpp \
    ./paintblob_helper.cpp \
    ./particlelitgeneric_dx9.cpp \
    ./particlelitgeneric_dx9_helper.cpp \
    ./particlesphere_dx9.cpp \
    ./phong_dx9_helper.cpp \
    ./portal.cpp \
    ./portalstaticoverlay.cpp \
    ./portal_refract.cpp \
    ./portal_refract_helper.cpp \
    ./prototype.cpp \
    ./prototype_helper.cpp \
    ./proto_ice.cpp \
    ./proto_ice_helper.cpp \
    ./refract.cpp \
    ./refract_dx9_helper.cpp \
    ./sample4x4.cpp \
    ./sample4x4_blend.cpp \
    ./screenspace_general.cpp \
    ./shadow.cpp \
    ./shadowbuild_dx9.cpp \
    ./shadowmodel_dx9.cpp \
    ./shatteredglass.cpp \
    ./showz.cpp \
    ./sky_hdr_dx9.cpp \
    ./solidenergy_dx9.cpp \
    ./solidenergy_dx9_helper.cpp \
    ./splinerope.cpp \
    ./spritecard.cpp \
    ./sprite_dx9.cpp \
    ./teeth.cpp \
    ./treeleaf.cpp \
    ./unlitgeneric_dx9.cpp \
    ./unlittwotexture_dx9.cpp \
    ./vertexlitgeneric_dx9.cpp \
    ./vertexlitgeneric_dx9_helper.cpp \
    ./volume_clouds.cpp \
    ./volume_clouds_helper.cpp \
    ./vortwarp_dx9.cpp \
    ./water.cpp \
    ./windowimposter_dx90.cpp \
    ./wireframe_dx9.cpp \
    ./worldimposter.cpp \
    ./worldtwotextureblend.cpp \
    ./worldvertextransition.cpp \
    ./worldvertextransition_dx8_helper.cpp \
    ./writestencil_dx9.cpp \
    ./writez_dx9.cpp \


LIBFILES = \
    ../../lib/public/linux64/interfaces_linux.a \
    -L../../lib/public/linux64 -ltier0_linux \
    -L../../lib/public/linux64 -lvstdlib_linux \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/shaderlib_linux.a \


LIBFILENAMES = \
    ../../lib/public/linux64/interfaces_linux.a \
    ../../lib/public/linux64/libtier0_linux.so \
    ../../lib/public/linux64/libvstdlib_linux.so \
    ../../lib/public/linux64/tier1_linux.a \
    ../../lib/public/mathlib_linux.a \
    ../../lib/public/shaderlib_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/memoverride.P: ../../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/accumbuff4sample.P: ./accumbuff4sample.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/accumbuff4sample.P


$(OBJ_DIR)/accumbuff4sample.o : ./accumbuff4sample.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/accumbuff5sample.P: ./accumbuff5sample.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/accumbuff5sample.P


$(OBJ_DIR)/accumbuff5sample.o : ./accumbuff5sample.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/aftershock.P: ./aftershock.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/aftershock.P


$(OBJ_DIR)/aftershock.o : ./aftershock.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/aftershock_helper.P: ./aftershock_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/aftershock_helper.P


$(OBJ_DIR)/aftershock_helper.o : ./aftershock_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/basevsshader.P: ./basevsshader.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/basevsshader.P


$(OBJ_DIR)/basevsshader.o : ./basevsshader.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bik_dx90.P: ./bik_dx90.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bik_dx90.P


$(OBJ_DIR)/bik_dx90.o : ./bik_dx90.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/black.P: ./black.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/black.P


$(OBJ_DIR)/black.o : ./black.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bloom.P: ./bloom.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bloom.P


$(OBJ_DIR)/bloom.o : ./bloom.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/blurfilterx.P: ./blurfilterx.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/blurfilterx.P


$(OBJ_DIR)/blurfilterx.o : ./blurfilterx.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/blurfiltery.P: ./blurfiltery.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/blurfiltery.P


$(OBJ_DIR)/blurfiltery.o : ./blurfiltery.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bufferclearobeystencil_dx9.P: ./bufferclearobeystencil_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bufferclearobeystencil_dx9.P


$(OBJ_DIR)/bufferclearobeystencil_dx9.o : ./bufferclearobeystencil_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cable_dx9.P: ./cable_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cable_dx9.P


$(OBJ_DIR)/cable_dx9.o : ./cable_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cloak.P: ./cloak.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cloak.P


$(OBJ_DIR)/cloak.o : ./cloak.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cloak_blended_pass_helper.P: ./cloak_blended_pass_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cloak_blended_pass_helper.P


$(OBJ_DIR)/cloak_blended_pass_helper.o : ./cloak_blended_pass_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cloak_dx9_helper.P: ./cloak_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cloak_dx9_helper.P


$(OBJ_DIR)/cloak_dx9_helper.o : ./cloak_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/colorcorrection.P: ./colorcorrection.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/colorcorrection.P


$(OBJ_DIR)/colorcorrection.o : ./colorcorrection.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/debugmrttexture.P: ./debugmrttexture.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/debugmrttexture.P


$(OBJ_DIR)/debugmrttexture.o : ./debugmrttexture.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/debugtextureview.P: ./debugtextureview.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/debugtextureview.P


$(OBJ_DIR)/debugtextureview.o : ./debugtextureview.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/decalmodulate_dx9.P: ./decalmodulate_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/decalmodulate_dx9.P


$(OBJ_DIR)/decalmodulate_dx9.o : ./decalmodulate_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/depthoffield_dx9.P: ./depthoffield_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/depthoffield_dx9.P


$(OBJ_DIR)/depthoffield_dx9.o : ./depthoffield_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/depthwrite.P: ./depthwrite.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/depthwrite.P


$(OBJ_DIR)/depthwrite.o : ./depthwrite.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/downsample.P: ./downsample.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/downsample.P


$(OBJ_DIR)/downsample.o : ./downsample.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/downsample_nohdr.P: ./downsample_nohdr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/downsample_nohdr.P


$(OBJ_DIR)/downsample_nohdr.o : ./downsample_nohdr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/emissive_scroll_blended_pass_helper.P: ./emissive_scroll_blended_pass_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/emissive_scroll_blended_pass_helper.P


$(OBJ_DIR)/emissive_scroll_blended_pass_helper.o : ./emissive_scroll_blended_pass_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/engine_post_dx9.P: ./engine_post_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/engine_post_dx9.P


$(OBJ_DIR)/engine_post_dx9.o : ./engine_post_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/eyeglint_dx9.P: ./eyeglint_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/eyeglint_dx9.P


$(OBJ_DIR)/eyeglint_dx9.o : ./eyeglint_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/eyes_dx8_dx9_helper.P: ./eyes_dx8_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/eyes_dx8_dx9_helper.P


$(OBJ_DIR)/eyes_dx8_dx9_helper.o : ./eyes_dx8_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/eyes_dx9.P: ./eyes_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/eyes_dx9.P


$(OBJ_DIR)/eyes_dx9.o : ./eyes_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/eye_refract.P: ./eye_refract.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/eye_refract.P


$(OBJ_DIR)/eye_refract.o : ./eye_refract.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/eye_refract_helper.P: ./eye_refract_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/eye_refract_helper.P


$(OBJ_DIR)/eye_refract_helper.o : ./eye_refract_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filmdust.P: ./filmdust.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filmdust.P


$(OBJ_DIR)/filmdust.o : ./filmdust.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filmgrain.P: ./filmgrain.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filmgrain.P


$(OBJ_DIR)/filmgrain.o : ./filmgrain.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/flesh_interior_blended_pass_helper.P: ./flesh_interior_blended_pass_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/flesh_interior_blended_pass_helper.P


$(OBJ_DIR)/flesh_interior_blended_pass_helper.o : ./flesh_interior_blended_pass_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/floatcombine.P: ./floatcombine.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/floatcombine.P


$(OBJ_DIR)/floatcombine.o : ./floatcombine.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/floatcombine_autoexpose.P: ./floatcombine_autoexpose.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/floatcombine_autoexpose.P


$(OBJ_DIR)/floatcombine_autoexpose.o : ./floatcombine_autoexpose.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/floattoscreen.P: ./floattoscreen.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/floattoscreen.P


$(OBJ_DIR)/floattoscreen.o : ./floattoscreen.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/floattoscreen_vanilla.P: ./floattoscreen_vanilla.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/floattoscreen_vanilla.P


$(OBJ_DIR)/floattoscreen_vanilla.o : ./floattoscreen_vanilla.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gamecontrols.P: ./gamecontrols.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gamecontrols.P


$(OBJ_DIR)/gamecontrols.o : ./gamecontrols.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hdrcombineto16bit.P: ./hdrcombineto16bit.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hdrcombineto16bit.P


$(OBJ_DIR)/hdrcombineto16bit.o : ./hdrcombineto16bit.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hdrselectrange.P: ./hdrselectrange.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hdrselectrange.P


$(OBJ_DIR)/hdrselectrange.o : ./hdrselectrange.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hsl_filmgrain_pass1.P: ./hsl_filmgrain_pass1.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hsl_filmgrain_pass1.P


$(OBJ_DIR)/hsl_filmgrain_pass1.o : ./hsl_filmgrain_pass1.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hsl_filmgrain_pass2.P: ./hsl_filmgrain_pass2.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hsl_filmgrain_pass2.P


$(OBJ_DIR)/hsl_filmgrain_pass2.o : ./hsl_filmgrain_pass2.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hsv.P: ./hsv.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hsv.P


$(OBJ_DIR)/hsv.o : ./hsv.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/introscreenspaceeffect.P: ./introscreenspaceeffect.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/introscreenspaceeffect.P


$(OBJ_DIR)/introscreenspaceeffect.o : ./introscreenspaceeffect.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lightmappedgeneric_dx9.P: ./lightmappedgeneric_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lightmappedgeneric_dx9.P


$(OBJ_DIR)/lightmappedgeneric_dx9.o : ./lightmappedgeneric_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lightmappedgeneric_dx9_helper.P: ./lightmappedgeneric_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lightmappedgeneric_dx9_helper.P


$(OBJ_DIR)/lightmappedgeneric_dx9_helper.o : ./lightmappedgeneric_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lightmappedpaint_dx9_helper.P: ./lightmappedpaint_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lightmappedpaint_dx9_helper.P


$(OBJ_DIR)/lightmappedpaint_dx9_helper.o : ./lightmappedpaint_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lightmappedreflective.P: ./lightmappedreflective.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lightmappedreflective.P


$(OBJ_DIR)/lightmappedreflective.o : ./lightmappedreflective.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/modulate_dx9.P: ./modulate_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/modulate_dx9.P


$(OBJ_DIR)/modulate_dx9.o : ./modulate_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/monitorscreen_dx9.P: ./monitorscreen_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/monitorscreen_dx9.P


$(OBJ_DIR)/monitorscreen_dx9.o : ./monitorscreen_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/motion_blur_dx9.P: ./motion_blur_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/motion_blur_dx9.P


$(OBJ_DIR)/motion_blur_dx9.o : ./motion_blur_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/object_motion_blur_dx9.P: ./object_motion_blur_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/object_motion_blur_dx9.P


$(OBJ_DIR)/object_motion_blur_dx9.o : ./object_motion_blur_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/occlusion_dx9.P: ./occlusion_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/occlusion_dx9.P


$(OBJ_DIR)/occlusion_dx9.o : ./occlusion_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/paintblob_dx9.P: ./paintblob_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/paintblob_dx9.P


$(OBJ_DIR)/paintblob_dx9.o : ./paintblob_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/paintblob_helper.P: ./paintblob_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/paintblob_helper.P


$(OBJ_DIR)/paintblob_helper.o : ./paintblob_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/particlelitgeneric_dx9.P: ./particlelitgeneric_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/particlelitgeneric_dx9.P


$(OBJ_DIR)/particlelitgeneric_dx9.o : ./particlelitgeneric_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/particlelitgeneric_dx9_helper.P: ./particlelitgeneric_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/particlelitgeneric_dx9_helper.P


$(OBJ_DIR)/particlelitgeneric_dx9_helper.o : ./particlelitgeneric_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/particlesphere_dx9.P: ./particlesphere_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/particlesphere_dx9.P


$(OBJ_DIR)/particlesphere_dx9.o : ./particlesphere_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/phong_dx9_helper.P: ./phong_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/phong_dx9_helper.P


$(OBJ_DIR)/phong_dx9_helper.o : ./phong_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/portal.P: ./portal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/portal.P


$(OBJ_DIR)/portal.o : ./portal.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/portalstaticoverlay.P: ./portalstaticoverlay.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/portalstaticoverlay.P


$(OBJ_DIR)/portalstaticoverlay.o : ./portalstaticoverlay.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/portal_refract.P: ./portal_refract.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/portal_refract.P


$(OBJ_DIR)/portal_refract.o : ./portal_refract.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/portal_refract_helper.P: ./portal_refract_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/portal_refract_helper.P


$(OBJ_DIR)/portal_refract_helper.o : ./portal_refract_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/prototype.P: ./prototype.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/prototype.P


$(OBJ_DIR)/prototype.o : ./prototype.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/prototype_helper.P: ./prototype_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/prototype_helper.P


$(OBJ_DIR)/prototype_helper.o : ./prototype_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/proto_ice.P: ./proto_ice.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/proto_ice.P


$(OBJ_DIR)/proto_ice.o : ./proto_ice.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/proto_ice_helper.P: ./proto_ice_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/proto_ice_helper.P


$(OBJ_DIR)/proto_ice_helper.o : ./proto_ice_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/refract.P: ./refract.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/refract.P


$(OBJ_DIR)/refract.o : ./refract.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/refract_dx9_helper.P: ./refract_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/refract_dx9_helper.P


$(OBJ_DIR)/refract_dx9_helper.o : ./refract_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sample4x4.P: ./sample4x4.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sample4x4.P


$(OBJ_DIR)/sample4x4.o : ./sample4x4.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sample4x4_blend.P: ./sample4x4_blend.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sample4x4_blend.P


$(OBJ_DIR)/sample4x4_blend.o : ./sample4x4_blend.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/screenspace_general.P: ./screenspace_general.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/screenspace_general.P


$(OBJ_DIR)/screenspace_general.o : ./screenspace_general.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shadow.P: ./shadow.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shadow.P


$(OBJ_DIR)/shadow.o : ./shadow.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shadowbuild_dx9.P: ./shadowbuild_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shadowbuild_dx9.P


$(OBJ_DIR)/shadowbuild_dx9.o : ./shadowbuild_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shadowmodel_dx9.P: ./shadowmodel_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shadowmodel_dx9.P


$(OBJ_DIR)/shadowmodel_dx9.o : ./shadowmodel_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shatteredglass.P: ./shatteredglass.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shatteredglass.P


$(OBJ_DIR)/shatteredglass.o : ./shatteredglass.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/showz.P: ./showz.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/showz.P


$(OBJ_DIR)/showz.o : ./showz.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sky_hdr_dx9.P: ./sky_hdr_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sky_hdr_dx9.P


$(OBJ_DIR)/sky_hdr_dx9.o : ./sky_hdr_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/solidenergy_dx9.P: ./solidenergy_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/solidenergy_dx9.P


$(OBJ_DIR)/solidenergy_dx9.o : ./solidenergy_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/solidenergy_dx9_helper.P: ./solidenergy_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/solidenergy_dx9_helper.P


$(OBJ_DIR)/solidenergy_dx9_helper.o : ./solidenergy_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/splinerope.P: ./splinerope.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/splinerope.P


$(OBJ_DIR)/splinerope.o : ./splinerope.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/spritecard.P: ./spritecard.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/spritecard.P


$(OBJ_DIR)/spritecard.o : ./spritecard.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sprite_dx9.P: ./sprite_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sprite_dx9.P


$(OBJ_DIR)/sprite_dx9.o : ./sprite_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/teeth.P: ./teeth.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/teeth.P


$(OBJ_DIR)/teeth.o : ./teeth.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/treeleaf.P: ./treeleaf.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/treeleaf.P


$(OBJ_DIR)/treeleaf.o : ./treeleaf.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/unlitgeneric_dx9.P: ./unlitgeneric_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/unlitgeneric_dx9.P


$(OBJ_DIR)/unlitgeneric_dx9.o : ./unlitgeneric_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/unlittwotexture_dx9.P: ./unlittwotexture_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/unlittwotexture_dx9.P


$(OBJ_DIR)/unlittwotexture_dx9.o : ./unlittwotexture_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vertexlitgeneric_dx9.P: ./vertexlitgeneric_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vertexlitgeneric_dx9.P


$(OBJ_DIR)/vertexlitgeneric_dx9.o : ./vertexlitgeneric_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vertexlitgeneric_dx9_helper.P: ./vertexlitgeneric_dx9_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vertexlitgeneric_dx9_helper.P


$(OBJ_DIR)/vertexlitgeneric_dx9_helper.o : ./vertexlitgeneric_dx9_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/volume_clouds.P: ./volume_clouds.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/volume_clouds.P


$(OBJ_DIR)/volume_clouds.o : ./volume_clouds.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/volume_clouds_helper.P: ./volume_clouds_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/volume_clouds_helper.P


$(OBJ_DIR)/volume_clouds_helper.o : ./volume_clouds_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vortwarp_dx9.P: ./vortwarp_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vortwarp_dx9.P


$(OBJ_DIR)/vortwarp_dx9.o : ./vortwarp_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/water.P: ./water.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/water.P


$(OBJ_DIR)/water.o : ./water.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/windowimposter_dx90.P: ./windowimposter_dx90.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/windowimposter_dx90.P


$(OBJ_DIR)/windowimposter_dx90.o : ./windowimposter_dx90.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/wireframe_dx9.P: ./wireframe_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/wireframe_dx9.P


$(OBJ_DIR)/wireframe_dx9.o : ./wireframe_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/worldimposter.P: ./worldimposter.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/worldimposter.P


$(OBJ_DIR)/worldimposter.o : ./worldimposter.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/worldtwotextureblend.P: ./worldtwotextureblend.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/worldtwotextureblend.P


$(OBJ_DIR)/worldtwotextureblend.o : ./worldtwotextureblend.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/worldvertextransition.P: ./worldvertextransition.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/worldvertextransition.P


$(OBJ_DIR)/worldvertextransition.o : ./worldvertextransition.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/worldvertextransition_dx8_helper.P: ./worldvertextransition_dx8_helper.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/worldvertextransition_dx8_helper.P


$(OBJ_DIR)/worldvertextransition_dx8_helper.o : ./worldvertextransition_dx8_helper.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/writestencil_dx9.P: ./writestencil_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/writestencil_dx9.P


$(OBJ_DIR)/writestencil_dx9.o : ./writestencil_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/writez_dx9.P: ./writez_dx9.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/writez_dx9.P


$(OBJ_DIR)/writez_dx9.o : ./writez_dx9.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



