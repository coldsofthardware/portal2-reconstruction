NAME=engine
SRCROOT=..
TARGET_PLATFORM=linux

# VPC uses the CRCCHECK string to determine if it needs to rebuild the makefile.
CRCCHECK=set path=..\..\game\bin;%path% if exist ..\devtools\bin\vpc.exe ..\devtools\bin\vpc.exe -crcstring __ -crc engine.vpc 8811570a -crc engine_inc.vpc 3829a867 -crc ../vpc_scripts/source_dll_base.vpc 87aa2ff5 -crc ../vpc_scripts/source_dll_posix_base.vpc 22626759 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_posix_base.vpc 5cdbfe78 -crc ../vpc_scripts/version.vpc e99ef467 -crc ../vpc_scripts/source_video_base.vpc 03ef5f3e -crc ./engine_linux_excludes.vpc 8aa642e0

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
GCC_ExtraLinkerFlags=-z muldefs -L/usr/lib32 -L/usr/lib -L../thirdparty/sdl/build/.libs
SymbolVisibility=hidden
OptimizerLevel=-gdwarf-2 -g2 $(OptimizerLevel_CompilerSpecific)
SystemLibraries=-L../lib/public/linux32 -lSDL2
DEFINES= -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=engine -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DUSE_SDL -DUSE_CONVARS -DVOICE_OVER_IP -DBUMPMAP -D__USEA3D -D_ADD_EAX_ -DENGINE_DLL -DVERSION_SAFE_STEAM_API_INTERFACES -DPROTECTED_THINGS_ENABLE -DUSE_BREAKPAD_HANDLER -DPORTAL2 -DPORTAL2_PUZZLEMAKER -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 ./ ./audio ./audio/private ./audio/private/snd_op_sys ./audio/public ../thirdparty/SDL2 /usr/include/SDL2 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/engine_linux.so
OUTPUTFILE=$(OBJ_DIR)/engine_linux.so



CPPFILES= \
    ../avi/bink.cpp \
    ../common/language.cpp \
    ../common/netmessages.cpp \
    ../common/randoverride.cpp \
    ../common/sourceappinfo.cpp \
    ../common/steamid.cpp \
    ../common/vgui/vgui_basebudgetpanel.cpp \
    ../common/vgui/vgui_budgetbargraphpanel.cpp \
    ../common/vgui/vgui_budgethistorypanel.cpp \
    ../common/vgui/vgui_budgetpanelshared.cpp \
    ../engine/paint.cpp \
    ../public/blockingudpsocket.cpp \
    ../public/bsptreedata.cpp \
    ../public/builddisp.cpp \
    ../public/collisionutils.cpp \
    ../public/dispcoll_common.cpp \
    ../public/disp_common.cpp \
    ../public/disp_powerinfo.cpp \
    ../public/dt_recv.cpp \
    ../public/dt_send.cpp \
    ../public/dt_utlvector_common.cpp \
    ../public/dt_utlvector_recv.cpp \
    ../public/dt_utlvector_send.cpp \
    ../public/editor_sendcommand.cpp \
    ../public/filesystem_helpers.cpp \
    ../public/filesystem_init.cpp \
    ../public/lumpfiles.cpp \
    ../public/networkvar.cpp \
    ../public/phonemeconverter.cpp \
    ../public/registry.cpp \
    ../public/scratchpad3d.cpp \
    ../public/sentence.cpp \
    ../public/studio.cpp \
    ../public/tier0/memoverride.cpp \
    ../public/vallocator.cpp \
    ../public/vgui_controls/vgui_controls.cpp \
    ../public/xunzip.cpp \
    ../public/xzip.cpp \
    ./../public/crtmemdebug.cpp \
    ./audio/audio_pch.cpp \
    ./audio/private/mpafile.cpp \
    ./audio/private/mpaheader.cpp \
    ./audio/private/snd_dev_common.cpp \
    ./audio/private/snd_dev_sdl.cpp \
    ./audio/private/snd_dma.cpp \
    ./audio/private/snd_dsp.cpp \
    ./audio/private/snd_mix.cpp \
    ./audio/private/snd_mixgroups.cpp \
    ./audio/private/snd_mp3_source.cpp \
    ./audio/private/snd_op_sys/sos_entry_match_system.cpp \
    ./audio/private/snd_op_sys/sos_op.cpp \
    ./audio/private/snd_op_sys/sos_op_block_entry.cpp \
    ./audio/private/snd_op_sys/sos_op_convar.cpp \
    ./audio/private/snd_op_sys/sos_op_dashboard.cpp \
    ./audio/private/snd_op_sys/sos_op_delta.cpp \
    ./audio/private/snd_op_sys/sos_op_distant_dsp.cpp \
    ./audio/private/snd_op_sys/sos_op_entity_info.cpp \
    ./audio/private/snd_op_sys/sos_op_entry_time.cpp \
    ./audio/private/snd_op_sys/sos_op_falloff.cpp \
    ./audio/private/snd_op_sys/sos_op_filters.cpp \
    ./audio/private/snd_op_sys/sos_op_iterate_merge_speakers.cpp \
    ./audio/private/snd_op_sys/sos_op_map_name.cpp \
    ./audio/private/snd_op_sys/sos_op_math.cpp \
    ./audio/private/snd_op_sys/sos_op_mixer.cpp \
    ./audio/private/snd_op_sys/sos_op_mixlayer.cpp \
    ./audio/private/snd_op_sys/sos_op_occlusion.cpp \
    ./audio/private/snd_op_sys/sos_op_opvar.cpp \
    ./audio/private/snd_op_sys/sos_op_output.cpp \
    ./audio/private/snd_op_sys/sos_op_platform.cpp \
    ./audio/private/snd_op_sys/sos_op_player_info.cpp \
    ./audio/private/snd_op_sys/sos_op_pos_vec8.cpp \
    ./audio/private/snd_op_sys/sos_op_source_info.cpp \
    ./audio/private/snd_op_sys/sos_op_spatialize.cpp \
    ./audio/private/snd_op_sys/sos_op_start_entry.cpp \
    ./audio/private/snd_op_sys/sos_op_stop_entry.cpp \
    ./audio/private/snd_op_sys/sos_op_sys_time.cpp \
    ./audio/private/snd_op_sys/sos_op_tracks.cpp \
    ./audio/private/snd_op_sys/sos_op_util.cpp \
    ./audio/private/snd_op_sys/sos_system.cpp \
    ./audio/private/snd_posix.cpp \
    ./audio/private/snd_sentence_mixer.cpp \
    ./audio/private/snd_stubs.cpp \
    ./audio/private/snd_wave_data.cpp \
    ./audio/private/snd_wave_mixer.cpp \
    ./audio/private/snd_wave_mixer_adpcm.cpp \
    ./audio/private/snd_wave_mixer_mp3.cpp \
    ./audio/private/snd_wave_source.cpp \
    ./audio/private/snd_wave_temp.cpp \
    ./audio/private/snd_win.cpp \
    ./audio/private/vbrheader.cpp \
    ./audio/private/voice.cpp \
    ./audio/private/voice_gain.cpp \
    ./audio/private/voice_mixer_controls_openal.cpp \
    ./audio/private/voice_record_openal.cpp \
    ./audio/private/voice_sound_engine_interface.cpp \
    ./audio/private/voice_wavefile.cpp \
    ./audio/private/vox.cpp \
    ./baseautocompletefilelist.cpp \
    ./baseclient.cpp \
    ./baseclientstate.cpp \
    ./baseserver.cpp \
    ./bitbuf_errorhandler.cpp \
    ./blackbox.cpp \
    ./brushbatchrender.cpp \
    ./bugreporter.cpp \
    ./buildcubemaps.cpp \
    ./buildmodelforworld.cpp \
    ./buildnum.cpp \
    ./cbenchmark.cpp \
    ./cdll_engine_int.cpp \
    ./changeframelist.cpp \
    ./cheatcodes.cpp \
    ./checksum_engine.cpp \
    ./client.cpp \
    ./clientframe.cpp \
    ./client_pch.cpp \
    ./clockdriftmgr.cpp \
    ./cl_bounded_cvars.cpp \
    ./cl_demo.cpp \
    ./cl_demoaction.cpp \
    ./cl_demoactioneditors.cpp \
    ./cl_demoactionmanager.cpp \
    ./cl_demoaction_types.cpp \
    ./cl_demoeditorpanel.cpp \
    ./cl_demosmootherpanel.cpp \
    ./cl_demouipanel.cpp \
    ./cl_entityreport.cpp \
    ./cl_ents_parse.cpp \
    ./cl_foguipanel.cpp \
    ./cl_localnetworkbackdoor.cpp \
    ./cl_main.cpp \
    ./cl_parse_event.cpp \
    ./cl_pluginhelpers.cpp \
    ./cl_pred.cpp \
    ./cl_rcon.cpp \
    ./cl_splitscreen.cpp \
    ./cl_steamauth.cpp \
    ./cl_texturelistpanel.cpp \
    ./cl_txviewpanel.cpp \
    ./cmd.cpp \
    ./cmodel.cpp \
    ./cmodel_bsp.cpp \
    ./cmodel_disp.cpp \
    ./colorcorrectionpanel.cpp \
    ./common.cpp \
    ./console.cpp \
    ./cvar.cpp \
    ./debugoverlay.cpp \
    ./debug_leafvis.cpp \
    ./decals.cpp \
    ./decal_clip.cpp \
    ./demobuffer.cpp \
    ./demofile.cpp \
    ./devshotgenerator.cpp \
    ./disp.cpp \
    ./disp_defs.cpp \
    ./disp_helpers.cpp \
    ./disp_interface.cpp \
    ./disp_mapload.cpp \
    ./download.cpp \
    ./downloadlistgenerator.cpp \
    ./downloadthread.cpp \
    ./dt.cpp \
    ./dt_common_eng.cpp \
    ./dt_encode.cpp \
    ./dt_instrumentation.cpp \
    ./dt_instrumentation_server.cpp \
    ./dt_localtransfer.cpp \
    ./dt_recv_decoder.cpp \
    ./dt_recv_eng.cpp \
    ./dt_send_eng.cpp \
    ./dt_stack.cpp \
    ./dt_test.cpp \
    ./enginesingleuserfilter.cpp \
    ./enginesoundclient.cpp \
    ./enginesoundserver.cpp \
    ./enginestats.cpp \
    ./enginethreads.cpp \
    ./enginetool.cpp \
    ./enginetrace.cpp \
    ./engsoundservice.cpp \
    ./filesystem_engine.cpp \
    ./filetransfermgr.cpp \
    ./gameeventmanager.cpp \
    ./gameeventmanagerold.cpp \
    ./gameeventtransmitter.cpp \
    ./gametrace_engine.cpp \
    ./gl_draw.cpp \
    ./gl_drawlights.cpp \
    ./gl_lightmap.cpp \
    ./gl_matsysiface.cpp \
    ./gl_rlight.cpp \
    ./gl_rmain.cpp \
    ./gl_rmisc.cpp \
    ./gl_rsurf.cpp \
    ./gl_screen.cpp \
    ./gl_shader.cpp \
    ./gl_warp.cpp \
    ./hltvclient.cpp \
    ./hltvclientstate.cpp \
    ./hltvdemo.cpp \
    ./hltvserver.cpp \
    ./hltvtest.cpp \
    ./host.cpp \
    ./host_cmd.cpp \
    ./host_listmaps.cpp \
    ./host_phonehome.cpp \
    ./host_saverestore.cpp \
    ./host_state.cpp \
    ./imagepacker.cpp \
    ./initmathlib.cpp \
    ./keys.cpp \
    ./lightcache.cpp \
    ./loadscreenupdate.cpp \
    ./localnetworkbackdoor.cpp \
    ./l_studio.cpp \
    ./mapreslistgenerator.cpp \
    ./materialproxyfactory.cpp \
    ./matsys_interface.cpp \
    ./mem_fgets.cpp \
    ./modelinfo.cpp \
    ./modelloader.cpp \
    ./mod_vis.cpp \
    ./netconsole.cpp \
    ./networkstringtable.cpp \
    ./networkstringtableclient.cpp \
    ./networkstringtableitem.cpp \
    ./networkstringtableserver.cpp \
    ./net_chan.cpp \
    ./net_steamsocketmgr.cpp \
    ./net_support.cpp \
    ./net_synctags.cpp \
    ./net_ws.cpp \
    ./net_ws_queued_packet_sender.cpp \
    ./occlusionsystem.cpp \
    ./overlay.cpp \
    ./packed_entity.cpp \
    ./perfuipanel.cpp \
    ./precache.cpp \
    ./pr_edict.cpp \
    ./pure_server.cpp \
    ./quakedef.cpp \
    ./randomstream.cpp \
    ./render_pch.cpp \
    ./replay.cpp \
    ./replayclient.cpp \
    ./replaydemo.cpp \
    ./replayhistorymanager.cpp \
    ./replayserver.cpp \
    ./rpt_engine.cpp \
    ./r_areaportal.cpp \
    ./r_decal.cpp \
    ./r_efx.cpp \
    ./r_linefile.cpp \
    ./saverestore_filesystem.cpp \
    ./saverestore_filesystem_passthrough.cpp \
    ./servermsghandler.cpp \
    ./server_pch.cpp \
    ./shadowmgr.cpp \
    ./singleplayersharedmemory.cpp \
    ./snd_io.cpp \
    ./sound_shared.cpp \
    ./spatialpartition.cpp \
    ./staticpropmgr.cpp \
    ./sv_client.cpp \
    ./sv_ents_write.cpp \
    ./sv_filter.cpp \
    ./sv_framesnapshot.cpp \
    ./sv_ipratelimit.cpp \
    ./sv_log.cpp \
    ./sv_main.cpp \
    ./sv_master.cpp \
    ./sv_master_legacy.cpp \
    ./sv_packedentities.cpp \
    ./sv_plugin.cpp \
    ./sv_precache.cpp \
    ./sv_rcon.cpp \
    ./sv_redirect.cpp \
    ./sv_remoteaccess.cpp \
    ./sv_steamauth.cpp \
    ./sv_uploaddata.cpp \
    ./sv_uploadgamestats.cpp \
    ./sys_dll.cpp \
    ./sys_dll2.cpp \
    ./sys_engine.cpp \
    ./sys_getmodes.cpp \
    ./sys_linuxwind.cpp \
    ./sys_mainwind.cpp \
    ./testscriptmgr.cpp \
    ./tmessage.cpp \
    ./toolframework.cpp \
    ./traceinit.cpp \
    ./vengineserver_impl.cpp \
    ./vgui_askconnectpanel.cpp \
    ./vgui_basepanel.cpp \
    ./vgui_baseui_interface.cpp \
    ./vgui_budgetpanel.cpp \
    ./vgui_debugsystempanel.cpp \
    ./vgui_drawtreepanel.cpp \
    ./vgui_helpers.cpp \
    ./vgui_texturebudgetpanel.cpp \
    ./vgui_vprofgraphpanel.cpp \
    ./vgui_vprofpanel.cpp \
    ./vgui_watermark.cpp \
    ./view.cpp \
    ./voiceserver_impl.cpp \
    ./vprof_engine.cpp \
    ./vprof_record.cpp \
    ./world.cpp \
    ./xboxsystem.cpp \
    ./zone.cpp \


LIBFILES = \
    ../lib/common/binklnx.a \
    ../lib/common/linux64/bzip2_linux.a \
    ../lib/common/linux64/jpeglib_linux.a \
    ../lib/public/appframework_linux.a \
    ../lib/public/bitmap_linux.a \
    ../lib/public/dmxloader_linux.a \
    -L../lib/public -lsteam_api_linux \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/matsys_controls_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \
    ../lib/public/vgui_controls_linux.a \
    ../lib/public/videocfg_linux.a \
    ../lib/public/vtf_linux.a \


LIBFILENAMES = \
    ../lib/common/binklnx.a \
    ../lib/common/linux64/bzip2_linux.a \
    ../lib/common/linux64/jpeglib_linux.a \
    ../lib/public/appframework_linux.a \
    ../lib/public/bitmap_linux.a \
    ../lib/public/dmxloader_linux.a \
    ../lib/public/libsteam_api_linux.so \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/matsys_controls_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \
    ../lib/public/vgui_controls_linux.a \
    ../lib/public/videocfg_linux.a \
    ../lib/public/vtf_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/bink.P: ../avi/bink.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bink.P


$(OBJ_DIR)/bink.o : ../avi/bink.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/language.P: ../common/language.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/language.P


$(OBJ_DIR)/language.o : ../common/language.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/netmessages.P: ../common/netmessages.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/netmessages.P


$(OBJ_DIR)/netmessages.o : ../common/netmessages.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/randoverride.P: ../common/randoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/randoverride.P


$(OBJ_DIR)/randoverride.o : ../common/randoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sourceappinfo.P: ../common/sourceappinfo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sourceappinfo.P


$(OBJ_DIR)/sourceappinfo.o : ../common/sourceappinfo.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/steamid.P: ../common/steamid.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/steamid.P


$(OBJ_DIR)/steamid.o : ../common/steamid.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_basebudgetpanel.P: ../common/vgui/vgui_basebudgetpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_basebudgetpanel.P


$(OBJ_DIR)/vgui_basebudgetpanel.o : ../common/vgui/vgui_basebudgetpanel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_budgetbargraphpanel.P: ../common/vgui/vgui_budgetbargraphpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_budgetbargraphpanel.P


$(OBJ_DIR)/vgui_budgetbargraphpanel.o : ../common/vgui/vgui_budgetbargraphpanel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_budgethistorypanel.P: ../common/vgui/vgui_budgethistorypanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_budgethistorypanel.P


$(OBJ_DIR)/vgui_budgethistorypanel.o : ../common/vgui/vgui_budgethistorypanel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_budgetpanelshared.P: ../common/vgui/vgui_budgetpanelshared.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_budgetpanelshared.P


$(OBJ_DIR)/vgui_budgetpanelshared.o : ../common/vgui/vgui_budgetpanelshared.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/paint.P: ../engine/paint.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/paint.P


$(OBJ_DIR)/paint.o : ../engine/paint.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/blockingudpsocket.P: ../public/blockingudpsocket.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/blockingudpsocket.P


$(OBJ_DIR)/blockingudpsocket.o : ../public/blockingudpsocket.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bsptreedata.P: ../public/bsptreedata.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bsptreedata.P


$(OBJ_DIR)/bsptreedata.o : ../public/bsptreedata.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/builddisp.P: ../public/builddisp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/builddisp.P


$(OBJ_DIR)/builddisp.o : ../public/builddisp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/collisionutils.P: ../public/collisionutils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/collisionutils.P


$(OBJ_DIR)/collisionutils.o : ../public/collisionutils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dispcoll_common.P: ../public/dispcoll_common.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dispcoll_common.P


$(OBJ_DIR)/dispcoll_common.o : ../public/dispcoll_common.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_common.P: ../public/disp_common.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_common.P


$(OBJ_DIR)/disp_common.o : ../public/disp_common.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_powerinfo.P: ../public/disp_powerinfo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_powerinfo.P


$(OBJ_DIR)/disp_powerinfo.o : ../public/disp_powerinfo.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_recv.P: ../public/dt_recv.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_recv.P


$(OBJ_DIR)/dt_recv.o : ../public/dt_recv.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_send.P: ../public/dt_send.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_send.P


$(OBJ_DIR)/dt_send.o : ../public/dt_send.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_utlvector_common.P: ../public/dt_utlvector_common.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_utlvector_common.P


$(OBJ_DIR)/dt_utlvector_common.o : ../public/dt_utlvector_common.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_utlvector_recv.P: ../public/dt_utlvector_recv.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_utlvector_recv.P


$(OBJ_DIR)/dt_utlvector_recv.o : ../public/dt_utlvector_recv.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_utlvector_send.P: ../public/dt_utlvector_send.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_utlvector_send.P


$(OBJ_DIR)/dt_utlvector_send.o : ../public/dt_utlvector_send.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/editor_sendcommand.P: ../public/editor_sendcommand.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/editor_sendcommand.P


$(OBJ_DIR)/editor_sendcommand.o : ../public/editor_sendcommand.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filesystem_helpers.P: ../public/filesystem_helpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_helpers.P


$(OBJ_DIR)/filesystem_helpers.o : ../public/filesystem_helpers.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filesystem_init.P: ../public/filesystem_init.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_init.P


$(OBJ_DIR)/filesystem_init.o : ../public/filesystem_init.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lumpfiles.P: ../public/lumpfiles.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lumpfiles.P


$(OBJ_DIR)/lumpfiles.o : ../public/lumpfiles.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/networkvar.P: ../public/networkvar.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/networkvar.P


$(OBJ_DIR)/networkvar.o : ../public/networkvar.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/phonemeconverter.P: ../public/phonemeconverter.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/phonemeconverter.P


$(OBJ_DIR)/phonemeconverter.o : ../public/phonemeconverter.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/registry.P: ../public/registry.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/registry.P


$(OBJ_DIR)/registry.o : ../public/registry.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/scratchpad3d.P: ../public/scratchpad3d.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/scratchpad3d.P


$(OBJ_DIR)/scratchpad3d.o : ../public/scratchpad3d.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sentence.P: ../public/sentence.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sentence.P


$(OBJ_DIR)/sentence.o : ../public/sentence.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/studio.P: ../public/studio.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/studio.P


$(OBJ_DIR)/studio.o : ../public/studio.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vallocator.P: ../public/vallocator.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vallocator.P


$(OBJ_DIR)/vallocator.o : ../public/vallocator.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_controls.P: ../public/vgui_controls/vgui_controls.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_controls.P


$(OBJ_DIR)/vgui_controls.o : ../public/vgui_controls/vgui_controls.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/xunzip.P: ../public/xunzip.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/xunzip.P


$(OBJ_DIR)/xunzip.o : ../public/xunzip.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/xzip.P: ../public/xzip.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/xzip.P


$(OBJ_DIR)/xzip.o : ../public/xzip.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/crtmemdebug.P: ./../public/crtmemdebug.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/crtmemdebug.P


$(OBJ_DIR)/crtmemdebug.o : ./../public/crtmemdebug.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/audio_pch.P: ./audio/audio_pch.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/audio_pch.P


$(OBJ_DIR)/audio_pch.h.P: audio_pch.h
	$(GEN_DEP_PCH_FILE)

-include $(OBJ_DIR)/audio_pch.h.P

$(OBJ_DIR)/audio_pch.h.gch : audio_pch.h
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/audio_pch.o : ./audio/audio_pch.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mpafile.P: ./audio/private/mpafile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mpafile.P


$(OBJ_DIR)/mpafile.o : ./audio/private/mpafile.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mpaheader.P: ./audio/private/mpaheader.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mpaheader.P


$(OBJ_DIR)/mpaheader.o : ./audio/private/mpaheader.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_dev_common.P: ./audio/private/snd_dev_common.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_dev_common.P


$(OBJ_DIR)/snd_dev_common.o : ./audio/private/snd_dev_common.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_dev_sdl.P: ./audio/private/snd_dev_sdl.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_dev_sdl.P


$(OBJ_DIR)/snd_dev_sdl.o : ./audio/private/snd_dev_sdl.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_dma.P: ./audio/private/snd_dma.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_dma.P


$(OBJ_DIR)/snd_dma.o : ./audio/private/snd_dma.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_dsp.P: ./audio/private/snd_dsp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_dsp.P


$(OBJ_DIR)/snd_dsp.o : ./audio/private/snd_dsp.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_mix.P: ./audio/private/snd_mix.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_mix.P


$(OBJ_DIR)/snd_mix.o : ./audio/private/snd_mix.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_mixgroups.P: ./audio/private/snd_mixgroups.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_mixgroups.P


$(OBJ_DIR)/snd_mixgroups.o : ./audio/private/snd_mixgroups.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_mp3_source.P: ./audio/private/snd_mp3_source.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_mp3_source.P


$(OBJ_DIR)/snd_mp3_source.o : ./audio/private/snd_mp3_source.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_entry_match_system.P: ./audio/private/snd_op_sys/sos_entry_match_system.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_entry_match_system.P


$(OBJ_DIR)/sos_entry_match_system.o : ./audio/private/snd_op_sys/sos_entry_match_system.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op.P: ./audio/private/snd_op_sys/sos_op.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op.P


$(OBJ_DIR)/sos_op.o : ./audio/private/snd_op_sys/sos_op.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_block_entry.P: ./audio/private/snd_op_sys/sos_op_block_entry.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_block_entry.P


$(OBJ_DIR)/sos_op_block_entry.o : ./audio/private/snd_op_sys/sos_op_block_entry.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_convar.P: ./audio/private/snd_op_sys/sos_op_convar.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_convar.P


$(OBJ_DIR)/sos_op_convar.o : ./audio/private/snd_op_sys/sos_op_convar.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_dashboard.P: ./audio/private/snd_op_sys/sos_op_dashboard.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_dashboard.P


$(OBJ_DIR)/sos_op_dashboard.o : ./audio/private/snd_op_sys/sos_op_dashboard.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_delta.P: ./audio/private/snd_op_sys/sos_op_delta.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_delta.P


$(OBJ_DIR)/sos_op_delta.o : ./audio/private/snd_op_sys/sos_op_delta.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_distant_dsp.P: ./audio/private/snd_op_sys/sos_op_distant_dsp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_distant_dsp.P


$(OBJ_DIR)/sos_op_distant_dsp.o : ./audio/private/snd_op_sys/sos_op_distant_dsp.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_entity_info.P: ./audio/private/snd_op_sys/sos_op_entity_info.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_entity_info.P


$(OBJ_DIR)/sos_op_entity_info.o : ./audio/private/snd_op_sys/sos_op_entity_info.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_entry_time.P: ./audio/private/snd_op_sys/sos_op_entry_time.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_entry_time.P


$(OBJ_DIR)/sos_op_entry_time.o : ./audio/private/snd_op_sys/sos_op_entry_time.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_falloff.P: ./audio/private/snd_op_sys/sos_op_falloff.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_falloff.P


$(OBJ_DIR)/sos_op_falloff.o : ./audio/private/snd_op_sys/sos_op_falloff.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_filters.P: ./audio/private/snd_op_sys/sos_op_filters.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_filters.P


$(OBJ_DIR)/sos_op_filters.o : ./audio/private/snd_op_sys/sos_op_filters.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_iterate_merge_speakers.P: ./audio/private/snd_op_sys/sos_op_iterate_merge_speakers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_iterate_merge_speakers.P


$(OBJ_DIR)/sos_op_iterate_merge_speakers.o : ./audio/private/snd_op_sys/sos_op_iterate_merge_speakers.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_map_name.P: ./audio/private/snd_op_sys/sos_op_map_name.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_map_name.P


$(OBJ_DIR)/sos_op_map_name.o : ./audio/private/snd_op_sys/sos_op_map_name.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_math.P: ./audio/private/snd_op_sys/sos_op_math.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_math.P


$(OBJ_DIR)/sos_op_math.o : ./audio/private/snd_op_sys/sos_op_math.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_mixer.P: ./audio/private/snd_op_sys/sos_op_mixer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_mixer.P


$(OBJ_DIR)/sos_op_mixer.o : ./audio/private/snd_op_sys/sos_op_mixer.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_mixlayer.P: ./audio/private/snd_op_sys/sos_op_mixlayer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_mixlayer.P


$(OBJ_DIR)/sos_op_mixlayer.o : ./audio/private/snd_op_sys/sos_op_mixlayer.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_occlusion.P: ./audio/private/snd_op_sys/sos_op_occlusion.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_occlusion.P


$(OBJ_DIR)/sos_op_occlusion.o : ./audio/private/snd_op_sys/sos_op_occlusion.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_opvar.P: ./audio/private/snd_op_sys/sos_op_opvar.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_opvar.P


$(OBJ_DIR)/sos_op_opvar.o : ./audio/private/snd_op_sys/sos_op_opvar.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_output.P: ./audio/private/snd_op_sys/sos_op_output.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_output.P


$(OBJ_DIR)/sos_op_output.o : ./audio/private/snd_op_sys/sos_op_output.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_platform.P: ./audio/private/snd_op_sys/sos_op_platform.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_platform.P


$(OBJ_DIR)/sos_op_platform.o : ./audio/private/snd_op_sys/sos_op_platform.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_player_info.P: ./audio/private/snd_op_sys/sos_op_player_info.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_player_info.P


$(OBJ_DIR)/sos_op_player_info.o : ./audio/private/snd_op_sys/sos_op_player_info.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_pos_vec8.P: ./audio/private/snd_op_sys/sos_op_pos_vec8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_pos_vec8.P


$(OBJ_DIR)/sos_op_pos_vec8.o : ./audio/private/snd_op_sys/sos_op_pos_vec8.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_source_info.P: ./audio/private/snd_op_sys/sos_op_source_info.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_source_info.P


$(OBJ_DIR)/sos_op_source_info.o : ./audio/private/snd_op_sys/sos_op_source_info.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_spatialize.P: ./audio/private/snd_op_sys/sos_op_spatialize.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_spatialize.P


$(OBJ_DIR)/sos_op_spatialize.o : ./audio/private/snd_op_sys/sos_op_spatialize.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_start_entry.P: ./audio/private/snd_op_sys/sos_op_start_entry.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_start_entry.P


$(OBJ_DIR)/sos_op_start_entry.o : ./audio/private/snd_op_sys/sos_op_start_entry.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_stop_entry.P: ./audio/private/snd_op_sys/sos_op_stop_entry.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_stop_entry.P


$(OBJ_DIR)/sos_op_stop_entry.o : ./audio/private/snd_op_sys/sos_op_stop_entry.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_sys_time.P: ./audio/private/snd_op_sys/sos_op_sys_time.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_sys_time.P


$(OBJ_DIR)/sos_op_sys_time.o : ./audio/private/snd_op_sys/sos_op_sys_time.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_tracks.P: ./audio/private/snd_op_sys/sos_op_tracks.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_tracks.P


$(OBJ_DIR)/sos_op_tracks.o : ./audio/private/snd_op_sys/sos_op_tracks.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_util.P: ./audio/private/snd_op_sys/sos_op_util.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_util.P


$(OBJ_DIR)/sos_op_util.o : ./audio/private/snd_op_sys/sos_op_util.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_system.P: ./audio/private/snd_op_sys/sos_system.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_system.P


$(OBJ_DIR)/sos_system.o : ./audio/private/snd_op_sys/sos_system.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_posix.P: ./audio/private/snd_posix.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_posix.P


$(OBJ_DIR)/snd_posix.o : ./audio/private/snd_posix.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_sentence_mixer.P: ./audio/private/snd_sentence_mixer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_sentence_mixer.P


$(OBJ_DIR)/snd_sentence_mixer.o : ./audio/private/snd_sentence_mixer.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_stubs.P: ./audio/private/snd_stubs.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_stubs.P


$(OBJ_DIR)/snd_stubs.o : ./audio/private/snd_stubs.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_wave_data.P: ./audio/private/snd_wave_data.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_wave_data.P


$(OBJ_DIR)/snd_wave_data.o : ./audio/private/snd_wave_data.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_wave_mixer.P: ./audio/private/snd_wave_mixer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_wave_mixer.P


$(OBJ_DIR)/snd_wave_mixer.o : ./audio/private/snd_wave_mixer.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_wave_mixer_adpcm.P: ./audio/private/snd_wave_mixer_adpcm.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_wave_mixer_adpcm.P


$(OBJ_DIR)/snd_wave_mixer_adpcm.o : ./audio/private/snd_wave_mixer_adpcm.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_wave_mixer_mp3.P: ./audio/private/snd_wave_mixer_mp3.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_wave_mixer_mp3.P


$(OBJ_DIR)/snd_wave_mixer_mp3.o : ./audio/private/snd_wave_mixer_mp3.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_wave_source.P: ./audio/private/snd_wave_source.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_wave_source.P


$(OBJ_DIR)/snd_wave_source.o : ./audio/private/snd_wave_source.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_wave_temp.P: ./audio/private/snd_wave_temp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_wave_temp.P


$(OBJ_DIR)/snd_wave_temp.o : ./audio/private/snd_wave_temp.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_win.P: ./audio/private/snd_win.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_win.P


$(OBJ_DIR)/snd_win.o : ./audio/private/snd_win.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vbrheader.P: ./audio/private/vbrheader.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vbrheader.P


$(OBJ_DIR)/vbrheader.o : ./audio/private/vbrheader.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/voice.P: ./audio/private/voice.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/voice.P


$(OBJ_DIR)/voice.o : ./audio/private/voice.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/voice_gain.P: ./audio/private/voice_gain.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/voice_gain.P


$(OBJ_DIR)/voice_gain.o : ./audio/private/voice_gain.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/voice_mixer_controls_openal.P: ./audio/private/voice_mixer_controls_openal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/voice_mixer_controls_openal.P


$(OBJ_DIR)/voice_mixer_controls_openal.o : ./audio/private/voice_mixer_controls_openal.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/voice_record_openal.P: ./audio/private/voice_record_openal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/voice_record_openal.P


$(OBJ_DIR)/voice_record_openal.o : ./audio/private/voice_record_openal.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/voice_sound_engine_interface.P: ./audio/private/voice_sound_engine_interface.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/voice_sound_engine_interface.P


$(OBJ_DIR)/voice_sound_engine_interface.o : ./audio/private/voice_sound_engine_interface.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/voice_wavefile.P: ./audio/private/voice_wavefile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/voice_wavefile.P


$(OBJ_DIR)/voice_wavefile.o : ./audio/private/voice_wavefile.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vox.P: ./audio/private/vox.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vox.P


$(OBJ_DIR)/vox.o : ./audio/private/vox.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/baseautocompletefilelist.P: ./baseautocompletefilelist.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/baseautocompletefilelist.P


$(OBJ_DIR)/baseautocompletefilelist.o : ./baseautocompletefilelist.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/baseclient.P: ./baseclient.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/baseclient.P


$(OBJ_DIR)/baseclient.o : ./baseclient.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/baseclientstate.P: ./baseclientstate.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/baseclientstate.P


$(OBJ_DIR)/baseclientstate.o : ./baseclientstate.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/baseserver.P: ./baseserver.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/baseserver.P


$(OBJ_DIR)/baseserver.o : ./baseserver.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bitbuf_errorhandler.P: ./bitbuf_errorhandler.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bitbuf_errorhandler.P


$(OBJ_DIR)/bitbuf_errorhandler.o : ./bitbuf_errorhandler.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/blackbox.P: ./blackbox.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/blackbox.P


$(OBJ_DIR)/blackbox.o : ./blackbox.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/brushbatchrender.P: ./brushbatchrender.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/brushbatchrender.P


$(OBJ_DIR)/brushbatchrender.o : ./brushbatchrender.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bugreporter.P: ./bugreporter.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bugreporter.P


$(OBJ_DIR)/bugreporter.o : ./bugreporter.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/buildcubemaps.P: ./buildcubemaps.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/buildcubemaps.P


$(OBJ_DIR)/buildcubemaps.o : ./buildcubemaps.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/buildmodelforworld.P: ./buildmodelforworld.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/buildmodelforworld.P


$(OBJ_DIR)/buildmodelforworld.o : ./buildmodelforworld.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/buildnum.P: ./buildnum.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/buildnum.P


$(OBJ_DIR)/buildnum.o : ./buildnum.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cbenchmark.P: ./cbenchmark.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cbenchmark.P


$(OBJ_DIR)/cbenchmark.o : ./cbenchmark.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cdll_engine_int.P: ./cdll_engine_int.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cdll_engine_int.P


$(OBJ_DIR)/cdll_engine_int.o : ./cdll_engine_int.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/changeframelist.P: ./changeframelist.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/changeframelist.P


$(OBJ_DIR)/changeframelist.o : ./changeframelist.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cheatcodes.P: ./cheatcodes.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cheatcodes.P


$(OBJ_DIR)/cheatcodes.o : ./cheatcodes.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/checksum_engine.P: ./checksum_engine.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/checksum_engine.P


$(OBJ_DIR)/checksum_engine.o : ./checksum_engine.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/client.P: ./client.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/client.P


$(OBJ_DIR)/client.o : ./client.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/clientframe.P: ./clientframe.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/clientframe.P


$(OBJ_DIR)/clientframe.o : ./clientframe.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/client_pch.P: ./client_pch.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/client_pch.P


$(OBJ_DIR)/client_pch.h.P: client_pch.h
	$(GEN_DEP_PCH_FILE)

-include $(OBJ_DIR)/client_pch.h.P

$(OBJ_DIR)/client_pch.h.gch : client_pch.h
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/client_pch.o : ./client_pch.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/clockdriftmgr.P: ./clockdriftmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/clockdriftmgr.P


$(OBJ_DIR)/clockdriftmgr.o : ./clockdriftmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_bounded_cvars.P: ./cl_bounded_cvars.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_bounded_cvars.P


$(OBJ_DIR)/cl_bounded_cvars.o : ./cl_bounded_cvars.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demo.P: ./cl_demo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demo.P


$(OBJ_DIR)/cl_demo.o : ./cl_demo.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demoaction.P: ./cl_demoaction.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demoaction.P


$(OBJ_DIR)/cl_demoaction.o : ./cl_demoaction.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demoactioneditors.P: ./cl_demoactioneditors.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demoactioneditors.P


$(OBJ_DIR)/cl_demoactioneditors.o : ./cl_demoactioneditors.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demoactionmanager.P: ./cl_demoactionmanager.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demoactionmanager.P


$(OBJ_DIR)/cl_demoactionmanager.o : ./cl_demoactionmanager.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demoaction_types.P: ./cl_demoaction_types.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demoaction_types.P


$(OBJ_DIR)/cl_demoaction_types.o : ./cl_demoaction_types.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demoeditorpanel.P: ./cl_demoeditorpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demoeditorpanel.P


$(OBJ_DIR)/cl_demoeditorpanel.o : ./cl_demoeditorpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demosmootherpanel.P: ./cl_demosmootherpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demosmootherpanel.P


$(OBJ_DIR)/cl_demosmootherpanel.o : ./cl_demosmootherpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demouipanel.P: ./cl_demouipanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demouipanel.P


$(OBJ_DIR)/cl_demouipanel.o : ./cl_demouipanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_entityreport.P: ./cl_entityreport.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_entityreport.P


$(OBJ_DIR)/cl_entityreport.o : ./cl_entityreport.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_ents_parse.P: ./cl_ents_parse.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_ents_parse.P


$(OBJ_DIR)/cl_ents_parse.o : ./cl_ents_parse.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_foguipanel.P: ./cl_foguipanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_foguipanel.P


$(OBJ_DIR)/cl_foguipanel.o : ./cl_foguipanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_localnetworkbackdoor.P: ./cl_localnetworkbackdoor.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_localnetworkbackdoor.P


$(OBJ_DIR)/cl_localnetworkbackdoor.o : ./cl_localnetworkbackdoor.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_main.P: ./cl_main.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_main.P


$(OBJ_DIR)/cl_main.o : ./cl_main.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_parse_event.P: ./cl_parse_event.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_parse_event.P


$(OBJ_DIR)/cl_parse_event.o : ./cl_parse_event.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_pluginhelpers.P: ./cl_pluginhelpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_pluginhelpers.P


$(OBJ_DIR)/cl_pluginhelpers.o : ./cl_pluginhelpers.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_pred.P: ./cl_pred.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_pred.P


$(OBJ_DIR)/cl_pred.o : ./cl_pred.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_rcon.P: ./cl_rcon.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_rcon.P


$(OBJ_DIR)/cl_rcon.o : ./cl_rcon.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_splitscreen.P: ./cl_splitscreen.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_splitscreen.P


$(OBJ_DIR)/cl_splitscreen.o : ./cl_splitscreen.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_steamauth.P: ./cl_steamauth.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_steamauth.P


$(OBJ_DIR)/cl_steamauth.o : ./cl_steamauth.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_texturelistpanel.P: ./cl_texturelistpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_texturelistpanel.P


$(OBJ_DIR)/cl_texturelistpanel.o : ./cl_texturelistpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_txviewpanel.P: ./cl_txviewpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_txviewpanel.P


$(OBJ_DIR)/cl_txviewpanel.o : ./cl_txviewpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmd.P: ./cmd.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmd.P


$(OBJ_DIR)/cmd.o : ./cmd.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmodel.P: ./cmodel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmodel.P


$(OBJ_DIR)/cmodel.o : ./cmodel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmodel_bsp.P: ./cmodel_bsp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmodel_bsp.P


$(OBJ_DIR)/cmodel_bsp.o : ./cmodel_bsp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmodel_disp.P: ./cmodel_disp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmodel_disp.P


$(OBJ_DIR)/cmodel_disp.o : ./cmodel_disp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/colorcorrectionpanel.P: ./colorcorrectionpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/colorcorrectionpanel.P


$(OBJ_DIR)/colorcorrectionpanel.o : ./colorcorrectionpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/common.P: ./common.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/common.P


$(OBJ_DIR)/common.o : ./common.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/console.P: ./console.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/console.P


$(OBJ_DIR)/console.o : ./console.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cvar.P: ./cvar.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cvar.P


$(OBJ_DIR)/cvar.o : ./cvar.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/debugoverlay.P: ./debugoverlay.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/debugoverlay.P


$(OBJ_DIR)/debugoverlay.o : ./debugoverlay.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/debug_leafvis.P: ./debug_leafvis.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/debug_leafvis.P


$(OBJ_DIR)/debug_leafvis.o : ./debug_leafvis.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/decals.P: ./decals.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/decals.P


$(OBJ_DIR)/decals.o : ./decals.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/decal_clip.P: ./decal_clip.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/decal_clip.P


$(OBJ_DIR)/decal_clip.o : ./decal_clip.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/demobuffer.P: ./demobuffer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/demobuffer.P


$(OBJ_DIR)/demobuffer.o : ./demobuffer.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/demofile.P: ./demofile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/demofile.P


$(OBJ_DIR)/demofile.o : ./demofile.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/devshotgenerator.P: ./devshotgenerator.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/devshotgenerator.P


$(OBJ_DIR)/devshotgenerator.o : ./devshotgenerator.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp.P: ./disp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp.P


$(OBJ_DIR)/disp.o : ./disp.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_defs.P: ./disp_defs.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_defs.P


$(OBJ_DIR)/disp_defs.o : ./disp_defs.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_helpers.P: ./disp_helpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_helpers.P


$(OBJ_DIR)/disp_helpers.o : ./disp_helpers.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_interface.P: ./disp_interface.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_interface.P


$(OBJ_DIR)/disp_interface.o : ./disp_interface.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_mapload.P: ./disp_mapload.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_mapload.P


$(OBJ_DIR)/disp_mapload.o : ./disp_mapload.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/download.P: ./download.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/download.P


$(OBJ_DIR)/download.o : ./download.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/downloadlistgenerator.P: ./downloadlistgenerator.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/downloadlistgenerator.P


$(OBJ_DIR)/downloadlistgenerator.o : ./downloadlistgenerator.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/downloadthread.P: ./downloadthread.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/downloadthread.P


$(OBJ_DIR)/downloadthread.o : ./downloadthread.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt.P: ./dt.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt.P


$(OBJ_DIR)/dt.o : ./dt.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_common_eng.P: ./dt_common_eng.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_common_eng.P


$(OBJ_DIR)/dt_common_eng.o : ./dt_common_eng.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_encode.P: ./dt_encode.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_encode.P


$(OBJ_DIR)/dt_encode.o : ./dt_encode.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_instrumentation.P: ./dt_instrumentation.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_instrumentation.P


$(OBJ_DIR)/dt_instrumentation.o : ./dt_instrumentation.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_instrumentation_server.P: ./dt_instrumentation_server.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_instrumentation_server.P


$(OBJ_DIR)/dt_instrumentation_server.o : ./dt_instrumentation_server.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_localtransfer.P: ./dt_localtransfer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_localtransfer.P


$(OBJ_DIR)/dt_localtransfer.o : ./dt_localtransfer.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_recv_decoder.P: ./dt_recv_decoder.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_recv_decoder.P


$(OBJ_DIR)/dt_recv_decoder.o : ./dt_recv_decoder.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_recv_eng.P: ./dt_recv_eng.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_recv_eng.P


$(OBJ_DIR)/dt_recv_eng.o : ./dt_recv_eng.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_send_eng.P: ./dt_send_eng.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_send_eng.P


$(OBJ_DIR)/dt_send_eng.o : ./dt_send_eng.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_stack.P: ./dt_stack.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_stack.P


$(OBJ_DIR)/dt_stack.o : ./dt_stack.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_test.P: ./dt_test.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_test.P


$(OBJ_DIR)/dt_test.o : ./dt_test.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/enginesingleuserfilter.P: ./enginesingleuserfilter.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/enginesingleuserfilter.P


$(OBJ_DIR)/enginesingleuserfilter.o : ./enginesingleuserfilter.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/enginesoundclient.P: ./enginesoundclient.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/enginesoundclient.P


$(OBJ_DIR)/enginesoundclient.o : ./enginesoundclient.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/enginesoundserver.P: ./enginesoundserver.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/enginesoundserver.P


$(OBJ_DIR)/enginesoundserver.o : ./enginesoundserver.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/enginestats.P: ./enginestats.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/enginestats.P


$(OBJ_DIR)/enginestats.o : ./enginestats.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/enginethreads.P: ./enginethreads.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/enginethreads.P


$(OBJ_DIR)/enginethreads.o : ./enginethreads.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/enginetool.P: ./enginetool.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/enginetool.P


$(OBJ_DIR)/enginetool.o : ./enginetool.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/enginetrace.P: ./enginetrace.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/enginetrace.P


$(OBJ_DIR)/enginetrace.o : ./enginetrace.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/engsoundservice.P: ./engsoundservice.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/engsoundservice.P


$(OBJ_DIR)/engsoundservice.o : ./engsoundservice.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filesystem_engine.P: ./filesystem_engine.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_engine.P


$(OBJ_DIR)/filesystem_engine.o : ./filesystem_engine.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filetransfermgr.P: ./filetransfermgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filetransfermgr.P


$(OBJ_DIR)/filetransfermgr.o : ./filetransfermgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gameeventmanager.P: ./gameeventmanager.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gameeventmanager.P


$(OBJ_DIR)/gameeventmanager.o : ./gameeventmanager.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gameeventmanagerold.P: ./gameeventmanagerold.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gameeventmanagerold.P


$(OBJ_DIR)/gameeventmanagerold.o : ./gameeventmanagerold.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gameeventtransmitter.P: ./gameeventtransmitter.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gameeventtransmitter.P


$(OBJ_DIR)/gameeventtransmitter.o : ./gameeventtransmitter.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gametrace_engine.P: ./gametrace_engine.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gametrace_engine.P


$(OBJ_DIR)/gametrace_engine.o : ./gametrace_engine.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_draw.P: ./gl_draw.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_draw.P


$(OBJ_DIR)/gl_draw.o : ./gl_draw.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_drawlights.P: ./gl_drawlights.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_drawlights.P


$(OBJ_DIR)/gl_drawlights.o : ./gl_drawlights.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_lightmap.P: ./gl_lightmap.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_lightmap.P


$(OBJ_DIR)/gl_lightmap.o : ./gl_lightmap.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_matsysiface.P: ./gl_matsysiface.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_matsysiface.P


$(OBJ_DIR)/gl_matsysiface.o : ./gl_matsysiface.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_rlight.P: ./gl_rlight.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_rlight.P


$(OBJ_DIR)/gl_rlight.o : ./gl_rlight.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_rmain.P: ./gl_rmain.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_rmain.P


$(OBJ_DIR)/gl_rmain.o : ./gl_rmain.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_rmisc.P: ./gl_rmisc.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_rmisc.P


$(OBJ_DIR)/gl_rmisc.o : ./gl_rmisc.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_rsurf.P: ./gl_rsurf.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_rsurf.P


$(OBJ_DIR)/gl_rsurf.o : ./gl_rsurf.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_screen.P: ./gl_screen.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_screen.P


$(OBJ_DIR)/gl_screen.o : ./gl_screen.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_shader.P: ./gl_shader.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_shader.P


$(OBJ_DIR)/gl_shader.o : ./gl_shader.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_warp.P: ./gl_warp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_warp.P


$(OBJ_DIR)/gl_warp.o : ./gl_warp.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hltvclient.P: ./hltvclient.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hltvclient.P


$(OBJ_DIR)/hltvclient.o : ./hltvclient.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hltvclientstate.P: ./hltvclientstate.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hltvclientstate.P


$(OBJ_DIR)/hltvclientstate.o : ./hltvclientstate.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hltvdemo.P: ./hltvdemo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hltvdemo.P


$(OBJ_DIR)/hltvdemo.o : ./hltvdemo.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hltvserver.P: ./hltvserver.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hltvserver.P


$(OBJ_DIR)/hltvserver.o : ./hltvserver.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hltvtest.P: ./hltvtest.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hltvtest.P


$(OBJ_DIR)/hltvtest.o : ./hltvtest.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/host.P: ./host.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/host.P


$(OBJ_DIR)/host.o : ./host.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/host_cmd.P: ./host_cmd.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/host_cmd.P


$(OBJ_DIR)/host_cmd.o : ./host_cmd.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/host_listmaps.P: ./host_listmaps.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/host_listmaps.P


$(OBJ_DIR)/host_listmaps.o : ./host_listmaps.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/host_phonehome.P: ./host_phonehome.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/host_phonehome.P


$(OBJ_DIR)/host_phonehome.o : ./host_phonehome.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/host_saverestore.P: ./host_saverestore.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/host_saverestore.P


$(OBJ_DIR)/host_saverestore.o : ./host_saverestore.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/host_state.P: ./host_state.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/host_state.P


$(OBJ_DIR)/host_state.o : ./host_state.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/imagepacker.P: ./imagepacker.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/imagepacker.P


$(OBJ_DIR)/imagepacker.o : ./imagepacker.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/initmathlib.P: ./initmathlib.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/initmathlib.P


$(OBJ_DIR)/initmathlib.o : ./initmathlib.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/keys.P: ./keys.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/keys.P


$(OBJ_DIR)/keys.o : ./keys.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lightcache.P: ./lightcache.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lightcache.P


$(OBJ_DIR)/lightcache.o : ./lightcache.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/loadscreenupdate.P: ./loadscreenupdate.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/loadscreenupdate.P


$(OBJ_DIR)/loadscreenupdate.o : ./loadscreenupdate.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/localnetworkbackdoor.P: ./localnetworkbackdoor.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/localnetworkbackdoor.P


$(OBJ_DIR)/localnetworkbackdoor.o : ./localnetworkbackdoor.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/l_studio.P: ./l_studio.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/l_studio.P


$(OBJ_DIR)/l_studio.o : ./l_studio.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mapreslistgenerator.P: ./mapreslistgenerator.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mapreslistgenerator.P


$(OBJ_DIR)/mapreslistgenerator.o : ./mapreslistgenerator.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/materialproxyfactory.P: ./materialproxyfactory.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/materialproxyfactory.P


$(OBJ_DIR)/materialproxyfactory.o : ./materialproxyfactory.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/matsys_interface.P: ./matsys_interface.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/matsys_interface.P


$(OBJ_DIR)/matsys_interface.o : ./matsys_interface.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mem_fgets.P: ./mem_fgets.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mem_fgets.P


$(OBJ_DIR)/mem_fgets.o : ./mem_fgets.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/modelinfo.P: ./modelinfo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/modelinfo.P


$(OBJ_DIR)/modelinfo.o : ./modelinfo.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/modelloader.P: ./modelloader.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/modelloader.P


$(OBJ_DIR)/modelloader.o : ./modelloader.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mod_vis.P: ./mod_vis.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mod_vis.P


$(OBJ_DIR)/mod_vis.o : ./mod_vis.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/netconsole.P: ./netconsole.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/netconsole.P


$(OBJ_DIR)/netconsole.o : ./netconsole.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/networkstringtable.P: ./networkstringtable.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/networkstringtable.P


$(OBJ_DIR)/networkstringtable.o : ./networkstringtable.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/networkstringtableclient.P: ./networkstringtableclient.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/networkstringtableclient.P


$(OBJ_DIR)/networkstringtableclient.o : ./networkstringtableclient.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/networkstringtableitem.P: ./networkstringtableitem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/networkstringtableitem.P


$(OBJ_DIR)/networkstringtableitem.o : ./networkstringtableitem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/networkstringtableserver.P: ./networkstringtableserver.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/networkstringtableserver.P


$(OBJ_DIR)/networkstringtableserver.o : ./networkstringtableserver.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/net_chan.P: ./net_chan.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/net_chan.P


$(OBJ_DIR)/net_chan.o : ./net_chan.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/net_steamsocketmgr.P: ./net_steamsocketmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/net_steamsocketmgr.P


$(OBJ_DIR)/net_steamsocketmgr.o : ./net_steamsocketmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/net_support.P: ./net_support.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/net_support.P


$(OBJ_DIR)/net_support.o : ./net_support.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/net_synctags.P: ./net_synctags.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/net_synctags.P


$(OBJ_DIR)/net_synctags.o : ./net_synctags.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/net_ws.P: ./net_ws.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/net_ws.P


$(OBJ_DIR)/net_ws.o : ./net_ws.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/net_ws_queued_packet_sender.P: ./net_ws_queued_packet_sender.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/net_ws_queued_packet_sender.P


$(OBJ_DIR)/net_ws_queued_packet_sender.o : ./net_ws_queued_packet_sender.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/occlusionsystem.P: ./occlusionsystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/occlusionsystem.P


$(OBJ_DIR)/occlusionsystem.o : ./occlusionsystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/overlay.P: ./overlay.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/overlay.P


$(OBJ_DIR)/overlay.o : ./overlay.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/packed_entity.P: ./packed_entity.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/packed_entity.P


$(OBJ_DIR)/packed_entity.o : ./packed_entity.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/perfuipanel.P: ./perfuipanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/perfuipanel.P


$(OBJ_DIR)/perfuipanel.o : ./perfuipanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/precache.P: ./precache.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/precache.P


$(OBJ_DIR)/precache.o : ./precache.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/pr_edict.P: ./pr_edict.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/pr_edict.P


$(OBJ_DIR)/pr_edict.o : ./pr_edict.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/pure_server.P: ./pure_server.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/pure_server.P


$(OBJ_DIR)/pure_server.o : ./pure_server.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/quakedef.P: ./quakedef.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/quakedef.P


$(OBJ_DIR)/quakedef.o : ./quakedef.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/randomstream.P: ./randomstream.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/randomstream.P


$(OBJ_DIR)/randomstream.o : ./randomstream.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/render_pch.P: ./render_pch.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/render_pch.P


$(OBJ_DIR)/render_pch.h.P: ./render_pch.h
	$(GEN_DEP_PCH_FILE)

-include $(OBJ_DIR)/render_pch.h.P

$(OBJ_DIR)/render_pch.h.gch : ./render_pch.h
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/render_pch.o : ./render_pch.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/replay.P: ./replay.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/replay.P


$(OBJ_DIR)/replay.o : ./replay.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/replayclient.P: ./replayclient.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/replayclient.P


$(OBJ_DIR)/replayclient.o : ./replayclient.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/replaydemo.P: ./replaydemo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/replaydemo.P


$(OBJ_DIR)/replaydemo.o : ./replaydemo.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/replayhistorymanager.P: ./replayhistorymanager.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/replayhistorymanager.P


$(OBJ_DIR)/replayhistorymanager.o : ./replayhistorymanager.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/replayserver.P: ./replayserver.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/replayserver.P


$(OBJ_DIR)/replayserver.o : ./replayserver.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/rpt_engine.P: ./rpt_engine.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/rpt_engine.P


$(OBJ_DIR)/rpt_engine.o : ./rpt_engine.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_areaportal.P: ./r_areaportal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_areaportal.P


$(OBJ_DIR)/r_areaportal.o : ./r_areaportal.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_decal.P: ./r_decal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_decal.P


$(OBJ_DIR)/r_decal.o : ./r_decal.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_efx.P: ./r_efx.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_efx.P


$(OBJ_DIR)/r_efx.o : ./r_efx.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_linefile.P: ./r_linefile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_linefile.P


$(OBJ_DIR)/r_linefile.o : ./r_linefile.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/saverestore_filesystem.P: ./saverestore_filesystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/saverestore_filesystem.P


$(OBJ_DIR)/saverestore_filesystem.o : ./saverestore_filesystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/saverestore_filesystem_passthrough.P: ./saverestore_filesystem_passthrough.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/saverestore_filesystem_passthrough.P


$(OBJ_DIR)/saverestore_filesystem_passthrough.o : ./saverestore_filesystem_passthrough.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/servermsghandler.P: ./servermsghandler.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/servermsghandler.P


$(OBJ_DIR)/servermsghandler.o : ./servermsghandler.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/server_pch.P: ./server_pch.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/server_pch.P


$(OBJ_DIR)/server_pch.h.P: ./server_pch.h
	$(GEN_DEP_PCH_FILE)

-include $(OBJ_DIR)/server_pch.h.P

$(OBJ_DIR)/server_pch.h.gch : ./server_pch.h
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/server_pch.o : ./server_pch.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shadowmgr.P: ./shadowmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shadowmgr.P


$(OBJ_DIR)/shadowmgr.o : ./shadowmgr.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/singleplayersharedmemory.P: ./singleplayersharedmemory.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/singleplayersharedmemory.P


$(OBJ_DIR)/singleplayersharedmemory.o : ./singleplayersharedmemory.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_io.P: ./snd_io.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_io.P


$(OBJ_DIR)/snd_io.o : ./snd_io.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sound_shared.P: ./sound_shared.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sound_shared.P


$(OBJ_DIR)/sound_shared.o : ./sound_shared.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/spatialpartition.P: ./spatialpartition.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/spatialpartition.P


$(OBJ_DIR)/spatialpartition.o : ./spatialpartition.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/staticpropmgr.P: ./staticpropmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/staticpropmgr.P


$(OBJ_DIR)/staticpropmgr.o : ./staticpropmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_client.P: ./sv_client.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_client.P


$(OBJ_DIR)/sv_client.o : ./sv_client.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_ents_write.P: ./sv_ents_write.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_ents_write.P


$(OBJ_DIR)/sv_ents_write.o : ./sv_ents_write.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_filter.P: ./sv_filter.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_filter.P


$(OBJ_DIR)/sv_filter.o : ./sv_filter.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_framesnapshot.P: ./sv_framesnapshot.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_framesnapshot.P


$(OBJ_DIR)/sv_framesnapshot.o : ./sv_framesnapshot.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_ipratelimit.P: ./sv_ipratelimit.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_ipratelimit.P


$(OBJ_DIR)/sv_ipratelimit.o : ./sv_ipratelimit.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_log.P: ./sv_log.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_log.P


$(OBJ_DIR)/sv_log.o : ./sv_log.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_main.P: ./sv_main.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_main.P


$(OBJ_DIR)/sv_main.o : ./sv_main.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_master.P: ./sv_master.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_master.P


$(OBJ_DIR)/sv_master.o : ./sv_master.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_master_legacy.P: ./sv_master_legacy.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_master_legacy.P


$(OBJ_DIR)/sv_master_legacy.o : ./sv_master_legacy.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_packedentities.P: ./sv_packedentities.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_packedentities.P


$(OBJ_DIR)/sv_packedentities.o : ./sv_packedentities.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_plugin.P: ./sv_plugin.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_plugin.P


$(OBJ_DIR)/sv_plugin.o : ./sv_plugin.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_precache.P: ./sv_precache.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_precache.P


$(OBJ_DIR)/sv_precache.o : ./sv_precache.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_rcon.P: ./sv_rcon.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_rcon.P


$(OBJ_DIR)/sv_rcon.o : ./sv_rcon.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_redirect.P: ./sv_redirect.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_redirect.P


$(OBJ_DIR)/sv_redirect.o : ./sv_redirect.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_remoteaccess.P: ./sv_remoteaccess.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_remoteaccess.P


$(OBJ_DIR)/sv_remoteaccess.o : ./sv_remoteaccess.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_steamauth.P: ./sv_steamauth.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_steamauth.P


$(OBJ_DIR)/sv_steamauth.o : ./sv_steamauth.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_uploaddata.P: ./sv_uploaddata.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_uploaddata.P


$(OBJ_DIR)/sv_uploaddata.o : ./sv_uploaddata.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_uploadgamestats.P: ./sv_uploadgamestats.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_uploadgamestats.P


$(OBJ_DIR)/sv_uploadgamestats.o : ./sv_uploadgamestats.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sys_dll.P: ./sys_dll.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sys_dll.P


$(OBJ_DIR)/sys_dll.o : ./sys_dll.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sys_dll2.P: ./sys_dll2.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sys_dll2.P


$(OBJ_DIR)/sys_dll2.o : ./sys_dll2.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sys_engine.P: ./sys_engine.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sys_engine.P


$(OBJ_DIR)/sys_engine.o : ./sys_engine.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sys_getmodes.P: ./sys_getmodes.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sys_getmodes.P


$(OBJ_DIR)/sys_getmodes.o : ./sys_getmodes.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sys_linuxwind.P: ./sys_linuxwind.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sys_linuxwind.P


$(OBJ_DIR)/sys_linuxwind.o : ./sys_linuxwind.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sys_mainwind.P: ./sys_mainwind.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sys_mainwind.P


$(OBJ_DIR)/sys_mainwind.o : ./sys_mainwind.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/testscriptmgr.P: ./testscriptmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/testscriptmgr.P


$(OBJ_DIR)/testscriptmgr.o : ./testscriptmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/tmessage.P: ./tmessage.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/tmessage.P


$(OBJ_DIR)/tmessage.o : ./tmessage.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/toolframework.P: ./toolframework.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/toolframework.P


$(OBJ_DIR)/toolframework.o : ./toolframework.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/traceinit.P: ./traceinit.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/traceinit.P


$(OBJ_DIR)/traceinit.o : ./traceinit.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vengineserver_impl.P: ./vengineserver_impl.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vengineserver_impl.P


$(OBJ_DIR)/vengineserver_impl.o : ./vengineserver_impl.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_askconnectpanel.P: ./vgui_askconnectpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_askconnectpanel.P


$(OBJ_DIR)/vgui_askconnectpanel.o : ./vgui_askconnectpanel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_basepanel.P: ./vgui_basepanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_basepanel.P


$(OBJ_DIR)/vgui_basepanel.o : ./vgui_basepanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_baseui_interface.P: ./vgui_baseui_interface.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_baseui_interface.P


$(OBJ_DIR)/vgui_baseui_interface.o : ./vgui_baseui_interface.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_budgetpanel.P: ./vgui_budgetpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_budgetpanel.P


$(OBJ_DIR)/vgui_budgetpanel.o : ./vgui_budgetpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_debugsystempanel.P: ./vgui_debugsystempanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_debugsystempanel.P


$(OBJ_DIR)/vgui_debugsystempanel.o : ./vgui_debugsystempanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_drawtreepanel.P: ./vgui_drawtreepanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_drawtreepanel.P


$(OBJ_DIR)/vgui_drawtreepanel.o : ./vgui_drawtreepanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_helpers.P: ./vgui_helpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_helpers.P


$(OBJ_DIR)/vgui_helpers.o : ./vgui_helpers.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_texturebudgetpanel.P: ./vgui_texturebudgetpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_texturebudgetpanel.P


$(OBJ_DIR)/vgui_texturebudgetpanel.o : ./vgui_texturebudgetpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_vprofgraphpanel.P: ./vgui_vprofgraphpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_vprofgraphpanel.P


$(OBJ_DIR)/vgui_vprofgraphpanel.o : ./vgui_vprofgraphpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_vprofpanel.P: ./vgui_vprofpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_vprofpanel.P


$(OBJ_DIR)/vgui_vprofpanel.o : ./vgui_vprofpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_watermark.P: ./vgui_watermark.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_watermark.P


$(OBJ_DIR)/vgui_watermark.o : ./vgui_watermark.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/view.P: ./view.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/view.P


$(OBJ_DIR)/view.o : ./view.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/voiceserver_impl.P: ./voiceserver_impl.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/voiceserver_impl.P


$(OBJ_DIR)/voiceserver_impl.o : ./voiceserver_impl.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vprof_engine.P: ./vprof_engine.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vprof_engine.P


$(OBJ_DIR)/vprof_engine.o : ./vprof_engine.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vprof_record.P: ./vprof_record.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vprof_record.P


$(OBJ_DIR)/vprof_record.o : ./vprof_record.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/world.P: ./world.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/world.P


$(OBJ_DIR)/world.o : ./world.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/xboxsystem.P: ./xboxsystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/xboxsystem.P


$(OBJ_DIR)/xboxsystem.o : ./xboxsystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/zone.P: ./zone.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/zone.P


$(OBJ_DIR)/zone.o : ./zone.cpp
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
GCC_ExtraLinkerFlags=-z muldefs -L/usr/lib32 -L/usr/lib -L../thirdparty/sdl/build/.libs
SymbolVisibility=hidden
OptimizerLevel=-gdwarf-2 -g2 $(OptimizerLevel_CompilerSpecific)
SystemLibraries=-L../lib/public/linux32 -lSDL2
DEFINES= -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=engine -D_DLL_EXT=_linux.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DUSE_SDL -DUSE_CONVARS -DVOICE_OVER_IP -DBUMPMAP -D__USEA3D -D_ADD_EAX_ -DENGINE_DLL -DVERSION_SAFE_STEAM_API_INTERFACES -DPROTECTED_THINGS_ENABLE -DUSE_BREAKPAD_HANDLER -DPORTAL2 -DPORTAL2_PUZZLEMAKER -DLINUX=1 -DPOSIX=1 -D_DLL_EXT=_linux.so 
INCLUDEDIRS= ../common ../public ../public/tier0 ../public/tier1 ./ ./audio ./audio/private ./audio/private/snd_op_sys ./audio/public ../thirdparty/SDL2 /usr/include/SDL2 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../game/bin/engine_linux.so
OUTPUTFILE=$(OBJ_DIR)/engine_linux.so



CPPFILES= \
    ../avi/bink.cpp \
    ../common/language.cpp \
    ../common/netmessages.cpp \
    ../common/randoverride.cpp \
    ../common/sourceappinfo.cpp \
    ../common/steamid.cpp \
    ../common/vgui/vgui_basebudgetpanel.cpp \
    ../common/vgui/vgui_budgetbargraphpanel.cpp \
    ../common/vgui/vgui_budgethistorypanel.cpp \
    ../common/vgui/vgui_budgetpanelshared.cpp \
    ../engine/paint.cpp \
    ../public/blockingudpsocket.cpp \
    ../public/bsptreedata.cpp \
    ../public/builddisp.cpp \
    ../public/collisionutils.cpp \
    ../public/dispcoll_common.cpp \
    ../public/disp_common.cpp \
    ../public/disp_powerinfo.cpp \
    ../public/dt_recv.cpp \
    ../public/dt_send.cpp \
    ../public/dt_utlvector_common.cpp \
    ../public/dt_utlvector_recv.cpp \
    ../public/dt_utlvector_send.cpp \
    ../public/editor_sendcommand.cpp \
    ../public/filesystem_helpers.cpp \
    ../public/filesystem_init.cpp \
    ../public/lumpfiles.cpp \
    ../public/networkvar.cpp \
    ../public/phonemeconverter.cpp \
    ../public/registry.cpp \
    ../public/scratchpad3d.cpp \
    ../public/sentence.cpp \
    ../public/studio.cpp \
    ../public/tier0/memoverride.cpp \
    ../public/vallocator.cpp \
    ../public/vgui_controls/vgui_controls.cpp \
    ../public/xunzip.cpp \
    ../public/xzip.cpp \
    ./../public/crtmemdebug.cpp \
    ./audio/audio_pch.cpp \
    ./audio/private/mpafile.cpp \
    ./audio/private/mpaheader.cpp \
    ./audio/private/snd_dev_common.cpp \
    ./audio/private/snd_dev_sdl.cpp \
    ./audio/private/snd_dma.cpp \
    ./audio/private/snd_dsp.cpp \
    ./audio/private/snd_mix.cpp \
    ./audio/private/snd_mixgroups.cpp \
    ./audio/private/snd_mp3_source.cpp \
    ./audio/private/snd_op_sys/sos_entry_match_system.cpp \
    ./audio/private/snd_op_sys/sos_op.cpp \
    ./audio/private/snd_op_sys/sos_op_block_entry.cpp \
    ./audio/private/snd_op_sys/sos_op_convar.cpp \
    ./audio/private/snd_op_sys/sos_op_dashboard.cpp \
    ./audio/private/snd_op_sys/sos_op_delta.cpp \
    ./audio/private/snd_op_sys/sos_op_distant_dsp.cpp \
    ./audio/private/snd_op_sys/sos_op_entity_info.cpp \
    ./audio/private/snd_op_sys/sos_op_entry_time.cpp \
    ./audio/private/snd_op_sys/sos_op_falloff.cpp \
    ./audio/private/snd_op_sys/sos_op_filters.cpp \
    ./audio/private/snd_op_sys/sos_op_iterate_merge_speakers.cpp \
    ./audio/private/snd_op_sys/sos_op_map_name.cpp \
    ./audio/private/snd_op_sys/sos_op_math.cpp \
    ./audio/private/snd_op_sys/sos_op_mixer.cpp \
    ./audio/private/snd_op_sys/sos_op_mixlayer.cpp \
    ./audio/private/snd_op_sys/sos_op_occlusion.cpp \
    ./audio/private/snd_op_sys/sos_op_opvar.cpp \
    ./audio/private/snd_op_sys/sos_op_output.cpp \
    ./audio/private/snd_op_sys/sos_op_platform.cpp \
    ./audio/private/snd_op_sys/sos_op_player_info.cpp \
    ./audio/private/snd_op_sys/sos_op_pos_vec8.cpp \
    ./audio/private/snd_op_sys/sos_op_source_info.cpp \
    ./audio/private/snd_op_sys/sos_op_spatialize.cpp \
    ./audio/private/snd_op_sys/sos_op_start_entry.cpp \
    ./audio/private/snd_op_sys/sos_op_stop_entry.cpp \
    ./audio/private/snd_op_sys/sos_op_sys_time.cpp \
    ./audio/private/snd_op_sys/sos_op_tracks.cpp \
    ./audio/private/snd_op_sys/sos_op_util.cpp \
    ./audio/private/snd_op_sys/sos_system.cpp \
    ./audio/private/snd_posix.cpp \
    ./audio/private/snd_sentence_mixer.cpp \
    ./audio/private/snd_stubs.cpp \
    ./audio/private/snd_wave_data.cpp \
    ./audio/private/snd_wave_mixer.cpp \
    ./audio/private/snd_wave_mixer_adpcm.cpp \
    ./audio/private/snd_wave_mixer_mp3.cpp \
    ./audio/private/snd_wave_source.cpp \
    ./audio/private/snd_wave_temp.cpp \
    ./audio/private/snd_win.cpp \
    ./audio/private/vbrheader.cpp \
    ./audio/private/voice.cpp \
    ./audio/private/voice_gain.cpp \
    ./audio/private/voice_mixer_controls_openal.cpp \
    ./audio/private/voice_record_openal.cpp \
    ./audio/private/voice_sound_engine_interface.cpp \
    ./audio/private/voice_wavefile.cpp \
    ./audio/private/vox.cpp \
    ./baseautocompletefilelist.cpp \
    ./baseclient.cpp \
    ./baseclientstate.cpp \
    ./baseserver.cpp \
    ./bitbuf_errorhandler.cpp \
    ./blackbox.cpp \
    ./brushbatchrender.cpp \
    ./bugreporter.cpp \
    ./buildcubemaps.cpp \
    ./buildmodelforworld.cpp \
    ./buildnum.cpp \
    ./cbenchmark.cpp \
    ./cdll_engine_int.cpp \
    ./changeframelist.cpp \
    ./cheatcodes.cpp \
    ./checksum_engine.cpp \
    ./client.cpp \
    ./clientframe.cpp \
    ./client_pch.cpp \
    ./clockdriftmgr.cpp \
    ./cl_bounded_cvars.cpp \
    ./cl_demo.cpp \
    ./cl_demoaction.cpp \
    ./cl_demoactioneditors.cpp \
    ./cl_demoactionmanager.cpp \
    ./cl_demoaction_types.cpp \
    ./cl_demoeditorpanel.cpp \
    ./cl_demosmootherpanel.cpp \
    ./cl_demouipanel.cpp \
    ./cl_entityreport.cpp \
    ./cl_ents_parse.cpp \
    ./cl_foguipanel.cpp \
    ./cl_localnetworkbackdoor.cpp \
    ./cl_main.cpp \
    ./cl_parse_event.cpp \
    ./cl_pluginhelpers.cpp \
    ./cl_pred.cpp \
    ./cl_rcon.cpp \
    ./cl_splitscreen.cpp \
    ./cl_steamauth.cpp \
    ./cl_texturelistpanel.cpp \
    ./cl_txviewpanel.cpp \
    ./cmd.cpp \
    ./cmodel.cpp \
    ./cmodel_bsp.cpp \
    ./cmodel_disp.cpp \
    ./colorcorrectionpanel.cpp \
    ./common.cpp \
    ./console.cpp \
    ./cvar.cpp \
    ./debugoverlay.cpp \
    ./debug_leafvis.cpp \
    ./decals.cpp \
    ./decal_clip.cpp \
    ./demobuffer.cpp \
    ./demofile.cpp \
    ./devshotgenerator.cpp \
    ./disp.cpp \
    ./disp_defs.cpp \
    ./disp_helpers.cpp \
    ./disp_interface.cpp \
    ./disp_mapload.cpp \
    ./download.cpp \
    ./downloadlistgenerator.cpp \
    ./downloadthread.cpp \
    ./dt.cpp \
    ./dt_common_eng.cpp \
    ./dt_encode.cpp \
    ./dt_instrumentation.cpp \
    ./dt_instrumentation_server.cpp \
    ./dt_localtransfer.cpp \
    ./dt_recv_decoder.cpp \
    ./dt_recv_eng.cpp \
    ./dt_send_eng.cpp \
    ./dt_stack.cpp \
    ./dt_test.cpp \
    ./enginesingleuserfilter.cpp \
    ./enginesoundclient.cpp \
    ./enginesoundserver.cpp \
    ./enginestats.cpp \
    ./enginethreads.cpp \
    ./enginetool.cpp \
    ./enginetrace.cpp \
    ./engsoundservice.cpp \
    ./filesystem_engine.cpp \
    ./filetransfermgr.cpp \
    ./gameeventmanager.cpp \
    ./gameeventmanagerold.cpp \
    ./gameeventtransmitter.cpp \
    ./gametrace_engine.cpp \
    ./gl_draw.cpp \
    ./gl_drawlights.cpp \
    ./gl_lightmap.cpp \
    ./gl_matsysiface.cpp \
    ./gl_rlight.cpp \
    ./gl_rmain.cpp \
    ./gl_rmisc.cpp \
    ./gl_rsurf.cpp \
    ./gl_screen.cpp \
    ./gl_shader.cpp \
    ./gl_warp.cpp \
    ./hltvclient.cpp \
    ./hltvclientstate.cpp \
    ./hltvdemo.cpp \
    ./hltvserver.cpp \
    ./hltvtest.cpp \
    ./host.cpp \
    ./host_cmd.cpp \
    ./host_listmaps.cpp \
    ./host_phonehome.cpp \
    ./host_saverestore.cpp \
    ./host_state.cpp \
    ./imagepacker.cpp \
    ./initmathlib.cpp \
    ./keys.cpp \
    ./lightcache.cpp \
    ./loadscreenupdate.cpp \
    ./localnetworkbackdoor.cpp \
    ./l_studio.cpp \
    ./mapreslistgenerator.cpp \
    ./materialproxyfactory.cpp \
    ./matsys_interface.cpp \
    ./mem_fgets.cpp \
    ./modelinfo.cpp \
    ./modelloader.cpp \
    ./mod_vis.cpp \
    ./netconsole.cpp \
    ./networkstringtable.cpp \
    ./networkstringtableclient.cpp \
    ./networkstringtableitem.cpp \
    ./networkstringtableserver.cpp \
    ./net_chan.cpp \
    ./net_steamsocketmgr.cpp \
    ./net_support.cpp \
    ./net_synctags.cpp \
    ./net_ws.cpp \
    ./net_ws_queued_packet_sender.cpp \
    ./occlusionsystem.cpp \
    ./overlay.cpp \
    ./packed_entity.cpp \
    ./perfuipanel.cpp \
    ./precache.cpp \
    ./pr_edict.cpp \
    ./pure_server.cpp \
    ./quakedef.cpp \
    ./randomstream.cpp \
    ./render_pch.cpp \
    ./replay.cpp \
    ./replayclient.cpp \
    ./replaydemo.cpp \
    ./replayhistorymanager.cpp \
    ./replayserver.cpp \
    ./rpt_engine.cpp \
    ./r_areaportal.cpp \
    ./r_decal.cpp \
    ./r_efx.cpp \
    ./r_linefile.cpp \
    ./saverestore_filesystem.cpp \
    ./saverestore_filesystem_passthrough.cpp \
    ./servermsghandler.cpp \
    ./server_pch.cpp \
    ./shadowmgr.cpp \
    ./singleplayersharedmemory.cpp \
    ./snd_io.cpp \
    ./sound_shared.cpp \
    ./spatialpartition.cpp \
    ./staticpropmgr.cpp \
    ./sv_client.cpp \
    ./sv_ents_write.cpp \
    ./sv_filter.cpp \
    ./sv_framesnapshot.cpp \
    ./sv_ipratelimit.cpp \
    ./sv_log.cpp \
    ./sv_main.cpp \
    ./sv_master.cpp \
    ./sv_master_legacy.cpp \
    ./sv_packedentities.cpp \
    ./sv_plugin.cpp \
    ./sv_precache.cpp \
    ./sv_rcon.cpp \
    ./sv_redirect.cpp \
    ./sv_remoteaccess.cpp \
    ./sv_steamauth.cpp \
    ./sv_uploaddata.cpp \
    ./sv_uploadgamestats.cpp \
    ./sys_dll.cpp \
    ./sys_dll2.cpp \
    ./sys_engine.cpp \
    ./sys_getmodes.cpp \
    ./sys_linuxwind.cpp \
    ./sys_mainwind.cpp \
    ./testscriptmgr.cpp \
    ./tmessage.cpp \
    ./toolframework.cpp \
    ./traceinit.cpp \
    ./vengineserver_impl.cpp \
    ./vgui_askconnectpanel.cpp \
    ./vgui_basepanel.cpp \
    ./vgui_baseui_interface.cpp \
    ./vgui_budgetpanel.cpp \
    ./vgui_debugsystempanel.cpp \
    ./vgui_drawtreepanel.cpp \
    ./vgui_helpers.cpp \
    ./vgui_texturebudgetpanel.cpp \
    ./vgui_vprofgraphpanel.cpp \
    ./vgui_vprofpanel.cpp \
    ./vgui_watermark.cpp \
    ./view.cpp \
    ./voiceserver_impl.cpp \
    ./vprof_engine.cpp \
    ./vprof_record.cpp \
    ./world.cpp \
    ./xboxsystem.cpp \
    ./zone.cpp \


LIBFILES = \
    ../lib/common/binklnx.a \
    ../lib/common/linux64/bzip2_linux.a \
    ../lib/common/linux64/jpeglib_linux.a \
    ../lib/public/appframework_linux.a \
    ../lib/public/bitmap_linux.a \
    ../lib/public/dmxloader_linux.a \
    -L../lib/public -lsteam_api_linux \
    ../lib/public/linux64/interfaces_linux.a \
    -L../lib/public/linux64 -ltier0_linux \
    -L../lib/public/linux64 -lvstdlib_linux \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/matsys_controls_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \
    ../lib/public/vgui_controls_linux.a \
    ../lib/public/videocfg_linux.a \
    ../lib/public/vtf_linux.a \


LIBFILENAMES = \
    ../lib/common/binklnx.a \
    ../lib/common/linux64/bzip2_linux.a \
    ../lib/common/linux64/jpeglib_linux.a \
    ../lib/public/appframework_linux.a \
    ../lib/public/bitmap_linux.a \
    ../lib/public/dmxloader_linux.a \
    ../lib/public/libsteam_api_linux.so \
    ../lib/public/linux64/interfaces_linux.a \
    ../lib/public/linux64/libtier0_linux.so \
    ../lib/public/linux64/libvstdlib_linux.so \
    ../lib/public/linux64/tier1_linux.a \
    ../lib/public/mathlib_linux.a \
    ../lib/public/matsys_controls_linux.a \
    ../lib/public/tier2_linux.a \
    ../lib/public/tier3_linux.a \
    ../lib/public/vgui_controls_linux.a \
    ../lib/public/videocfg_linux.a \
    ../lib/public/vtf_linux.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



$(OBJ_DIR)/bink.P: ../avi/bink.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bink.P


$(OBJ_DIR)/bink.o : ../avi/bink.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/language.P: ../common/language.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/language.P


$(OBJ_DIR)/language.o : ../common/language.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/netmessages.P: ../common/netmessages.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/netmessages.P


$(OBJ_DIR)/netmessages.o : ../common/netmessages.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/randoverride.P: ../common/randoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/randoverride.P


$(OBJ_DIR)/randoverride.o : ../common/randoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sourceappinfo.P: ../common/sourceappinfo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sourceappinfo.P


$(OBJ_DIR)/sourceappinfo.o : ../common/sourceappinfo.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/steamid.P: ../common/steamid.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/steamid.P


$(OBJ_DIR)/steamid.o : ../common/steamid.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_basebudgetpanel.P: ../common/vgui/vgui_basebudgetpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_basebudgetpanel.P


$(OBJ_DIR)/vgui_basebudgetpanel.o : ../common/vgui/vgui_basebudgetpanel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_budgetbargraphpanel.P: ../common/vgui/vgui_budgetbargraphpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_budgetbargraphpanel.P


$(OBJ_DIR)/vgui_budgetbargraphpanel.o : ../common/vgui/vgui_budgetbargraphpanel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_budgethistorypanel.P: ../common/vgui/vgui_budgethistorypanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_budgethistorypanel.P


$(OBJ_DIR)/vgui_budgethistorypanel.o : ../common/vgui/vgui_budgethistorypanel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_budgetpanelshared.P: ../common/vgui/vgui_budgetpanelshared.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_budgetpanelshared.P


$(OBJ_DIR)/vgui_budgetpanelshared.o : ../common/vgui/vgui_budgetpanelshared.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/paint.P: ../engine/paint.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/paint.P


$(OBJ_DIR)/paint.o : ../engine/paint.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/blockingudpsocket.P: ../public/blockingudpsocket.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/blockingudpsocket.P


$(OBJ_DIR)/blockingudpsocket.o : ../public/blockingudpsocket.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bsptreedata.P: ../public/bsptreedata.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bsptreedata.P


$(OBJ_DIR)/bsptreedata.o : ../public/bsptreedata.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/builddisp.P: ../public/builddisp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/builddisp.P


$(OBJ_DIR)/builddisp.o : ../public/builddisp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/collisionutils.P: ../public/collisionutils.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/collisionutils.P


$(OBJ_DIR)/collisionutils.o : ../public/collisionutils.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dispcoll_common.P: ../public/dispcoll_common.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dispcoll_common.P


$(OBJ_DIR)/dispcoll_common.o : ../public/dispcoll_common.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_common.P: ../public/disp_common.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_common.P


$(OBJ_DIR)/disp_common.o : ../public/disp_common.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_powerinfo.P: ../public/disp_powerinfo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_powerinfo.P


$(OBJ_DIR)/disp_powerinfo.o : ../public/disp_powerinfo.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_recv.P: ../public/dt_recv.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_recv.P


$(OBJ_DIR)/dt_recv.o : ../public/dt_recv.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_send.P: ../public/dt_send.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_send.P


$(OBJ_DIR)/dt_send.o : ../public/dt_send.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_utlvector_common.P: ../public/dt_utlvector_common.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_utlvector_common.P


$(OBJ_DIR)/dt_utlvector_common.o : ../public/dt_utlvector_common.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_utlvector_recv.P: ../public/dt_utlvector_recv.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_utlvector_recv.P


$(OBJ_DIR)/dt_utlvector_recv.o : ../public/dt_utlvector_recv.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_utlvector_send.P: ../public/dt_utlvector_send.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_utlvector_send.P


$(OBJ_DIR)/dt_utlvector_send.o : ../public/dt_utlvector_send.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/editor_sendcommand.P: ../public/editor_sendcommand.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/editor_sendcommand.P


$(OBJ_DIR)/editor_sendcommand.o : ../public/editor_sendcommand.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filesystem_helpers.P: ../public/filesystem_helpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_helpers.P


$(OBJ_DIR)/filesystem_helpers.o : ../public/filesystem_helpers.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filesystem_init.P: ../public/filesystem_init.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_init.P


$(OBJ_DIR)/filesystem_init.o : ../public/filesystem_init.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lumpfiles.P: ../public/lumpfiles.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lumpfiles.P


$(OBJ_DIR)/lumpfiles.o : ../public/lumpfiles.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/networkvar.P: ../public/networkvar.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/networkvar.P


$(OBJ_DIR)/networkvar.o : ../public/networkvar.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/phonemeconverter.P: ../public/phonemeconverter.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/phonemeconverter.P


$(OBJ_DIR)/phonemeconverter.o : ../public/phonemeconverter.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/registry.P: ../public/registry.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/registry.P


$(OBJ_DIR)/registry.o : ../public/registry.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/scratchpad3d.P: ../public/scratchpad3d.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/scratchpad3d.P


$(OBJ_DIR)/scratchpad3d.o : ../public/scratchpad3d.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sentence.P: ../public/sentence.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sentence.P


$(OBJ_DIR)/sentence.o : ../public/sentence.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/studio.P: ../public/studio.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/studio.P


$(OBJ_DIR)/studio.o : ../public/studio.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/memoverride.P: ../public/tier0/memoverride.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/memoverride.P


$(OBJ_DIR)/memoverride.o : ../public/tier0/memoverride.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vallocator.P: ../public/vallocator.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vallocator.P


$(OBJ_DIR)/vallocator.o : ../public/vallocator.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_controls.P: ../public/vgui_controls/vgui_controls.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_controls.P


$(OBJ_DIR)/vgui_controls.o : ../public/vgui_controls/vgui_controls.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/xunzip.P: ../public/xunzip.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/xunzip.P


$(OBJ_DIR)/xunzip.o : ../public/xunzip.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/xzip.P: ../public/xzip.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/xzip.P


$(OBJ_DIR)/xzip.o : ../public/xzip.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/crtmemdebug.P: ./../public/crtmemdebug.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/crtmemdebug.P


$(OBJ_DIR)/crtmemdebug.o : ./../public/crtmemdebug.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/audio_pch.P: ./audio/audio_pch.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/audio_pch.P


$(OBJ_DIR)/audio_pch.h.P: audio_pch.h
	$(GEN_DEP_PCH_FILE)

-include $(OBJ_DIR)/audio_pch.h.P

$(OBJ_DIR)/audio_pch.h.gch : audio_pch.h
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/audio_pch.o : ./audio/audio_pch.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mpafile.P: ./audio/private/mpafile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mpafile.P


$(OBJ_DIR)/mpafile.o : ./audio/private/mpafile.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mpaheader.P: ./audio/private/mpaheader.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mpaheader.P


$(OBJ_DIR)/mpaheader.o : ./audio/private/mpaheader.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_dev_common.P: ./audio/private/snd_dev_common.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_dev_common.P


$(OBJ_DIR)/snd_dev_common.o : ./audio/private/snd_dev_common.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_dev_sdl.P: ./audio/private/snd_dev_sdl.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_dev_sdl.P


$(OBJ_DIR)/snd_dev_sdl.o : ./audio/private/snd_dev_sdl.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_dma.P: ./audio/private/snd_dma.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_dma.P


$(OBJ_DIR)/snd_dma.o : ./audio/private/snd_dma.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_dsp.P: ./audio/private/snd_dsp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_dsp.P


$(OBJ_DIR)/snd_dsp.o : ./audio/private/snd_dsp.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_mix.P: ./audio/private/snd_mix.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_mix.P


$(OBJ_DIR)/snd_mix.o : ./audio/private/snd_mix.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_mixgroups.P: ./audio/private/snd_mixgroups.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_mixgroups.P


$(OBJ_DIR)/snd_mixgroups.o : ./audio/private/snd_mixgroups.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_mp3_source.P: ./audio/private/snd_mp3_source.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_mp3_source.P


$(OBJ_DIR)/snd_mp3_source.o : ./audio/private/snd_mp3_source.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_entry_match_system.P: ./audio/private/snd_op_sys/sos_entry_match_system.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_entry_match_system.P


$(OBJ_DIR)/sos_entry_match_system.o : ./audio/private/snd_op_sys/sos_entry_match_system.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op.P: ./audio/private/snd_op_sys/sos_op.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op.P


$(OBJ_DIR)/sos_op.o : ./audio/private/snd_op_sys/sos_op.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_block_entry.P: ./audio/private/snd_op_sys/sos_op_block_entry.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_block_entry.P


$(OBJ_DIR)/sos_op_block_entry.o : ./audio/private/snd_op_sys/sos_op_block_entry.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_convar.P: ./audio/private/snd_op_sys/sos_op_convar.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_convar.P


$(OBJ_DIR)/sos_op_convar.o : ./audio/private/snd_op_sys/sos_op_convar.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_dashboard.P: ./audio/private/snd_op_sys/sos_op_dashboard.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_dashboard.P


$(OBJ_DIR)/sos_op_dashboard.o : ./audio/private/snd_op_sys/sos_op_dashboard.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_delta.P: ./audio/private/snd_op_sys/sos_op_delta.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_delta.P


$(OBJ_DIR)/sos_op_delta.o : ./audio/private/snd_op_sys/sos_op_delta.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_distant_dsp.P: ./audio/private/snd_op_sys/sos_op_distant_dsp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_distant_dsp.P


$(OBJ_DIR)/sos_op_distant_dsp.o : ./audio/private/snd_op_sys/sos_op_distant_dsp.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_entity_info.P: ./audio/private/snd_op_sys/sos_op_entity_info.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_entity_info.P


$(OBJ_DIR)/sos_op_entity_info.o : ./audio/private/snd_op_sys/sos_op_entity_info.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_entry_time.P: ./audio/private/snd_op_sys/sos_op_entry_time.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_entry_time.P


$(OBJ_DIR)/sos_op_entry_time.o : ./audio/private/snd_op_sys/sos_op_entry_time.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_falloff.P: ./audio/private/snd_op_sys/sos_op_falloff.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_falloff.P


$(OBJ_DIR)/sos_op_falloff.o : ./audio/private/snd_op_sys/sos_op_falloff.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_filters.P: ./audio/private/snd_op_sys/sos_op_filters.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_filters.P


$(OBJ_DIR)/sos_op_filters.o : ./audio/private/snd_op_sys/sos_op_filters.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_iterate_merge_speakers.P: ./audio/private/snd_op_sys/sos_op_iterate_merge_speakers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_iterate_merge_speakers.P


$(OBJ_DIR)/sos_op_iterate_merge_speakers.o : ./audio/private/snd_op_sys/sos_op_iterate_merge_speakers.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_map_name.P: ./audio/private/snd_op_sys/sos_op_map_name.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_map_name.P


$(OBJ_DIR)/sos_op_map_name.o : ./audio/private/snd_op_sys/sos_op_map_name.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_math.P: ./audio/private/snd_op_sys/sos_op_math.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_math.P


$(OBJ_DIR)/sos_op_math.o : ./audio/private/snd_op_sys/sos_op_math.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_mixer.P: ./audio/private/snd_op_sys/sos_op_mixer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_mixer.P


$(OBJ_DIR)/sos_op_mixer.o : ./audio/private/snd_op_sys/sos_op_mixer.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_mixlayer.P: ./audio/private/snd_op_sys/sos_op_mixlayer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_mixlayer.P


$(OBJ_DIR)/sos_op_mixlayer.o : ./audio/private/snd_op_sys/sos_op_mixlayer.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_occlusion.P: ./audio/private/snd_op_sys/sos_op_occlusion.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_occlusion.P


$(OBJ_DIR)/sos_op_occlusion.o : ./audio/private/snd_op_sys/sos_op_occlusion.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_opvar.P: ./audio/private/snd_op_sys/sos_op_opvar.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_opvar.P


$(OBJ_DIR)/sos_op_opvar.o : ./audio/private/snd_op_sys/sos_op_opvar.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_output.P: ./audio/private/snd_op_sys/sos_op_output.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_output.P


$(OBJ_DIR)/sos_op_output.o : ./audio/private/snd_op_sys/sos_op_output.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_platform.P: ./audio/private/snd_op_sys/sos_op_platform.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_platform.P


$(OBJ_DIR)/sos_op_platform.o : ./audio/private/snd_op_sys/sos_op_platform.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_player_info.P: ./audio/private/snd_op_sys/sos_op_player_info.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_player_info.P


$(OBJ_DIR)/sos_op_player_info.o : ./audio/private/snd_op_sys/sos_op_player_info.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_pos_vec8.P: ./audio/private/snd_op_sys/sos_op_pos_vec8.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_pos_vec8.P


$(OBJ_DIR)/sos_op_pos_vec8.o : ./audio/private/snd_op_sys/sos_op_pos_vec8.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_source_info.P: ./audio/private/snd_op_sys/sos_op_source_info.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_source_info.P


$(OBJ_DIR)/sos_op_source_info.o : ./audio/private/snd_op_sys/sos_op_source_info.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_spatialize.P: ./audio/private/snd_op_sys/sos_op_spatialize.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_spatialize.P


$(OBJ_DIR)/sos_op_spatialize.o : ./audio/private/snd_op_sys/sos_op_spatialize.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_start_entry.P: ./audio/private/snd_op_sys/sos_op_start_entry.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_start_entry.P


$(OBJ_DIR)/sos_op_start_entry.o : ./audio/private/snd_op_sys/sos_op_start_entry.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_stop_entry.P: ./audio/private/snd_op_sys/sos_op_stop_entry.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_stop_entry.P


$(OBJ_DIR)/sos_op_stop_entry.o : ./audio/private/snd_op_sys/sos_op_stop_entry.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_sys_time.P: ./audio/private/snd_op_sys/sos_op_sys_time.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_sys_time.P


$(OBJ_DIR)/sos_op_sys_time.o : ./audio/private/snd_op_sys/sos_op_sys_time.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_tracks.P: ./audio/private/snd_op_sys/sos_op_tracks.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_tracks.P


$(OBJ_DIR)/sos_op_tracks.o : ./audio/private/snd_op_sys/sos_op_tracks.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_op_util.P: ./audio/private/snd_op_sys/sos_op_util.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_op_util.P


$(OBJ_DIR)/sos_op_util.o : ./audio/private/snd_op_sys/sos_op_util.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sos_system.P: ./audio/private/snd_op_sys/sos_system.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sos_system.P


$(OBJ_DIR)/sos_system.o : ./audio/private/snd_op_sys/sos_system.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_posix.P: ./audio/private/snd_posix.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_posix.P


$(OBJ_DIR)/snd_posix.o : ./audio/private/snd_posix.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_sentence_mixer.P: ./audio/private/snd_sentence_mixer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_sentence_mixer.P


$(OBJ_DIR)/snd_sentence_mixer.o : ./audio/private/snd_sentence_mixer.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_stubs.P: ./audio/private/snd_stubs.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_stubs.P


$(OBJ_DIR)/snd_stubs.o : ./audio/private/snd_stubs.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_wave_data.P: ./audio/private/snd_wave_data.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_wave_data.P


$(OBJ_DIR)/snd_wave_data.o : ./audio/private/snd_wave_data.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_wave_mixer.P: ./audio/private/snd_wave_mixer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_wave_mixer.P


$(OBJ_DIR)/snd_wave_mixer.o : ./audio/private/snd_wave_mixer.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_wave_mixer_adpcm.P: ./audio/private/snd_wave_mixer_adpcm.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_wave_mixer_adpcm.P


$(OBJ_DIR)/snd_wave_mixer_adpcm.o : ./audio/private/snd_wave_mixer_adpcm.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_wave_mixer_mp3.P: ./audio/private/snd_wave_mixer_mp3.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_wave_mixer_mp3.P


$(OBJ_DIR)/snd_wave_mixer_mp3.o : ./audio/private/snd_wave_mixer_mp3.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_wave_source.P: ./audio/private/snd_wave_source.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_wave_source.P


$(OBJ_DIR)/snd_wave_source.o : ./audio/private/snd_wave_source.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_wave_temp.P: ./audio/private/snd_wave_temp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_wave_temp.P


$(OBJ_DIR)/snd_wave_temp.o : ./audio/private/snd_wave_temp.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_win.P: ./audio/private/snd_win.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_win.P


$(OBJ_DIR)/snd_win.o : ./audio/private/snd_win.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vbrheader.P: ./audio/private/vbrheader.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vbrheader.P


$(OBJ_DIR)/vbrheader.o : ./audio/private/vbrheader.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/voice.P: ./audio/private/voice.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/voice.P


$(OBJ_DIR)/voice.o : ./audio/private/voice.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/voice_gain.P: ./audio/private/voice_gain.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/voice_gain.P


$(OBJ_DIR)/voice_gain.o : ./audio/private/voice_gain.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/voice_mixer_controls_openal.P: ./audio/private/voice_mixer_controls_openal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/voice_mixer_controls_openal.P


$(OBJ_DIR)/voice_mixer_controls_openal.o : ./audio/private/voice_mixer_controls_openal.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/voice_record_openal.P: ./audio/private/voice_record_openal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/voice_record_openal.P


$(OBJ_DIR)/voice_record_openal.o : ./audio/private/voice_record_openal.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/voice_sound_engine_interface.P: ./audio/private/voice_sound_engine_interface.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/voice_sound_engine_interface.P


$(OBJ_DIR)/voice_sound_engine_interface.o : ./audio/private/voice_sound_engine_interface.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/voice_wavefile.P: ./audio/private/voice_wavefile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/voice_wavefile.P


$(OBJ_DIR)/voice_wavefile.o : ./audio/private/voice_wavefile.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vox.P: ./audio/private/vox.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vox.P


$(OBJ_DIR)/vox.o : ./audio/private/vox.cpp $(OBJ_DIR)/audio_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/baseautocompletefilelist.P: ./baseautocompletefilelist.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/baseautocompletefilelist.P


$(OBJ_DIR)/baseautocompletefilelist.o : ./baseautocompletefilelist.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/baseclient.P: ./baseclient.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/baseclient.P


$(OBJ_DIR)/baseclient.o : ./baseclient.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/baseclientstate.P: ./baseclientstate.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/baseclientstate.P


$(OBJ_DIR)/baseclientstate.o : ./baseclientstate.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/baseserver.P: ./baseserver.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/baseserver.P


$(OBJ_DIR)/baseserver.o : ./baseserver.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bitbuf_errorhandler.P: ./bitbuf_errorhandler.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bitbuf_errorhandler.P


$(OBJ_DIR)/bitbuf_errorhandler.o : ./bitbuf_errorhandler.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/blackbox.P: ./blackbox.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/blackbox.P


$(OBJ_DIR)/blackbox.o : ./blackbox.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/brushbatchrender.P: ./brushbatchrender.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/brushbatchrender.P


$(OBJ_DIR)/brushbatchrender.o : ./brushbatchrender.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/bugreporter.P: ./bugreporter.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/bugreporter.P


$(OBJ_DIR)/bugreporter.o : ./bugreporter.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/buildcubemaps.P: ./buildcubemaps.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/buildcubemaps.P


$(OBJ_DIR)/buildcubemaps.o : ./buildcubemaps.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/buildmodelforworld.P: ./buildmodelforworld.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/buildmodelforworld.P


$(OBJ_DIR)/buildmodelforworld.o : ./buildmodelforworld.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/buildnum.P: ./buildnum.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/buildnum.P


$(OBJ_DIR)/buildnum.o : ./buildnum.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cbenchmark.P: ./cbenchmark.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cbenchmark.P


$(OBJ_DIR)/cbenchmark.o : ./cbenchmark.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cdll_engine_int.P: ./cdll_engine_int.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cdll_engine_int.P


$(OBJ_DIR)/cdll_engine_int.o : ./cdll_engine_int.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/changeframelist.P: ./changeframelist.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/changeframelist.P


$(OBJ_DIR)/changeframelist.o : ./changeframelist.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cheatcodes.P: ./cheatcodes.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cheatcodes.P


$(OBJ_DIR)/cheatcodes.o : ./cheatcodes.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/checksum_engine.P: ./checksum_engine.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/checksum_engine.P


$(OBJ_DIR)/checksum_engine.o : ./checksum_engine.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/client.P: ./client.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/client.P


$(OBJ_DIR)/client.o : ./client.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/clientframe.P: ./clientframe.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/clientframe.P


$(OBJ_DIR)/clientframe.o : ./clientframe.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/client_pch.P: ./client_pch.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/client_pch.P


$(OBJ_DIR)/client_pch.h.P: client_pch.h
	$(GEN_DEP_PCH_FILE)

-include $(OBJ_DIR)/client_pch.h.P

$(OBJ_DIR)/client_pch.h.gch : client_pch.h
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/client_pch.o : ./client_pch.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/clockdriftmgr.P: ./clockdriftmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/clockdriftmgr.P


$(OBJ_DIR)/clockdriftmgr.o : ./clockdriftmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_bounded_cvars.P: ./cl_bounded_cvars.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_bounded_cvars.P


$(OBJ_DIR)/cl_bounded_cvars.o : ./cl_bounded_cvars.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demo.P: ./cl_demo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demo.P


$(OBJ_DIR)/cl_demo.o : ./cl_demo.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demoaction.P: ./cl_demoaction.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demoaction.P


$(OBJ_DIR)/cl_demoaction.o : ./cl_demoaction.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demoactioneditors.P: ./cl_demoactioneditors.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demoactioneditors.P


$(OBJ_DIR)/cl_demoactioneditors.o : ./cl_demoactioneditors.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demoactionmanager.P: ./cl_demoactionmanager.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demoactionmanager.P


$(OBJ_DIR)/cl_demoactionmanager.o : ./cl_demoactionmanager.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demoaction_types.P: ./cl_demoaction_types.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demoaction_types.P


$(OBJ_DIR)/cl_demoaction_types.o : ./cl_demoaction_types.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demoeditorpanel.P: ./cl_demoeditorpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demoeditorpanel.P


$(OBJ_DIR)/cl_demoeditorpanel.o : ./cl_demoeditorpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demosmootherpanel.P: ./cl_demosmootherpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demosmootherpanel.P


$(OBJ_DIR)/cl_demosmootherpanel.o : ./cl_demosmootherpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_demouipanel.P: ./cl_demouipanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_demouipanel.P


$(OBJ_DIR)/cl_demouipanel.o : ./cl_demouipanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_entityreport.P: ./cl_entityreport.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_entityreport.P


$(OBJ_DIR)/cl_entityreport.o : ./cl_entityreport.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_ents_parse.P: ./cl_ents_parse.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_ents_parse.P


$(OBJ_DIR)/cl_ents_parse.o : ./cl_ents_parse.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_foguipanel.P: ./cl_foguipanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_foguipanel.P


$(OBJ_DIR)/cl_foguipanel.o : ./cl_foguipanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_localnetworkbackdoor.P: ./cl_localnetworkbackdoor.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_localnetworkbackdoor.P


$(OBJ_DIR)/cl_localnetworkbackdoor.o : ./cl_localnetworkbackdoor.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_main.P: ./cl_main.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_main.P


$(OBJ_DIR)/cl_main.o : ./cl_main.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_parse_event.P: ./cl_parse_event.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_parse_event.P


$(OBJ_DIR)/cl_parse_event.o : ./cl_parse_event.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_pluginhelpers.P: ./cl_pluginhelpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_pluginhelpers.P


$(OBJ_DIR)/cl_pluginhelpers.o : ./cl_pluginhelpers.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_pred.P: ./cl_pred.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_pred.P


$(OBJ_DIR)/cl_pred.o : ./cl_pred.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_rcon.P: ./cl_rcon.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_rcon.P


$(OBJ_DIR)/cl_rcon.o : ./cl_rcon.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_splitscreen.P: ./cl_splitscreen.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_splitscreen.P


$(OBJ_DIR)/cl_splitscreen.o : ./cl_splitscreen.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_steamauth.P: ./cl_steamauth.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_steamauth.P


$(OBJ_DIR)/cl_steamauth.o : ./cl_steamauth.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_texturelistpanel.P: ./cl_texturelistpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_texturelistpanel.P


$(OBJ_DIR)/cl_texturelistpanel.o : ./cl_texturelistpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cl_txviewpanel.P: ./cl_txviewpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cl_txviewpanel.P


$(OBJ_DIR)/cl_txviewpanel.o : ./cl_txviewpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmd.P: ./cmd.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmd.P


$(OBJ_DIR)/cmd.o : ./cmd.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmodel.P: ./cmodel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmodel.P


$(OBJ_DIR)/cmodel.o : ./cmodel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmodel_bsp.P: ./cmodel_bsp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmodel_bsp.P


$(OBJ_DIR)/cmodel_bsp.o : ./cmodel_bsp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cmodel_disp.P: ./cmodel_disp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cmodel_disp.P


$(OBJ_DIR)/cmodel_disp.o : ./cmodel_disp.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/colorcorrectionpanel.P: ./colorcorrectionpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/colorcorrectionpanel.P


$(OBJ_DIR)/colorcorrectionpanel.o : ./colorcorrectionpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/common.P: ./common.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/common.P


$(OBJ_DIR)/common.o : ./common.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/console.P: ./console.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/console.P


$(OBJ_DIR)/console.o : ./console.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/cvar.P: ./cvar.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/cvar.P


$(OBJ_DIR)/cvar.o : ./cvar.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/debugoverlay.P: ./debugoverlay.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/debugoverlay.P


$(OBJ_DIR)/debugoverlay.o : ./debugoverlay.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/debug_leafvis.P: ./debug_leafvis.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/debug_leafvis.P


$(OBJ_DIR)/debug_leafvis.o : ./debug_leafvis.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/decals.P: ./decals.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/decals.P


$(OBJ_DIR)/decals.o : ./decals.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/decal_clip.P: ./decal_clip.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/decal_clip.P


$(OBJ_DIR)/decal_clip.o : ./decal_clip.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/demobuffer.P: ./demobuffer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/demobuffer.P


$(OBJ_DIR)/demobuffer.o : ./demobuffer.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/demofile.P: ./demofile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/demofile.P


$(OBJ_DIR)/demofile.o : ./demofile.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/devshotgenerator.P: ./devshotgenerator.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/devshotgenerator.P


$(OBJ_DIR)/devshotgenerator.o : ./devshotgenerator.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp.P: ./disp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp.P


$(OBJ_DIR)/disp.o : ./disp.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_defs.P: ./disp_defs.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_defs.P


$(OBJ_DIR)/disp_defs.o : ./disp_defs.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_helpers.P: ./disp_helpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_helpers.P


$(OBJ_DIR)/disp_helpers.o : ./disp_helpers.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_interface.P: ./disp_interface.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_interface.P


$(OBJ_DIR)/disp_interface.o : ./disp_interface.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/disp_mapload.P: ./disp_mapload.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/disp_mapload.P


$(OBJ_DIR)/disp_mapload.o : ./disp_mapload.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/download.P: ./download.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/download.P


$(OBJ_DIR)/download.o : ./download.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/downloadlistgenerator.P: ./downloadlistgenerator.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/downloadlistgenerator.P


$(OBJ_DIR)/downloadlistgenerator.o : ./downloadlistgenerator.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/downloadthread.P: ./downloadthread.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/downloadthread.P


$(OBJ_DIR)/downloadthread.o : ./downloadthread.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt.P: ./dt.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt.P


$(OBJ_DIR)/dt.o : ./dt.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_common_eng.P: ./dt_common_eng.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_common_eng.P


$(OBJ_DIR)/dt_common_eng.o : ./dt_common_eng.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_encode.P: ./dt_encode.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_encode.P


$(OBJ_DIR)/dt_encode.o : ./dt_encode.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_instrumentation.P: ./dt_instrumentation.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_instrumentation.P


$(OBJ_DIR)/dt_instrumentation.o : ./dt_instrumentation.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_instrumentation_server.P: ./dt_instrumentation_server.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_instrumentation_server.P


$(OBJ_DIR)/dt_instrumentation_server.o : ./dt_instrumentation_server.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_localtransfer.P: ./dt_localtransfer.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_localtransfer.P


$(OBJ_DIR)/dt_localtransfer.o : ./dt_localtransfer.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_recv_decoder.P: ./dt_recv_decoder.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_recv_decoder.P


$(OBJ_DIR)/dt_recv_decoder.o : ./dt_recv_decoder.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_recv_eng.P: ./dt_recv_eng.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_recv_eng.P


$(OBJ_DIR)/dt_recv_eng.o : ./dt_recv_eng.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_send_eng.P: ./dt_send_eng.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_send_eng.P


$(OBJ_DIR)/dt_send_eng.o : ./dt_send_eng.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_stack.P: ./dt_stack.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_stack.P


$(OBJ_DIR)/dt_stack.o : ./dt_stack.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/dt_test.P: ./dt_test.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/dt_test.P


$(OBJ_DIR)/dt_test.o : ./dt_test.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/enginesingleuserfilter.P: ./enginesingleuserfilter.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/enginesingleuserfilter.P


$(OBJ_DIR)/enginesingleuserfilter.o : ./enginesingleuserfilter.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/enginesoundclient.P: ./enginesoundclient.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/enginesoundclient.P


$(OBJ_DIR)/enginesoundclient.o : ./enginesoundclient.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/enginesoundserver.P: ./enginesoundserver.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/enginesoundserver.P


$(OBJ_DIR)/enginesoundserver.o : ./enginesoundserver.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/enginestats.P: ./enginestats.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/enginestats.P


$(OBJ_DIR)/enginestats.o : ./enginestats.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/enginethreads.P: ./enginethreads.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/enginethreads.P


$(OBJ_DIR)/enginethreads.o : ./enginethreads.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/enginetool.P: ./enginetool.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/enginetool.P


$(OBJ_DIR)/enginetool.o : ./enginetool.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/enginetrace.P: ./enginetrace.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/enginetrace.P


$(OBJ_DIR)/enginetrace.o : ./enginetrace.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/engsoundservice.P: ./engsoundservice.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/engsoundservice.P


$(OBJ_DIR)/engsoundservice.o : ./engsoundservice.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filesystem_engine.P: ./filesystem_engine.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filesystem_engine.P


$(OBJ_DIR)/filesystem_engine.o : ./filesystem_engine.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/filetransfermgr.P: ./filetransfermgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/filetransfermgr.P


$(OBJ_DIR)/filetransfermgr.o : ./filetransfermgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gameeventmanager.P: ./gameeventmanager.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gameeventmanager.P


$(OBJ_DIR)/gameeventmanager.o : ./gameeventmanager.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gameeventmanagerold.P: ./gameeventmanagerold.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gameeventmanagerold.P


$(OBJ_DIR)/gameeventmanagerold.o : ./gameeventmanagerold.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gameeventtransmitter.P: ./gameeventtransmitter.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gameeventtransmitter.P


$(OBJ_DIR)/gameeventtransmitter.o : ./gameeventtransmitter.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gametrace_engine.P: ./gametrace_engine.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gametrace_engine.P


$(OBJ_DIR)/gametrace_engine.o : ./gametrace_engine.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_draw.P: ./gl_draw.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_draw.P


$(OBJ_DIR)/gl_draw.o : ./gl_draw.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_drawlights.P: ./gl_drawlights.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_drawlights.P


$(OBJ_DIR)/gl_drawlights.o : ./gl_drawlights.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_lightmap.P: ./gl_lightmap.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_lightmap.P


$(OBJ_DIR)/gl_lightmap.o : ./gl_lightmap.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_matsysiface.P: ./gl_matsysiface.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_matsysiface.P


$(OBJ_DIR)/gl_matsysiface.o : ./gl_matsysiface.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_rlight.P: ./gl_rlight.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_rlight.P


$(OBJ_DIR)/gl_rlight.o : ./gl_rlight.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_rmain.P: ./gl_rmain.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_rmain.P


$(OBJ_DIR)/gl_rmain.o : ./gl_rmain.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_rmisc.P: ./gl_rmisc.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_rmisc.P


$(OBJ_DIR)/gl_rmisc.o : ./gl_rmisc.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_rsurf.P: ./gl_rsurf.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_rsurf.P


$(OBJ_DIR)/gl_rsurf.o : ./gl_rsurf.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_screen.P: ./gl_screen.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_screen.P


$(OBJ_DIR)/gl_screen.o : ./gl_screen.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_shader.P: ./gl_shader.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_shader.P


$(OBJ_DIR)/gl_shader.o : ./gl_shader.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/gl_warp.P: ./gl_warp.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/gl_warp.P


$(OBJ_DIR)/gl_warp.o : ./gl_warp.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hltvclient.P: ./hltvclient.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hltvclient.P


$(OBJ_DIR)/hltvclient.o : ./hltvclient.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hltvclientstate.P: ./hltvclientstate.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hltvclientstate.P


$(OBJ_DIR)/hltvclientstate.o : ./hltvclientstate.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hltvdemo.P: ./hltvdemo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hltvdemo.P


$(OBJ_DIR)/hltvdemo.o : ./hltvdemo.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hltvserver.P: ./hltvserver.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hltvserver.P


$(OBJ_DIR)/hltvserver.o : ./hltvserver.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/hltvtest.P: ./hltvtest.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/hltvtest.P


$(OBJ_DIR)/hltvtest.o : ./hltvtest.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/host.P: ./host.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/host.P


$(OBJ_DIR)/host.o : ./host.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/host_cmd.P: ./host_cmd.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/host_cmd.P


$(OBJ_DIR)/host_cmd.o : ./host_cmd.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/host_listmaps.P: ./host_listmaps.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/host_listmaps.P


$(OBJ_DIR)/host_listmaps.o : ./host_listmaps.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/host_phonehome.P: ./host_phonehome.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/host_phonehome.P


$(OBJ_DIR)/host_phonehome.o : ./host_phonehome.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/host_saverestore.P: ./host_saverestore.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/host_saverestore.P


$(OBJ_DIR)/host_saverestore.o : ./host_saverestore.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/host_state.P: ./host_state.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/host_state.P


$(OBJ_DIR)/host_state.o : ./host_state.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/imagepacker.P: ./imagepacker.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/imagepacker.P


$(OBJ_DIR)/imagepacker.o : ./imagepacker.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/initmathlib.P: ./initmathlib.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/initmathlib.P


$(OBJ_DIR)/initmathlib.o : ./initmathlib.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/keys.P: ./keys.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/keys.P


$(OBJ_DIR)/keys.o : ./keys.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/lightcache.P: ./lightcache.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/lightcache.P


$(OBJ_DIR)/lightcache.o : ./lightcache.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/loadscreenupdate.P: ./loadscreenupdate.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/loadscreenupdate.P


$(OBJ_DIR)/loadscreenupdate.o : ./loadscreenupdate.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/localnetworkbackdoor.P: ./localnetworkbackdoor.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/localnetworkbackdoor.P


$(OBJ_DIR)/localnetworkbackdoor.o : ./localnetworkbackdoor.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/l_studio.P: ./l_studio.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/l_studio.P


$(OBJ_DIR)/l_studio.o : ./l_studio.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mapreslistgenerator.P: ./mapreslistgenerator.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mapreslistgenerator.P


$(OBJ_DIR)/mapreslistgenerator.o : ./mapreslistgenerator.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/materialproxyfactory.P: ./materialproxyfactory.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/materialproxyfactory.P


$(OBJ_DIR)/materialproxyfactory.o : ./materialproxyfactory.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/matsys_interface.P: ./matsys_interface.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/matsys_interface.P


$(OBJ_DIR)/matsys_interface.o : ./matsys_interface.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mem_fgets.P: ./mem_fgets.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mem_fgets.P


$(OBJ_DIR)/mem_fgets.o : ./mem_fgets.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/modelinfo.P: ./modelinfo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/modelinfo.P


$(OBJ_DIR)/modelinfo.o : ./modelinfo.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/modelloader.P: ./modelloader.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/modelloader.P


$(OBJ_DIR)/modelloader.o : ./modelloader.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/mod_vis.P: ./mod_vis.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/mod_vis.P


$(OBJ_DIR)/mod_vis.o : ./mod_vis.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/netconsole.P: ./netconsole.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/netconsole.P


$(OBJ_DIR)/netconsole.o : ./netconsole.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/networkstringtable.P: ./networkstringtable.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/networkstringtable.P


$(OBJ_DIR)/networkstringtable.o : ./networkstringtable.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/networkstringtableclient.P: ./networkstringtableclient.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/networkstringtableclient.P


$(OBJ_DIR)/networkstringtableclient.o : ./networkstringtableclient.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/networkstringtableitem.P: ./networkstringtableitem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/networkstringtableitem.P


$(OBJ_DIR)/networkstringtableitem.o : ./networkstringtableitem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/networkstringtableserver.P: ./networkstringtableserver.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/networkstringtableserver.P


$(OBJ_DIR)/networkstringtableserver.o : ./networkstringtableserver.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/net_chan.P: ./net_chan.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/net_chan.P


$(OBJ_DIR)/net_chan.o : ./net_chan.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/net_steamsocketmgr.P: ./net_steamsocketmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/net_steamsocketmgr.P


$(OBJ_DIR)/net_steamsocketmgr.o : ./net_steamsocketmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/net_support.P: ./net_support.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/net_support.P


$(OBJ_DIR)/net_support.o : ./net_support.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/net_synctags.P: ./net_synctags.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/net_synctags.P


$(OBJ_DIR)/net_synctags.o : ./net_synctags.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/net_ws.P: ./net_ws.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/net_ws.P


$(OBJ_DIR)/net_ws.o : ./net_ws.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/net_ws_queued_packet_sender.P: ./net_ws_queued_packet_sender.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/net_ws_queued_packet_sender.P


$(OBJ_DIR)/net_ws_queued_packet_sender.o : ./net_ws_queued_packet_sender.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/occlusionsystem.P: ./occlusionsystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/occlusionsystem.P


$(OBJ_DIR)/occlusionsystem.o : ./occlusionsystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/overlay.P: ./overlay.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/overlay.P


$(OBJ_DIR)/overlay.o : ./overlay.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/packed_entity.P: ./packed_entity.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/packed_entity.P


$(OBJ_DIR)/packed_entity.o : ./packed_entity.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/perfuipanel.P: ./perfuipanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/perfuipanel.P


$(OBJ_DIR)/perfuipanel.o : ./perfuipanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/precache.P: ./precache.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/precache.P


$(OBJ_DIR)/precache.o : ./precache.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/pr_edict.P: ./pr_edict.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/pr_edict.P


$(OBJ_DIR)/pr_edict.o : ./pr_edict.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/pure_server.P: ./pure_server.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/pure_server.P


$(OBJ_DIR)/pure_server.o : ./pure_server.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/quakedef.P: ./quakedef.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/quakedef.P


$(OBJ_DIR)/quakedef.o : ./quakedef.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/randomstream.P: ./randomstream.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/randomstream.P


$(OBJ_DIR)/randomstream.o : ./randomstream.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/render_pch.P: ./render_pch.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/render_pch.P


$(OBJ_DIR)/render_pch.h.P: ./render_pch.h
	$(GEN_DEP_PCH_FILE)

-include $(OBJ_DIR)/render_pch.h.P

$(OBJ_DIR)/render_pch.h.gch : ./render_pch.h
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/render_pch.o : ./render_pch.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/replay.P: ./replay.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/replay.P


$(OBJ_DIR)/replay.o : ./replay.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/replayclient.P: ./replayclient.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/replayclient.P


$(OBJ_DIR)/replayclient.o : ./replayclient.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/replaydemo.P: ./replaydemo.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/replaydemo.P


$(OBJ_DIR)/replaydemo.o : ./replaydemo.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/replayhistorymanager.P: ./replayhistorymanager.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/replayhistorymanager.P


$(OBJ_DIR)/replayhistorymanager.o : ./replayhistorymanager.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/replayserver.P: ./replayserver.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/replayserver.P


$(OBJ_DIR)/replayserver.o : ./replayserver.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/rpt_engine.P: ./rpt_engine.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/rpt_engine.P


$(OBJ_DIR)/rpt_engine.o : ./rpt_engine.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_areaportal.P: ./r_areaportal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_areaportal.P


$(OBJ_DIR)/r_areaportal.o : ./r_areaportal.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_decal.P: ./r_decal.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_decal.P


$(OBJ_DIR)/r_decal.o : ./r_decal.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_efx.P: ./r_efx.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_efx.P


$(OBJ_DIR)/r_efx.o : ./r_efx.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/r_linefile.P: ./r_linefile.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/r_linefile.P


$(OBJ_DIR)/r_linefile.o : ./r_linefile.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/saverestore_filesystem.P: ./saverestore_filesystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/saverestore_filesystem.P


$(OBJ_DIR)/saverestore_filesystem.o : ./saverestore_filesystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/saverestore_filesystem_passthrough.P: ./saverestore_filesystem_passthrough.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/saverestore_filesystem_passthrough.P


$(OBJ_DIR)/saverestore_filesystem_passthrough.o : ./saverestore_filesystem_passthrough.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/servermsghandler.P: ./servermsghandler.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/servermsghandler.P


$(OBJ_DIR)/servermsghandler.o : ./servermsghandler.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/server_pch.P: ./server_pch.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/server_pch.P


$(OBJ_DIR)/server_pch.h.P: ./server_pch.h
	$(GEN_DEP_PCH_FILE)

-include $(OBJ_DIR)/server_pch.h.P

$(OBJ_DIR)/server_pch.h.gch : ./server_pch.h
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/server_pch.o : ./server_pch.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/shadowmgr.P: ./shadowmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/shadowmgr.P


$(OBJ_DIR)/shadowmgr.o : ./shadowmgr.cpp $(OBJ_DIR)/render_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/singleplayersharedmemory.P: ./singleplayersharedmemory.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/singleplayersharedmemory.P


$(OBJ_DIR)/singleplayersharedmemory.o : ./singleplayersharedmemory.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/snd_io.P: ./snd_io.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/snd_io.P


$(OBJ_DIR)/snd_io.o : ./snd_io.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sound_shared.P: ./sound_shared.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sound_shared.P


$(OBJ_DIR)/sound_shared.o : ./sound_shared.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/spatialpartition.P: ./spatialpartition.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/spatialpartition.P


$(OBJ_DIR)/spatialpartition.o : ./spatialpartition.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/staticpropmgr.P: ./staticpropmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/staticpropmgr.P


$(OBJ_DIR)/staticpropmgr.o : ./staticpropmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_client.P: ./sv_client.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_client.P


$(OBJ_DIR)/sv_client.o : ./sv_client.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_ents_write.P: ./sv_ents_write.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_ents_write.P


$(OBJ_DIR)/sv_ents_write.o : ./sv_ents_write.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_filter.P: ./sv_filter.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_filter.P


$(OBJ_DIR)/sv_filter.o : ./sv_filter.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_framesnapshot.P: ./sv_framesnapshot.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_framesnapshot.P


$(OBJ_DIR)/sv_framesnapshot.o : ./sv_framesnapshot.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_ipratelimit.P: ./sv_ipratelimit.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_ipratelimit.P


$(OBJ_DIR)/sv_ipratelimit.o : ./sv_ipratelimit.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_log.P: ./sv_log.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_log.P


$(OBJ_DIR)/sv_log.o : ./sv_log.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_main.P: ./sv_main.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_main.P


$(OBJ_DIR)/sv_main.o : ./sv_main.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_master.P: ./sv_master.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_master.P


$(OBJ_DIR)/sv_master.o : ./sv_master.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_master_legacy.P: ./sv_master_legacy.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_master_legacy.P


$(OBJ_DIR)/sv_master_legacy.o : ./sv_master_legacy.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_packedentities.P: ./sv_packedentities.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_packedentities.P


$(OBJ_DIR)/sv_packedentities.o : ./sv_packedentities.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_plugin.P: ./sv_plugin.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_plugin.P


$(OBJ_DIR)/sv_plugin.o : ./sv_plugin.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_precache.P: ./sv_precache.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_precache.P


$(OBJ_DIR)/sv_precache.o : ./sv_precache.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_rcon.P: ./sv_rcon.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_rcon.P


$(OBJ_DIR)/sv_rcon.o : ./sv_rcon.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_redirect.P: ./sv_redirect.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_redirect.P


$(OBJ_DIR)/sv_redirect.o : ./sv_redirect.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_remoteaccess.P: ./sv_remoteaccess.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_remoteaccess.P


$(OBJ_DIR)/sv_remoteaccess.o : ./sv_remoteaccess.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_steamauth.P: ./sv_steamauth.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_steamauth.P


$(OBJ_DIR)/sv_steamauth.o : ./sv_steamauth.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_uploaddata.P: ./sv_uploaddata.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_uploaddata.P


$(OBJ_DIR)/sv_uploaddata.o : ./sv_uploaddata.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sv_uploadgamestats.P: ./sv_uploadgamestats.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sv_uploadgamestats.P


$(OBJ_DIR)/sv_uploadgamestats.o : ./sv_uploadgamestats.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sys_dll.P: ./sys_dll.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sys_dll.P


$(OBJ_DIR)/sys_dll.o : ./sys_dll.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sys_dll2.P: ./sys_dll2.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sys_dll2.P


$(OBJ_DIR)/sys_dll2.o : ./sys_dll2.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sys_engine.P: ./sys_engine.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sys_engine.P


$(OBJ_DIR)/sys_engine.o : ./sys_engine.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sys_getmodes.P: ./sys_getmodes.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sys_getmodes.P


$(OBJ_DIR)/sys_getmodes.o : ./sys_getmodes.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sys_linuxwind.P: ./sys_linuxwind.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sys_linuxwind.P


$(OBJ_DIR)/sys_linuxwind.o : ./sys_linuxwind.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/sys_mainwind.P: ./sys_mainwind.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/sys_mainwind.P


$(OBJ_DIR)/sys_mainwind.o : ./sys_mainwind.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/testscriptmgr.P: ./testscriptmgr.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/testscriptmgr.P


$(OBJ_DIR)/testscriptmgr.o : ./testscriptmgr.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/tmessage.P: ./tmessage.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/tmessage.P


$(OBJ_DIR)/tmessage.o : ./tmessage.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/toolframework.P: ./toolframework.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/toolframework.P


$(OBJ_DIR)/toolframework.o : ./toolframework.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/traceinit.P: ./traceinit.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/traceinit.P


$(OBJ_DIR)/traceinit.o : ./traceinit.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vengineserver_impl.P: ./vengineserver_impl.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vengineserver_impl.P


$(OBJ_DIR)/vengineserver_impl.o : ./vengineserver_impl.cpp $(OBJ_DIR)/server_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_askconnectpanel.P: ./vgui_askconnectpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_askconnectpanel.P


$(OBJ_DIR)/vgui_askconnectpanel.o : ./vgui_askconnectpanel.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_basepanel.P: ./vgui_basepanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_basepanel.P


$(OBJ_DIR)/vgui_basepanel.o : ./vgui_basepanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_baseui_interface.P: ./vgui_baseui_interface.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_baseui_interface.P


$(OBJ_DIR)/vgui_baseui_interface.o : ./vgui_baseui_interface.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_budgetpanel.P: ./vgui_budgetpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_budgetpanel.P


$(OBJ_DIR)/vgui_budgetpanel.o : ./vgui_budgetpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_debugsystempanel.P: ./vgui_debugsystempanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_debugsystempanel.P


$(OBJ_DIR)/vgui_debugsystempanel.o : ./vgui_debugsystempanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_drawtreepanel.P: ./vgui_drawtreepanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_drawtreepanel.P


$(OBJ_DIR)/vgui_drawtreepanel.o : ./vgui_drawtreepanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_helpers.P: ./vgui_helpers.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_helpers.P


$(OBJ_DIR)/vgui_helpers.o : ./vgui_helpers.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_texturebudgetpanel.P: ./vgui_texturebudgetpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_texturebudgetpanel.P


$(OBJ_DIR)/vgui_texturebudgetpanel.o : ./vgui_texturebudgetpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_vprofgraphpanel.P: ./vgui_vprofgraphpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_vprofgraphpanel.P


$(OBJ_DIR)/vgui_vprofgraphpanel.o : ./vgui_vprofgraphpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_vprofpanel.P: ./vgui_vprofpanel.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_vprofpanel.P


$(OBJ_DIR)/vgui_vprofpanel.o : ./vgui_vprofpanel.cpp $(OBJ_DIR)/client_pch.h.gch
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vgui_watermark.P: ./vgui_watermark.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vgui_watermark.P


$(OBJ_DIR)/vgui_watermark.o : ./vgui_watermark.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/view.P: ./view.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/view.P


$(OBJ_DIR)/view.o : ./view.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/voiceserver_impl.P: ./voiceserver_impl.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/voiceserver_impl.P


$(OBJ_DIR)/voiceserver_impl.o : ./voiceserver_impl.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vprof_engine.P: ./vprof_engine.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vprof_engine.P


$(OBJ_DIR)/vprof_engine.o : ./vprof_engine.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/vprof_record.P: ./vprof_record.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/vprof_record.P


$(OBJ_DIR)/vprof_record.o : ./vprof_record.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/world.P: ./world.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/world.P


$(OBJ_DIR)/world.o : ./world.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/xboxsystem.P: ./xboxsystem.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/xboxsystem.P


$(OBJ_DIR)/xboxsystem.o : ./xboxsystem.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

$(OBJ_DIR)/zone.P: ./zone.cpp
	$(GEN_DEP_FILE)

-include $(OBJ_DIR)/zone.P


$(OBJ_DIR)/zone.o : ./zone.cpp
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)


OTHER_DEPENDENCIES = \



endif # (CFG=release)



