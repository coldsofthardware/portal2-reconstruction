NAME=client_portal_2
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
FORCEINCLUDES= -include tier0/platform.h 
ifeq "$(CFG)" "debug"
DEFINES += -DDEBUG -D_DEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=client -D_DLL_EXT=.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DUSE_SDL -DNO_STRING_T -DCLIENT_DLL -DVECTOR -DVERSION_SAFE_STEAM_API_INTERFACES -DPROTECTED_THINGS_ENABLE -DPORTAL -DUSES_ECON_ITEMS -DPORTAL2 -DPORTAL -DGAMEUI_EMBEDDED -DGAMEUI_EXPORTS -DVERSION_SAFE_STEAM_API_INTERFACES -DPORTAL2_PUZZLEMAKER -D_EXTERNAL_DLL_EXT=.so -DVPCGAMECAPS=PORTAL2 -DPROJECTDIR=$(SRCROOT)/game/client -D_DLL_EXT=.so -DSOURCE1=1 -DVPCGAME=portal2 -D_LINUX=1 -D_POSIX=1 -DLINUX=1 -DPOSIX=1 
else
DEFINES += -DNDEBUG -DGNUC -DPOSIX -DCOMPILER_GCC -DMEMOVERRIDE_MODULE=client -D_DLL_EXT=.so -D_LINUX -DLINUX -DPOSIX -D_POSIX -DBINK_VIDEO -DGL_GLEXT_PROTOTYPES -DDX_TO_GL_ABSTRACTION -DUSE_SDL -DNO_STRING_T -DCLIENT_DLL -DVECTOR -DVERSION_SAFE_STEAM_API_INTERFACES -DPROTECTED_THINGS_ENABLE -DPORTAL -DUSES_ECON_ITEMS -DPORTAL2 -DPORTAL -DGAMEUI_EMBEDDED -DGAMEUI_EXPORTS -DVERSION_SAFE_STEAM_API_INTERFACES -DPORTAL2_PUZZLEMAKER -D_EXTERNAL_DLL_EXT=.so -DVPCGAMECAPS=PORTAL2 -DPROJECTDIR=$(SRCROOT)/game/client -D_DLL_EXT=.so -DSOURCE1=1 -DVPCGAME=portal2 -D_LINUX=1 -D_POSIX=1 -DLINUX=1 -DPOSIX=1 
endif
INCLUDEDIRS += ./hl2 ./hl2/elements ../../game/shared/hl2 ../../game/shared/episodic ../../public ../../game/shared/multiplayer ../../game/shared/portal ./portal ./portal2 ./hl2 ./hl2/elements ./portal ./portal/vgui ../../game/shared/hl2 ../../game/shared/multiplayer ../../game/shared/portal ./ ../../common ../../public ../../public/tier0 ../../public/tier1 ../../thirdparty/SDL2 ../../game/shared ./game_controls $(OBJ_DIR) ../../game/client/portal2/generated_proto ../../thirdparty/protobuf-2.3.0/src ../../gcsdk/steamextra ../../game/client/portal2/generated_proto ../../thirdparty/protobuf-2.3.0/src ../../game/shared/econ ../../gcsdk/steamextra ./econ ../../public/meshutils ../../game/client/portal2/gameui ../../game/shared/portal2 
CONFTYPE=dll
IMPORTLIBRARY=
GAMEOUTPUTFILE=../../../game/portal2/bin/client.so
OUTPUTFILE=$(OBJ_DIR)/client.so


POSTBUILDCOMMAND=true



CPPFILES= \
    ../../common/blackbox_helper.cpp \
    ../../common/CegClientWrapper.cpp \
    ../../common/compiledcaptionswap.cpp \
    ../../common/imageutils.cpp \
    ../../common/language.cpp \
    ../../common/randoverride.cpp \
    ../../game/client/econ/econ_consumables.cpp \
    ../../game/client/gc_clientsystem.cpp \
    ../../game/client/portal2/generated_proto/base_gcmessages.pb.cc \
    ../../game/client/portal2/generated_proto/steammessages.pb.cc \
    ../../game/shared/activitylist.cpp \
    ../../game/shared/ammodef.cpp \
    ../../game/shared/animation.cpp \
    ../../game/shared/basecombatcharacter_shared.cpp \
    ../../game/shared/basecombatweapon_shared.cpp \
    ../../game/shared/baseentity_shared.cpp \
    ../../game/shared/basegrenade_shared.cpp \
    ../../game/shared/baseparticleentity.cpp \
    ../../game/shared/baseplayer_shared.cpp \
    ../../game/shared/baseviewmodel_shared.cpp \
    ../../game/shared/base_gcmessages.cpp \
    ../../game/shared/base_playeranimstate.cpp \
    ../../game/shared/beam_shared.cpp \
    ../../game/shared/cam_thirdperson.cpp \
    ../../game/shared/collisionproperty.cpp \
    ../../game/shared/death_pose.cpp \
    ../../game/shared/debugoverlay_shared.cpp \
    ../../game/shared/decals.cpp \
    ../../game/shared/econ/attribute_manager.cpp \
    ../../game/shared/econ/econ_crafting_recipe.cpp \
    ../../game/shared/econ/econ_entity.cpp \
    ../../game/shared/econ/econ_entity_creation.cpp \
    ../../game/shared/econ/econ_gcmessages.cpp \
    ../../game/shared/econ/econ_holidays.cpp \
    ../../game/shared/econ/econ_item.cpp \
    ../../game/shared/econ/econ_item_constants.cpp \
    ../../game/shared/econ/econ_item_description.cpp \
    ../../game/shared/econ/econ_item_interface.cpp \
    ../../game/shared/econ/econ_item_inventory.cpp \
    ../../game/shared/econ/econ_item_preset.cpp \
    ../../game/shared/econ/econ_item_schema.cpp \
    ../../game/shared/econ/econ_item_system.cpp \
    ../../game/shared/econ/econ_item_tools.cpp \
    ../../game/shared/econ/econ_item_view.cpp \
    ../../game/shared/econ/econ_store.cpp \
    ../../game/shared/econ/econ_trading_session.cpp \
    ../../game/shared/econ/econ_wearable.cpp \
    ../../game/shared/econ/item_selection_criteria.cpp \
    ../../game/shared/econ/localization_provider.cpp \
    ../../game/shared/effect_dispatch_data.cpp \
    ../../game/shared/ehandle.cpp \
    ../../game/shared/entitylist_base.cpp \
    ../../game/shared/entityparticletrail_shared.cpp \
    ../../game/shared/env_detail_controller.cpp \
    ../../game/shared/env_wind_shared.cpp \
    ../../game/shared/eventlist.cpp \
    ../../game/shared/func_ladder.cpp \
    ../../game/shared/gamemovement.cpp \
    ../../game/shared/gamerules.cpp \
    ../../game/shared/gamerules_register.cpp \
    ../../game/shared/gamestats.cpp \
    ../../game/shared/gamestringpool.cpp \
    ../../game/shared/gamevars_shared.cpp \
    ../../game/shared/game_timescale_shared.cpp \
    ../../game/shared/gc_replicated_convars.cpp \
    ../../game/shared/gc_user.cpp \
    ../../game/shared/hintmessage.cpp \
    ../../game/shared/hintsystem.cpp \
    ../../game/shared/hl2/basehlcombatweapon_shared.cpp \
    ../../game/shared/hl2/env_headcrabcanister_shared.cpp \
    ../../game/shared/hl2/hl2_gamerules.cpp \
    ../../game/shared/hl2/hl_gamemovement.cpp \
    ../../game/shared/igamesystem.cpp \
    ../../game/shared/mapentities_shared.cpp \
    ../../game/shared/movevars_shared.cpp \
    ../../game/shared/mp_shareddefs.cpp \
    ../../game/shared/multiplayer/multiplayer_animstate.cpp \
    ../../game/shared/multiplay_gamerules.cpp \
    ../../game/shared/obstacle_pushaway.cpp \
    ../../game/shared/particlesystemquery.cpp \
    ../../game/shared/particle_parse.cpp \
    ../../game/shared/particle_property.cpp \
    ../../game/shared/physics_main_shared.cpp \
    ../../game/shared/physics_saverestore.cpp \
    ../../game/shared/physics_shared.cpp \
    ../../game/shared/point_bonusmaps_accessor.cpp \
    ../../game/shared/point_posecontroller.cpp \
    ../../game/shared/portal/baseprojectedentity_shared.cpp \
    ../../game/shared/portal/paint_blobs_shared.cpp \
    ../../game/shared/portal/paint_cleanser_manager.cpp \
    ../../game/shared/portal/paint_color_manager.cpp \
    ../../game/shared/portal/paint_power_info.cpp \
    ../../game/shared/portal/paint_power_user_interface.cpp \
    ../../game/shared/portal/paint_sprayer_shared.cpp \
    ../../game/shared/portal/paint_stream_manager.cpp \
    ../../game/shared/portal/paint_stream_shared.cpp \
    ../../game/shared/portal/portalsimulation.cpp \
    ../../game/shared/portal/portal_base2d_shared.cpp \
    ../../game/shared/portal/portal_collideable_enumerator.cpp \
    ../../game/shared/portal/portal_gamemovement.cpp \
    ../../game/shared/portal/portal_gamerules.cpp \
    ../../game/shared/portal/portal_gamestats_shared.cpp \
    ../../game/shared/portal/portal_mp_gamerules.cpp \
    ../../game/shared/portal/portal_placement.cpp \
    ../../game/shared/portal/portal_playeranimstate.cpp \
    ../../game/shared/portal/portal_player_shared.cpp \
    ../../game/shared/portal/portal_shareddefs.cpp \
    ../../game/shared/portal/portal_usermessages.cpp \
    ../../game/shared/portal/portal_util_shared.cpp \
    ../../game/shared/portal/portal_weapon_parse.cpp \
    ../../game/shared/portal/projectedwallentity_shared.cpp \
    ../../game/shared/portal/prop_portal_shared.cpp \
    ../../game/shared/portal/staticcollisionpolyhedroncache.cpp \
    ../../game/shared/portal/stick_partner.cpp \
    ../../game/shared/portal/trigger_tractorbeam_shared.cpp \
    ../../game/shared/portal/weapon_paintgun_shared.cpp \
    ../../game/shared/portal/weapon_portalbase.cpp \
    ../../game/shared/portal/weapon_portalbasecombatweapon.cpp \
    ../../game/shared/portal/weapon_portalgun_shared.cpp \
    ../../game/shared/portal2/damage_database.cpp \
    ../../game/shared/portal2/hitbox_damaged_entity_shared.cpp \
    ../../game/shared/portal2/material_index_data_ops_proxy.cpp \
    ../../game/shared/portal2/paint_saverestore.cpp \
    ../../game/shared/portal2/player_pickup.cpp \
    ../../game/shared/portal2/portal2_item_inventory.cpp \
    ../../game/shared/portal2/portal2_item_schema.cpp \
    ../../game/shared/portal2/portal2_item_system.cpp \
    ../../game/shared/portal2/portal2_leaderboard_bucketizer.cpp \
    ../../game/shared/portal2/portal_grabcontroller_shared.cpp \
    ../../game/shared/portal2/portal_pointpush_shared.cpp \
    ../../game/shared/portal2/trigger_catapult_shared.cpp \
    ../../game/shared/portal2/weapon_item_base_shared.cpp \
    ../../game/shared/portal2/weapon_promo_items_shared.cpp \
    ../../game/shared/precache_register.cpp \
    ../../game/shared/predictableid.cpp \
    ../../game/shared/predicted_viewmodel.cpp \
    ../../game/shared/predictioncopy.cpp \
    ../../game/shared/predictioncopy_helpers.cpp \
    ../../game/shared/predictioncopy_test.cpp \
    ../../game/shared/props_shared.cpp \
    ../../game/shared/ragdoll_shared.cpp \
    ../../game/shared/rope_helpers.cpp \
    ../../game/shared/saverestore.cpp \
    ../../game/shared/sceneentity_shared.cpp \
    ../../game/shared/script_intro_shared.cpp \
    ../../game/shared/sequence_transitioner.cpp \
    ../../game/shared/sharedfunctorutils.cpp \
    ../../game/shared/sheetsimulator.cpp \
    ../../game/shared/simtimer.cpp \
    ../../game/shared/singleplay_gamerules.cpp \
    ../../game/shared/soundemittersystem.cpp \
    ../../game/shared/soundenvelope.cpp \
    ../../game/shared/sprite.cpp \
    ../../game/shared/spritetrail.cpp \
    ../../game/shared/steamworks_gamestats.cpp \
    ../../game/shared/studio_shared.cpp \
    ../../game/shared/takedamageinfo.cpp \
    ../../game/shared/teamplayroundbased_gamerules.cpp \
    ../../game/shared/teamplay_gamerules.cpp \
    ../../game/shared/test_ehandle.cpp \
    ../../game/shared/ugc_file_info_manager.cpp \
    ../../game/shared/ugc_request_manager.cpp \
    ../../game/shared/ugc_utils.cpp \
    ../../game/shared/ugc_workshop_manager.cpp \
    ../../game/shared/usercmd.cpp \
    ../../game/shared/usermessages.cpp \
    ../../game/shared/util_shared.cpp \
    ../../game/shared/vehicle_viewblend_shared.cpp \
    ../../game/shared/voice_banmgr.cpp \
    ../../game/shared/voice_status.cpp \
    ../../game/shared/vscript_shared.cpp \
    ../../game/shared/weapon_parse.cpp \
    ../../public/bone_accessor.cpp \
    ../../public/client_class.cpp \
    ../../public/closedcaptions.cpp \
    ../../public/collisionutils.cpp \
    ../../public/crtmemdebug.cpp \
    ../../public/dt_recv.cpp \
    ../../public/dt_utlvector_common.cpp \
    ../../public/dt_utlvector_recv.cpp \
    ../../public/filesystem_helpers.cpp \
    ../../public/interpolatortypes.cpp \
    ../../public/jigglebones.cpp \
    ../../public/networkvar.cpp \
    ../../public/phonemeconverter.cpp \
    ../../public/posedebugger.cpp \
    ../../public/rope_physics.cpp \
    ../../public/scratchpad3d.cpp \
    ../../public/scratchpadutils.cpp \
    ../../public/sentence.cpp \
    ../../public/simple_physics.cpp \
    ../../public/soundparametersinternal.cpp \
    ../../public/stringregistry.cpp \
    ../../public/studio.cpp \
    ../../public/tier0/memoverride.cpp \
    ../../public/tier1/interpolatedvar.cpp \
    ../../public/tools/bonelist.cpp \
    ../../public/vallocator.cpp \
    ../../public/vgui_controls/vgui_controls.cpp \
    animatedentitytextureproxy.cpp \
    animatedoffsettextureproxy.cpp \
    animatedtextureproxy.cpp \
    animatespecifictextureproxy.cpp \
    baseanimatedtextureproxy.cpp \
    baseclientrendertargets.cpp \
    beamdraw.cpp \
    bone_merge_cache.cpp \
    camomaterialproxy.cpp \
    cdll_bounded_cvars.cpp \
    cdll_client_int.cpp \
    cdll_util.cpp \
    classmap.cpp \
    clientalphaproperty.cpp \
    cliententitylist.cpp \
    clientleafsystem.cpp \
    clientmode_shared.cpp \
    clientshadowmgr.cpp \
    clientsideeffects.cpp \
    clientsideeffects_test.cpp \
    clientsteamcontext.cpp \
    client_factorylist.cpp \
    client_thinklist.cpp \
    cl_mat_stub.cpp \
    colorcorrectionmgr.cpp \
    commentary_modelviewer.cpp \
    convarproxy.cpp \
    cycleproxy.cpp \
    c_ai_basehumanoid.cpp \
    c_ai_basenpc.cpp \
    c_baseanimating.cpp \
    c_baseanimatingoverlay.cpp \
    c_basecombatcharacter.cpp \
    c_basecombatweapon.cpp \
    c_basedoor.cpp \
    c_baseentity.cpp \
    c_baseflex.cpp \
    c_baselesson.cpp \
    c_baseplayer.cpp \
    c_basetempentity.cpp \
    c_basetoggle.cpp \
    c_baseviewmodel.cpp \
    c_beamspotlight.cpp \
    c_breakableprop.cpp \
    c_colorcorrection.cpp \
    c_colorcorrectionvolume.cpp \
    c_combatweaponworldclone.cpp \
    c_dynamiclight.cpp \
    c_effects.cpp \
    c_entitydissolve.cpp \
    c_entityflame.cpp \
    c_entityfreezing.cpp \
    c_entityparticletrail.cpp \
    c_env_ambient_light.cpp \
    c_env_dof_controller.cpp \
    c_env_fog_controller.cpp \
    c_env_particlescript.cpp \
    c_env_projectedtexture.cpp \
    c_env_screenoverlay.cpp \
    c_env_tonemap_controller.cpp \
    c_fire_smoke.cpp \
    c_fish.cpp \
    c_func_areaportalwindow.cpp \
    c_func_breakablesurf.cpp \
    c_func_brush.cpp \
    c_func_conveyor.cpp \
    c_func_dust.cpp \
    c_func_lod.cpp \
    c_func_movelinear.cpp \
    c_func_occluder.cpp \
    c_func_reflective_glass.cpp \
    c_func_rotating.cpp \
    c_func_smokevolume.cpp \
    c_func_tracktrain.cpp \
    c_gameinstructor.cpp \
    c_gib.cpp \
    c_hairball.cpp \
    c_impact_effects.cpp \
    c_info_overlay_accessor.cpp \
    c_keyvalue_saver.cpp \
    c_lightglow.cpp \
    c_materialmodifycontrol.cpp \
    c_movie_display.cpp \
    c_movie_explosion.cpp \
    c_particle_fire.cpp \
    c_particle_smokegrenade.cpp \
    c_particle_system.cpp \
    c_physbox.cpp \
    c_physicsprop.cpp \
    c_physics_prop_statue.cpp \
    c_physmagnet.cpp \
    c_pixel_visibility.cpp \
    c_plasma.cpp \
    c_playerresource.cpp \
    c_point_camera.cpp \
    c_point_commentary_node.cpp \
    c_postprocesscontroller.cpp \
    c_props.cpp \
    c_prop_hallucination.cpp \
    c_prop_vehicle.cpp \
    c_ragdoll_manager.cpp \
    c_recipientfilter.cpp \
    c_rope.cpp \
    c_rumble.cpp \
    c_sceneentity.cpp \
    c_shadowcontrol.cpp \
    c_slideshow_display.cpp \
    c_smokestack.cpp \
    c_smoke_trail.cpp \
    c_soundscape.cpp \
    c_spatialentity.cpp \
    c_spotlight_end.cpp \
    c_sprite.cpp \
    c_sprite_perfmonitor.cpp \
    c_steamjet.cpp \
    c_stickybolt.cpp \
    c_sun.cpp \
    c_sunlightshadowcontrol.cpp \
    c_surfacerender.cpp \
    c_te.cpp \
    c_team.cpp \
    c_team_objectiveresource.cpp \
    c_tesla.cpp \
    c_testtraceline.cpp \
    c_test_proxytoggle.cpp \
    c_te_armorricochet.cpp \
    c_te_basebeam.cpp \
    c_te_beamentpoint.cpp \
    c_te_beaments.cpp \
    c_te_beamfollow.cpp \
    c_te_beamlaser.cpp \
    c_te_beampoints.cpp \
    c_te_beamring.cpp \
    c_te_beamringpoint.cpp \
    c_te_beamspline.cpp \
    c_te_bloodsprite.cpp \
    c_te_bloodstream.cpp \
    c_te_breakmodel.cpp \
    c_te_bspdecal.cpp \
    c_te_bubbles.cpp \
    c_te_bubbletrail.cpp \
    c_te_clientprojectile.cpp \
    c_te_decal.cpp \
    c_te_dynamiclight.cpp \
    c_te_effect_dispatch.cpp \
    c_te_energysplash.cpp \
    c_te_explosion.cpp \
    c_te_fizz.cpp \
    c_te_footprint.cpp \
    c_te_glassshatter.cpp \
    c_te_glowsprite.cpp \
    c_te_impact.cpp \
    c_te_killplayerattachments.cpp \
    c_te_largefunnel.cpp \
    c_te_legacytempents.cpp \
    c_te_muzzleflash.cpp \
    c_te_particlesystem.cpp \
    c_te_physicsprop.cpp \
    c_te_playerdecal.cpp \
    c_te_projecteddecal.cpp \
    c_te_showline.cpp \
    c_te_smoke.cpp \
    c_te_sparks.cpp \
    c_te_sprite.cpp \
    c_te_spritespray.cpp \
    c_te_worlddecal.cpp \
    c_tracer.cpp \
    c_triggers.cpp \
    c_user_message_register.cpp \
    c_vehicle_choreo_generic.cpp \
    c_vehicle_jeep.cpp \
    c_vguiscreen.cpp \
    c_waterlodcontrol.cpp \
    c_world.cpp \
    detailobjectsystem.cpp \
    dummyproxy.cpp \
    econ/backpack_panel.cpp \
    econ/base_loadout_panel.cpp \
    econ/confirm_delete_dialog.cpp \
    econ/confirm_dialog.cpp \
    econ/econ_controls.cpp \
    econ/item_confirm_delete_dialog.cpp \
    econ/item_model_panel.cpp \
    econ/item_pickup_panel.cpp \
    econ/item_style_select_dialog.cpp \
    econ/store/store_page.cpp \
    econ/store/store_page_new.cpp \
    econ/store/store_panel.cpp \
    econ/store/store_preview_item.cpp \
    econ/store/store_viewcart.cpp \
    econ/tool_items/collection_tool_ui.cpp \
    econ/tool_items/custom_texture_cache.cpp \
    econ/tool_items/custom_texture_tool.cpp \
    econ/tool_items/decoder_ring_tool.cpp \
    econ/tool_items/gift_wrap_tool.cpp \
    econ/tool_items/paint_can_tool.cpp \
    econ/tool_items/rename_tool_ui.cpp \
    econ/tool_items/tool_items.cpp \
    effectsclient.cpp \
    entityoriginmaterialproxy.cpp \
    entity_client_tools.cpp \
    episodic/flesh_internal_material_proxy.cpp \
    flashlighteffect.cpp \
    foundryhelpers_client.cpp \
    functionproxy.cpp \
    fx.cpp \
    fx_blood.cpp \
    fx_cube.cpp \
    fx_discreetline.cpp \
    fx_envelope.cpp \
    fx_explosion.cpp \
    fx_fleck.cpp \
    fx_impact.cpp \
    fx_interpvalue.cpp \
    fx_line.cpp \
    fx_quad.cpp \
    fx_shelleject.cpp \
    fx_sparks.cpp \
    fx_staticline.cpp \
    fx_tracer.cpp \
    fx_trail.cpp \
    fx_water.cpp \
    gametrace_client.cpp \
    game_controls/basemodel_panel.cpp \
    game_controls/baseviewport.cpp \
    game_controls/clientscoreboarddialog.cpp \
    game_controls/commandmenu.cpp \
    game_controls/iconpanel.cpp \
    game_controls/intromenu.cpp \
    game_controls/mapoverview.cpp \
    game_controls/navigationpanel.cpp \
    game_controls/navprogress.cpp \
    game_controls/spectatorgui.cpp \
    game_controls/teammenu.cpp \
    game_controls/vguitextwindow.cpp \
    glow_outline_effect.cpp \
    glow_overlay.cpp \
    history_resource.cpp \
    hl2/c_antlion_dust.cpp \
    hl2/c_ar2_explosion.cpp \
    hl2/c_barney.cpp \
    hl2/c_basehlcombatweapon.cpp \
    hl2/c_basehlplayer.cpp \
    hl2/c_citadel_effects.cpp \
    hl2/c_corpse.cpp \
    hl2/c_func_monitor.cpp \
    hl2/c_func_tankmortar.cpp \
    hl2/c_hl2_playerlocaldata.cpp \
    hl2/c_info_teleporter_countdown.cpp \
    hl2/c_plasma_beam_node.cpp \
    hl2/c_prop_combine_ball.cpp \
    hl2/c_script_intro.cpp \
    hl2/c_waterbullet.cpp \
    hl2/c_weapon_stunstick.cpp \
    hl2/fx_bugbait.cpp \
    hl2/fx_hl2_impacts.cpp \
    hl2/fx_hl2_tracers.cpp \
    hl2/hl_in_main.cpp \
    hl2/hl_prediction.cpp \
    hl2/hud_autoaim.cpp \
    hl2/vgui_rootpanel_hl2.cpp \
    hltvcamera.cpp \
    hud.cpp \
    hud_basechat.cpp \
    hud_chat.cpp \
    hud_closecaption.cpp \
    hud_crosshair.cpp \
    hud_element_helper.cpp \
    hud_lcd.cpp \
    hud_locator_target.cpp \
    hud_msg.cpp \
    hud_pdump.cpp \
    hud_redraw.cpp \
    hud_savestatus.cpp \
    hud_subtitles.cpp \
    hud_weapon.cpp \
    initializer.cpp \
    in_camera.cpp \
    in_joystick.cpp \
    in_main.cpp \
    in_mouse.cpp \
    in_steamcontroller.cpp \
    in_trackir.cpp \
    isnpcproxy.cpp \
    lampbeamproxy.cpp \
    lamphaloproxy.cpp \
    materialproxydict.cpp \
    mathproxy.cpp \
    matrixproxy.cpp \
    menu.cpp \
    message.cpp \
    modelrendersystem.cpp \
    movehelper_client.cpp \
    mp3player.cpp \
    nextbot/c_nextbot.cpp \
    object_motion_blur_effect.cpp \
    panelmetaclassmgr.cpp \
    particlemgr.cpp \
    particlesphererenderer.cpp \
    particles_attractor.cpp \
    particles_ez.cpp \
    particles_localspace.cpp \
    particles_new.cpp \
    particles_simple.cpp \
    particle_collision.cpp \
    particle_litsmokeemitter.cpp \
    particle_proxies.cpp \
    particle_simple3d.cpp \
    perfvisualbenchmark.cpp \
    physics.cpp \
    physics_main_client.cpp \
    physpropclientside.cpp \
    playerandobjectenumerator.cpp \
    portal/clientmode_portal.cpp \
    portal/c_env_lightraill_endpoint.cpp \
    portal/c_env_portal_path_track.cpp \
    portal/c_func_noportal_volume.cpp \
    portal/c_func_portal_bumper.cpp \
    portal/c_neurotoxin_countdown.cpp \
    portal/c_npc_portal_turret_floor.cpp \
    portal/c_npc_rocket_turret.cpp \
    portal/c_portalghostrenderable.cpp \
    portal/c_portal_base2d.cpp \
    portal/c_portal_gamestats.cpp \
    portal/c_portal_player.cpp \
    portal/c_prop_energy_ball.cpp \
    portal/c_prop_mirror.cpp \
    portal/c_prop_portal.cpp \
    portal/c_prop_portal_stats_display.cpp \
    portal/c_trigger_portal_cleanser.cpp \
    portal/c_weapon_physcannon.cpp \
    portal/c_weapon_portalgun.cpp \
    portal/c_weapon_stubs_portal.cpp \
    portal/fx_portal.cpp \
    portal/hud_quickinfo.cpp \
    portal/materialproxy_portalstatic.cpp \
    portal/materialproxy_portal_pickalphamask.cpp \
    portal/portalrender.cpp \
    portal/portalrenderable_flatbasic.cpp \
    portal/portal_credits.cpp \
    portal/portal_dynamicmeshrenderingutils.cpp \
    portal/portal_hud_crosshair.cpp \
    portal/portal_render_targets.cpp \
    portal/vgui_neurotoxin_countdown_screen.cpp \
    portal/vgui_portal_stats_display_screen.cpp \
    portal2/c_baseprojectedentity.cpp \
    portal2/c_baseprojector.cpp \
    portal2/c_community_coop.cpp \
    portal2/c_env_portal_laser.cpp \
    portal2/c_fizzler_effects.cpp \
    portal2/c_fizzler_multiorigin_sound_player.cpp \
    portal2/c_hitbox_damaged_entity.cpp \
    portal2/c_indicator_panel.cpp \
    portal2/c_info_placement_helper.cpp \
    portal2/c_info_portal_score.cpp \
    portal2/c_item_photo.cpp \
    portal2/c_level_placard_display.cpp \
    portal2/c_mp_lobby_screen.cpp \
    portal2/c_npc_hover_turret.cpp \
    portal2/c_npc_personality_core.cpp \
    portal2/c_paintblob.cpp \
    portal2/c_paintblob_render.cpp \
    portal2/c_paint_input.cpp \
    portal2/c_paint_messages.cpp \
    portal2/c_paint_sprayer.cpp \
    portal2/c_paint_stream.cpp \
    portal2/c_perfmonitor.cpp \
    portal2/c_pointsurvey.cpp \
    portal2/c_portal2_lesson.cpp \
    portal2/c_portal_beam_helper.cpp \
    portal2/c_portal_mp_stats.cpp \
    portal2/c_portal_playerlocaldata.cpp \
    portal2/c_portal_pointpush.cpp \
    portal2/c_portal_race_checkpoint.cpp \
    portal2/c_projectedwallentity.cpp \
    portal2/c_projected_entity_ambient_sound_proxy.cpp \
    portal2/c_prop_floor_button.cpp \
    portal2/c_prop_linked_portal_door.cpp \
    portal2/c_prop_paint_bomb.cpp \
    portal2/c_prop_rockettripwire.cpp \
    portal2/c_prop_tractorbeam.cpp \
    portal2/c_prop_weightedcube.cpp \
    portal2/c_trigger_catapult.cpp \
    portal2/c_trigger_paint_cleanser.cpp \
    portal2/c_trigger_tractorbeam.cpp \
    portal2/c_weapon_paintgun.cpp \
    portal2/gameui/backgroundmenubutton.cpp \
    portal2/gameui/basesavegamedialog.cpp \
    portal2/gameui/bitmapimagepanel.cpp \
    portal2/gameui/commandcheckbutton.cpp \
    portal2/gameui/contentcontroldialog.cpp \
    portal2/gameui/createmultiplayergamebotpage.cpp \
    portal2/gameui/createmultiplayergamedialog.cpp \
    portal2/gameui/createmultiplayergamegameplaypage.cpp \
    portal2/gameui/createmultiplayergameserverpage.cpp \
    portal2/gameui/customtabexplanationdialog.cpp \
    portal2/gameui/cvarnegatecheckbutton.cpp \
    portal2/gameui/cvarslider.cpp \
    portal2/gameui/cvartextentry.cpp \
    portal2/gameui/cvartogglecheckbutton.cpp \
    portal2/gameui/gameconsole.cpp \
    portal2/gameui/gameconsoledialog.cpp \
    portal2/gameui/gameui_interface.cpp \
    portal2/gameui/gameui_util.cpp \
    portal2/gameui/keytogglecheckbutton.cpp \
    portal2/gameui/labeledcommandcombobox.cpp \
    portal2/gameui/loadingdialog.cpp \
    portal2/gameui/loadingtippanel.cpp \
    portal2/gameui/modinfo.cpp \
    portal2/gameui/mousemessageforwardingpanel.cpp \
    portal2/gameui/multiplayeradvanceddialog.cpp \
    portal2/gameui/optionsdialog.cpp \
    portal2/gameui/optionssubaudio.cpp \
    portal2/gameui/optionssubdifficulty.cpp \
    portal2/gameui/optionssubgame.cpp \
    portal2/gameui/optionssubkeyboard.cpp \
    portal2/gameui/optionssubmouse.cpp \
    portal2/gameui/optionssubmultiplayer.cpp \
    portal2/gameui/optionssubportal.cpp \
    portal2/gameui/optionssubvideo.cpp \
    portal2/gameui/optionssubvoice.cpp \
    portal2/gameui/panellistpanel.cpp \
    portal2/gameui/playerlistdialog.cpp \
    portal2/gameui/portal2/basemodframe.cpp \
    portal2/gameui/portal2/basemodpanel.cpp \
    portal2/gameui/portal2/gamemodes.cpp \
    portal2/gameui/portal2/steamcloudsync.cpp \
    portal2/gameui/portal2/transitionpanel.cpp \
    portal2/gameui/portal2/uiavatarimage.cpp \
    portal2/gameui/portal2/uigamedata.cpp \
    portal2/gameui/portal2/uigamedata_invite.cpp \
    portal2/gameui/portal2/uigamedata_storage.cpp \
    portal2/gameui/portal2/vachievements.cpp \
    portal2/gameui/portal2/vaddonassociation.cpp \
    portal2/gameui/portal2/vaddons.cpp \
    portal2/gameui/portal2/vadvancedvideo.cpp \
    portal2/gameui/portal2/vattractscreen.cpp \
    portal2/gameui/portal2/vaudio.cpp \
    portal2/gameui/portal2/vaudiovideo.cpp \
    portal2/gameui/portal2/vautosavenotice.cpp \
    portal2/gameui/portal2/vchallengemodedialog.cpp \
    portal2/gameui/portal2/vcloud.cpp \
    portal2/gameui/portal2/vcommunitymapdialog.cpp \
    portal2/gameui/portal2/vcontrolleroptions.cpp \
    portal2/gameui/portal2/vcontrolleroptionsbuttons.cpp \
    portal2/gameui/portal2/vcontrolleroptionssticks.cpp \
    portal2/gameui/portal2/vcoopexitchoice.cpp \
    portal2/gameui/portal2/vcoopmode.cpp \
    portal2/gameui/portal2/vcustomcampaigns.cpp \
    portal2/gameui/portal2/vdialoglistbutton.cpp \
    portal2/gameui/portal2/vdownloadcampaign.cpp \
    portal2/gameui/portal2/vdownloads.cpp \
    portal2/gameui/portal2/vdropdownmenu.cpp \
    portal2/gameui/portal2/vendingsplitscreen.cpp \
    portal2/gameui/portal2/vextrasdialog.cpp \
    portal2/gameui/portal2/vfadeoutstartgame.cpp \
    portal2/gameui/portal2/vfadeouttoeconui.cpp \
    portal2/gameui/portal2/vflyoutmenu.cpp \
    portal2/gameui/portal2/vfooterpanel.cpp \
    portal2/gameui/portal2/vfoundgames.cpp \
    portal2/gameui/portal2/vfoundgroupgames.cpp \
    portal2/gameui/portal2/vfoundpublicgames.cpp \
    portal2/gameui/portal2/vgamelobby.cpp \
    portal2/gameui/portal2/vgamelobbychat.cpp \
    portal2/gameui/portal2/vgameoptions.cpp \
    portal2/gameui/portal2/vgamesettings.cpp \
    portal2/gameui/portal2/vgenericconfirmation.cpp \
    portal2/gameui/portal2/vgenericpanellist.cpp \
    portal2/gameui/portal2/vgenericwaitscreen.cpp \
    portal2/gameui/portal2/vgetlegacydata.cpp \
    portal2/gameui/portal2/vhybridbutton.cpp \
    portal2/gameui/portal2/vingamechapterselect.cpp \
    portal2/gameui/portal2/vingamedifficultyselect.cpp \
    portal2/gameui/portal2/vingamekickplayerlist.cpp \
    portal2/gameui/portal2/vingamemainmenu.cpp \
    portal2/gameui/portal2/vkeybindings.cpp \
    portal2/gameui/portal2/vkeyboardmouse.cpp \
    portal2/gameui/portal2/vleaderboard.cpp \
    portal2/gameui/portal2/vloadingprogress.cpp \
    portal2/gameui/portal2/vmainmenu.cpp \
    portal2/gameui/portal2/vmenubackground.cpp \
    portal2/gameui/portal2/vmovieplayer.cpp \
    portal2/gameui/portal2/vmultiplayer.cpp \
    portal2/gameui/portal2/vnewgamedialog.cpp \
    portal2/gameui/portal2/voptions.cpp \
    portal2/gameui/portal2/voptionscloud.cpp \
    portal2/gameui/portal2/vpasswordentry.cpp \
    portal2/gameui/portal2/vplaytestdemosdialog.cpp \
    portal2/gameui/portal2/vplaytestuploadwait.cpp \
    portal2/gameui/portal2/vportalchallengestatspanel.cpp \
    portal2/gameui/portal2/vportalleaderboard.cpp \
    portal2/gameui/portal2/vportalleaderboardhud.cpp \
    portal2/gameui/portal2/vpuzzlemaker.cpp \
    portal2/gameui/portal2/vpuzzlemakercompiledialog.cpp \
    portal2/gameui/portal2/vpuzzlemakerexitconfirmation.cpp \
    portal2/gameui/portal2/vpuzzlemakermenu.cpp \
    portal2/gameui/portal2/vpuzzlemakermychambers.cpp \
    portal2/gameui/portal2/vpuzzlemakerpublishprogress.cpp \
    portal2/gameui/portal2/vpuzzlemakersavedialog.cpp \
    portal2/gameui/portal2/vpuzzlemakeruilistitem.cpp \
    portal2/gameui/portal2/vpvplobby.cpp \
    portal2/gameui/portal2/vquickjoin.cpp \
    portal2/gameui/portal2/vquickjoingroups.cpp \
    portal2/gameui/portal2/vquickplay.cpp \
    portal2/gameui/portal2/vratemapdialog.cpp \
    portal2/gameui/portal2/vsaveloadgamedialog.cpp \
    portal2/gameui/portal2/vsignindialog.cpp \
    portal2/gameui/portal2/vsingleplayer.cpp \
    portal2/gameui/portal2/vslidercontrol.cpp \
    portal2/gameui/portal2/vsoundtest.cpp \
    portal2/gameui/portal2/vspinnercontrol.cpp \
    portal2/gameui/portal2/vstartcoopgame.cpp \
    portal2/gameui/portal2/vsteamcloudconfirmation.cpp \
    portal2/gameui/portal2/vsteamlinkdialog.cpp \
    portal2/gameui/portal2/vtransitionscreen.cpp \
    portal2/gameui/portal2/vvideo.cpp \
    portal2/gameui/portal2/vvoteoptions.cpp \
    portal2/gameui/portal2/vxboxlive.cpp \
    portal2/gameui/rungameengine.cpp \
    portal2/gameui/scriptobject.cpp \
    portal2/gameui/sys_utils.cpp \
    portal2/gameui/textentrybox.cpp \
    portal2/gameui/urlbutton.cpp \
    portal2/gameui/vcontrolslistpanel.cpp \
    portal2/gameui/vguisystemmoduleloader.cpp \
    portal2/hud_challenge_stats_panel.cpp \
    portal2/hud_coop_ping_indicator.cpp \
    portal2/hud_indicator.cpp \
    portal2/hud_multiplayerbasicinfo.cpp \
    portal2/hud_puzzlemaker_map_out_of_date.cpp \
    portal2/hud_puzzlemaker_saving.cpp \
    portal2/hud_taunt_earned.cpp \
    portal2/hud_viewfinder.cpp \
    portal2/hud_vs_score_panel.cpp \
    portal2/paint_hud_paint_ammo.cpp \
    portal2/polygonbutton.cpp \
    portal2/portal2_econ_ui.cpp \
    portal2/portal2_item_selection_panel.cpp \
    portal2/portal2_leaderboard.cpp \
    portal2/portal2_leaderboard_manager.cpp \
    portal2/portal2_playermodelpanel.cpp \
    portal2/portal2_store_preview_item.cpp \
    portal2/radialbutton.cpp \
    portal2/radialmenu.cpp \
    portal2/radialmenu_taunt.cpp \
    portal2/vgui/portalclientscoreboard.cpp \
    portal2/vgui/portal_leaderboard_graph_panel.cpp \
    portal2/vgui/splinegraphpanel.cpp \
    portal2/vgui/surveypanel.cpp \
    portal2/vgui/vgui_base_progress_screen.cpp \
    portal2/vgui/vgui_indicator_panel.cpp \
    portal2/vgui/vgui_level_placard.cpp \
    portal2/vgui/vgui_mp_credits_screen.cpp \
    portal2/vgui/vgui_mp_lobby_screen.cpp \
    portal2/vgui/vgui_mp_progress_screen.cpp \
    portal2/vgui/vgui_sp_progress_screen.cpp \
    prediction.cpp \
    proxyentity.cpp \
    proxyhealth.cpp \
    proxyplayer.cpp \
    proxypupil.cpp \
    ragdoll.cpp \
    recvproxy.cpp \
    rendertexture.cpp \
    replaycamera.cpp \
    screenspaceeffects.cpp \
    simple_keys.cpp \
    smoke_fog_overlay.cpp \
    spatialentitymgr.cpp \
    splinepatch.cpp \
    spritemodel.cpp \
    stdafx.cpp \
    subtitlepanel.cpp \
    texturescrollmaterialproxy.cpp \
    text_message.cpp \
    timematerialproxy.cpp \
    toggletextureproxy.cpp \
    toolframework_client.cpp \
    train.cpp \
    vgui_avatarimage.cpp \
    vgui_basepanel.cpp \
    vgui_bitmapbutton.cpp \
    vgui_bitmapimage.cpp \
    vgui_bitmappanel.cpp \
    vgui_centerstringpanel.cpp \
    vgui_consolepanel.cpp \
    vgui_debugoverlaypanel.cpp \
    vgui_fpspanel.cpp \
    vgui_game_viewport.cpp \
    vgui_grid.cpp \
    vgui_hudvideo.cpp \
    vgui_int.cpp \
    vgui_loadingdiscpanel.cpp \
    vgui_messagechars.cpp \
    vgui_movie_display.cpp \
    vgui_netgraphpanel.cpp \
    vgui_slideshow_display_screen.cpp \
    vgui_video.cpp \
    view.cpp \
    viewangleanim.cpp \
    viewconeimage.cpp \
    viewdebug.cpp \
    viewpostprocess.cpp \
    viewrender.cpp \
    view_beams.cpp \
    view_effects.cpp \
    view_scene.cpp \
    vscript_client.cpp \
    warp_overlay.cpp \
    waterlodmaterialproxy.cpp \
    weapons_resource.cpp \
    weapon_selection.cpp \
    worlddimsproxy.cpp \


LIBFILES = \
    ../../lib/public/linux32/tier1.a \
    ../../lib/public/linux32/interfaces.a \
    ../../lib/public/linux32/bitmap.a \
    ../../lib/public/linux32/bonesetup.a \
    ../../lib/public/linux32/choreoobjects.a \
    ../../lib/public/linux32/dmxloader.a \
    ../../lib/public/linux32/mathlib.a \
    ../../lib/public/linux32/matsys_controls.a \
    ../../lib/public/linux32/particles.a \
    ../../lib/public/linux32/raytrace.a \
    ../../lib/public/linux32/tier2.a \
    ../../lib/public/linux32/tier3.a \
    ../../lib/public/linux32/vgui_controls.a \
    ../../lib/public/linux32/videocfg.a \
    ../../lib/public/linux32/vtf.a \
    ../../lib/public/linux32/gcsdk.a \
    ../../lib/public/linux32/libprotobuf.a \
    ../../lib/linux32/release/libpng.a \
    ../../lib/linux32/release/libz.a \
    ../../lib/public/linux32/meshutils.a \
    ../../lib/common/linux32/jpeglib.a \
    ../../lib/public/linux32/vpklib.a \
    ../../lib/common/linux32/blobulator.a \
    ../../lib/common/linux32/puzzlemaker_lib.a \
    -L../../lib/public/linux32 -ltier0 \
    -L../../lib/public/linux32 -lvstdlib \
    -L../../lib/public/linux32 -lsteam_api \


LIBFILENAMES = \
    ../../lib/common/linux32/blobulator.a \
    ../../lib/common/linux32/jpeglib.a \
    ../../lib/common/linux32/puzzlemaker_lib.a \
    ../../lib/linux32/release/libpng.a \
    ../../lib/linux32/release/libz.a \
    ../../lib/public/linux32/bitmap.a \
    ../../lib/public/linux32/bonesetup.a \
    ../../lib/public/linux32/choreoobjects.a \
    ../../lib/public/linux32/dmxloader.a \
    ../../lib/public/linux32/gcsdk.a \
    ../../lib/public/linux32/interfaces.a \
    ../../lib/public/linux32/libprotobuf.a \
    ../../lib/public/linux32/libsteam_api.so \
    ../../lib/public/linux32/libtier0.so \
    ../../lib/public/linux32/libvstdlib.so \
    ../../lib/public/linux32/mathlib.a \
    ../../lib/public/linux32/matsys_controls.a \
    ../../lib/public/linux32/meshutils.a \
    ../../lib/public/linux32/particles.a \
    ../../lib/public/linux32/raytrace.a \
    ../../lib/public/linux32/tier1.a \
    ../../lib/public/linux32/tier2.a \
    ../../lib/public/linux32/tier3.a \
    ../../lib/public/linux32/vgui_controls.a \
    ../../lib/public/linux32/videocfg.a \
    ../../lib/public/linux32/vpklib.a \
    ../../lib/public/linux32/vtf.a \


# Include the base makefile now.
include $(SRCROOT)/devtools/makefile_base_posix.mak



OTHER_DEPENDENCIES = \
	../../game/client/portal2/generated_proto/steammessages.pb.cc \
	../../game/client/portal2/generated_proto/steammessages.pb.h \
	../../game/client/portal2/generated_proto/base_gcmessages.pb.cc \
	../../game/client/portal2/generated_proto/base_gcmessages.pb.h \
	$(OBJ_DIR)/vscript_client_nut.h


$(OBJ_DIR)/_other_deps.P : $(OTHER_DEPENDENCIES)
	$(GEN_OTHER_DEPS)

-include $(OBJ_DIR)/_other_deps.P



ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/blackbox_helper.P
endif

$(OBJ_DIR)/blackbox_helper.o : $(PWD)/../../common/blackbox_helper.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/CegClientWrapper.P
endif

$(OBJ_DIR)/CegClientWrapper.o : $(PWD)/../../common/CegClientWrapper.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/compiledcaptionswap.P
endif

$(OBJ_DIR)/compiledcaptionswap.o : $(PWD)/../../common/compiledcaptionswap.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/imageutils.P
endif

$(OBJ_DIR)/imageutils.o : $(PWD)/../../common/imageutils.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/language.P
endif

$(OBJ_DIR)/language.o : $(PWD)/../../common/language.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/randoverride.P
endif

$(OBJ_DIR)/randoverride.o : $(PWD)/../../common/randoverride.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_consumables.P
endif

$(OBJ_DIR)/econ_consumables.o : $(PWD)/../../game/client/econ/econ_consumables.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gc_clientsystem.P
endif

$(OBJ_DIR)/gc_clientsystem.o : $(PWD)/../../game/client/gc_clientsystem.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/base_gcmessages.pb.P
endif

$(OBJ_DIR)/base_gcmessages.pb.o : $(PWD)/../../game/client/portal2/generated_proto/base_gcmessages.pb.cc $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/steammessages.pb.P
endif

$(OBJ_DIR)/steammessages.pb.o : $(PWD)/../../game/client/portal2/generated_proto/steammessages.pb.cc $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/activitylist.P
endif

$(OBJ_DIR)/activitylist.o : $(PWD)/../../game/shared/activitylist.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/ammodef.P
endif

$(OBJ_DIR)/ammodef.o : $(PWD)/../../game/shared/ammodef.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/animation.P
endif

$(OBJ_DIR)/animation.o : $(PWD)/../../game/shared/animation.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/basecombatcharacter_shared.P
endif

$(OBJ_DIR)/basecombatcharacter_shared.o : $(PWD)/../../game/shared/basecombatcharacter_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/basecombatweapon_shared.P
endif

$(OBJ_DIR)/basecombatweapon_shared.o : $(PWD)/../../game/shared/basecombatweapon_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/baseentity_shared.P
endif

$(OBJ_DIR)/baseentity_shared.o : $(PWD)/../../game/shared/baseentity_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/basegrenade_shared.P
endif

$(OBJ_DIR)/basegrenade_shared.o : $(PWD)/../../game/shared/basegrenade_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/baseparticleentity.P
endif

$(OBJ_DIR)/baseparticleentity.o : $(PWD)/../../game/shared/baseparticleentity.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/baseplayer_shared.P
endif

$(OBJ_DIR)/baseplayer_shared.o : $(PWD)/../../game/shared/baseplayer_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/baseviewmodel_shared.P
endif

$(OBJ_DIR)/baseviewmodel_shared.o : $(PWD)/../../game/shared/baseviewmodel_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/base_gcmessages.P
endif

$(OBJ_DIR)/base_gcmessages.o : $(PWD)/../../game/shared/base_gcmessages.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/base_playeranimstate.P
endif

$(OBJ_DIR)/base_playeranimstate.o : $(PWD)/../../game/shared/base_playeranimstate.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/beam_shared.P
endif

$(OBJ_DIR)/beam_shared.o : $(PWD)/../../game/shared/beam_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cam_thirdperson.P
endif

$(OBJ_DIR)/cam_thirdperson.o : $(PWD)/../../game/shared/cam_thirdperson.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/collisionproperty.P
endif

$(OBJ_DIR)/collisionproperty.o : $(PWD)/../../game/shared/collisionproperty.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/death_pose.P
endif

$(OBJ_DIR)/death_pose.o : $(PWD)/../../game/shared/death_pose.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/debugoverlay_shared.P
endif

$(OBJ_DIR)/debugoverlay_shared.o : $(PWD)/../../game/shared/debugoverlay_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/decals.P
endif

$(OBJ_DIR)/decals.o : $(PWD)/../../game/shared/decals.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/attribute_manager.P
endif

$(OBJ_DIR)/attribute_manager.o : $(PWD)/../../game/shared/econ/attribute_manager.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_crafting_recipe.P
endif

$(OBJ_DIR)/econ_crafting_recipe.o : $(PWD)/../../game/shared/econ/econ_crafting_recipe.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_entity.P
endif

$(OBJ_DIR)/econ_entity.o : $(PWD)/../../game/shared/econ/econ_entity.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_entity_creation.P
endif

$(OBJ_DIR)/econ_entity_creation.o : $(PWD)/../../game/shared/econ/econ_entity_creation.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_gcmessages.P
endif

$(OBJ_DIR)/econ_gcmessages.o : $(PWD)/../../game/shared/econ/econ_gcmessages.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_holidays.P
endif

$(OBJ_DIR)/econ_holidays.o : $(PWD)/../../game/shared/econ/econ_holidays.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_item.P
endif

$(OBJ_DIR)/econ_item.o : $(PWD)/../../game/shared/econ/econ_item.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_item_constants.P
endif

$(OBJ_DIR)/econ_item_constants.o : $(PWD)/../../game/shared/econ/econ_item_constants.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_item_description.P
endif

$(OBJ_DIR)/econ_item_description.o : $(PWD)/../../game/shared/econ/econ_item_description.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_item_interface.P
endif

$(OBJ_DIR)/econ_item_interface.o : $(PWD)/../../game/shared/econ/econ_item_interface.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_item_inventory.P
endif

$(OBJ_DIR)/econ_item_inventory.o : $(PWD)/../../game/shared/econ/econ_item_inventory.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_item_preset.P
endif

$(OBJ_DIR)/econ_item_preset.o : $(PWD)/../../game/shared/econ/econ_item_preset.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_item_schema.P
endif

$(OBJ_DIR)/econ_item_schema.o : $(PWD)/../../game/shared/econ/econ_item_schema.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_item_system.P
endif

$(OBJ_DIR)/econ_item_system.o : $(PWD)/../../game/shared/econ/econ_item_system.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_item_tools.P
endif

$(OBJ_DIR)/econ_item_tools.o : $(PWD)/../../game/shared/econ/econ_item_tools.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_item_view.P
endif

$(OBJ_DIR)/econ_item_view.o : $(PWD)/../../game/shared/econ/econ_item_view.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_store.P
endif

$(OBJ_DIR)/econ_store.o : $(PWD)/../../game/shared/econ/econ_store.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_trading_session.P
endif

$(OBJ_DIR)/econ_trading_session.o : $(PWD)/../../game/shared/econ/econ_trading_session.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_wearable.P
endif

$(OBJ_DIR)/econ_wearable.o : $(PWD)/../../game/shared/econ/econ_wearable.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/item_selection_criteria.P
endif

$(OBJ_DIR)/item_selection_criteria.o : $(PWD)/../../game/shared/econ/item_selection_criteria.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/localization_provider.P
endif

$(OBJ_DIR)/localization_provider.o : $(PWD)/../../game/shared/econ/localization_provider.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/effect_dispatch_data.P
endif

$(OBJ_DIR)/effect_dispatch_data.o : $(PWD)/../../game/shared/effect_dispatch_data.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/ehandle.P
endif

$(OBJ_DIR)/ehandle.o : $(PWD)/../../game/shared/ehandle.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/entitylist_base.P
endif

$(OBJ_DIR)/entitylist_base.o : $(PWD)/../../game/shared/entitylist_base.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/entityparticletrail_shared.P
endif

$(OBJ_DIR)/entityparticletrail_shared.o : $(PWD)/../../game/shared/entityparticletrail_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/env_detail_controller.P
endif

$(OBJ_DIR)/env_detail_controller.o : $(PWD)/../../game/shared/env_detail_controller.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/env_wind_shared.P
endif

$(OBJ_DIR)/env_wind_shared.o : $(PWD)/../../game/shared/env_wind_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/eventlist.P
endif

$(OBJ_DIR)/eventlist.o : $(PWD)/../../game/shared/eventlist.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/func_ladder.P
endif

$(OBJ_DIR)/func_ladder.o : $(PWD)/../../game/shared/func_ladder.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gamemovement.P
endif

$(OBJ_DIR)/gamemovement.o : $(PWD)/../../game/shared/gamemovement.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gamerules.P
endif

$(OBJ_DIR)/gamerules.o : $(PWD)/../../game/shared/gamerules.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gamerules_register.P
endif

$(OBJ_DIR)/gamerules_register.o : $(PWD)/../../game/shared/gamerules_register.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gamestats.P
endif

$(OBJ_DIR)/gamestats.o : $(PWD)/../../game/shared/gamestats.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gamestringpool.P
endif

$(OBJ_DIR)/gamestringpool.o : $(PWD)/../../game/shared/gamestringpool.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gamevars_shared.P
endif

$(OBJ_DIR)/gamevars_shared.o : $(PWD)/../../game/shared/gamevars_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/game_timescale_shared.P
endif

$(OBJ_DIR)/game_timescale_shared.o : $(PWD)/../../game/shared/game_timescale_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gc_replicated_convars.P
endif

$(OBJ_DIR)/gc_replicated_convars.o : $(PWD)/../../game/shared/gc_replicated_convars.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gc_user.P
endif

$(OBJ_DIR)/gc_user.o : $(PWD)/../../game/shared/gc_user.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hintmessage.P
endif

$(OBJ_DIR)/hintmessage.o : $(PWD)/../../game/shared/hintmessage.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hintsystem.P
endif

$(OBJ_DIR)/hintsystem.o : $(PWD)/../../game/shared/hintsystem.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/basehlcombatweapon_shared.P
endif

$(OBJ_DIR)/basehlcombatweapon_shared.o : $(PWD)/../../game/shared/hl2/basehlcombatweapon_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/env_headcrabcanister_shared.P
endif

$(OBJ_DIR)/env_headcrabcanister_shared.o : $(PWD)/../../game/shared/hl2/env_headcrabcanister_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hl2_gamerules.P
endif

$(OBJ_DIR)/hl2_gamerules.o : $(PWD)/../../game/shared/hl2/hl2_gamerules.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hl_gamemovement.P
endif

$(OBJ_DIR)/hl_gamemovement.o : $(PWD)/../../game/shared/hl2/hl_gamemovement.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/igamesystem.P
endif

$(OBJ_DIR)/igamesystem.o : $(PWD)/../../game/shared/igamesystem.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mapentities_shared.P
endif

$(OBJ_DIR)/mapentities_shared.o : $(PWD)/../../game/shared/mapentities_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/movevars_shared.P
endif

$(OBJ_DIR)/movevars_shared.o : $(PWD)/../../game/shared/movevars_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mp_shareddefs.P
endif

$(OBJ_DIR)/mp_shareddefs.o : $(PWD)/../../game/shared/mp_shareddefs.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/multiplayer_animstate.P
endif

$(OBJ_DIR)/multiplayer_animstate.o : $(PWD)/../../game/shared/multiplayer/multiplayer_animstate.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/multiplay_gamerules.P
endif

$(OBJ_DIR)/multiplay_gamerules.o : $(PWD)/../../game/shared/multiplay_gamerules.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/obstacle_pushaway.P
endif

$(OBJ_DIR)/obstacle_pushaway.o : $(PWD)/../../game/shared/obstacle_pushaway.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particlesystemquery.P
endif

$(OBJ_DIR)/particlesystemquery.o : $(PWD)/../../game/shared/particlesystemquery.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particle_parse.P
endif

$(OBJ_DIR)/particle_parse.o : $(PWD)/../../game/shared/particle_parse.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particle_property.P
endif

$(OBJ_DIR)/particle_property.o : $(PWD)/../../game/shared/particle_property.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/physics_main_shared.P
endif

$(OBJ_DIR)/physics_main_shared.o : $(PWD)/../../game/shared/physics_main_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/physics_saverestore.P
endif

$(OBJ_DIR)/physics_saverestore.o : $(PWD)/../../game/shared/physics_saverestore.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/physics_shared.P
endif

$(OBJ_DIR)/physics_shared.o : $(PWD)/../../game/shared/physics_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/point_bonusmaps_accessor.P
endif

$(OBJ_DIR)/point_bonusmaps_accessor.o : $(PWD)/../../game/shared/point_bonusmaps_accessor.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/point_posecontroller.P
endif

$(OBJ_DIR)/point_posecontroller.o : $(PWD)/../../game/shared/point_posecontroller.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/baseprojectedentity_shared.P
endif

$(OBJ_DIR)/baseprojectedentity_shared.o : $(PWD)/../../game/shared/portal/baseprojectedentity_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/paint_blobs_shared.P
endif

$(OBJ_DIR)/paint_blobs_shared.o : $(PWD)/../../game/shared/portal/paint_blobs_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/paint_cleanser_manager.P
endif

$(OBJ_DIR)/paint_cleanser_manager.o : $(PWD)/../../game/shared/portal/paint_cleanser_manager.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/paint_color_manager.P
endif

$(OBJ_DIR)/paint_color_manager.o : $(PWD)/../../game/shared/portal/paint_color_manager.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/paint_power_info.P
endif

$(OBJ_DIR)/paint_power_info.o : $(PWD)/../../game/shared/portal/paint_power_info.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/paint_power_user_interface.P
endif

$(OBJ_DIR)/paint_power_user_interface.o : $(PWD)/../../game/shared/portal/paint_power_user_interface.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/paint_sprayer_shared.P
endif

$(OBJ_DIR)/paint_sprayer_shared.o : $(PWD)/../../game/shared/portal/paint_sprayer_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/paint_stream_manager.P
endif

$(OBJ_DIR)/paint_stream_manager.o : $(PWD)/../../game/shared/portal/paint_stream_manager.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/paint_stream_shared.P
endif

$(OBJ_DIR)/paint_stream_shared.o : $(PWD)/../../game/shared/portal/paint_stream_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portalsimulation.P
endif

$(OBJ_DIR)/portalsimulation.o : $(PWD)/../../game/shared/portal/portalsimulation.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_base2d_shared.P
endif

$(OBJ_DIR)/portal_base2d_shared.o : $(PWD)/../../game/shared/portal/portal_base2d_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_collideable_enumerator.P
endif

$(OBJ_DIR)/portal_collideable_enumerator.o : $(PWD)/../../game/shared/portal/portal_collideable_enumerator.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_gamemovement.P
endif

$(OBJ_DIR)/portal_gamemovement.o : $(PWD)/../../game/shared/portal/portal_gamemovement.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_gamerules.P
endif

$(OBJ_DIR)/portal_gamerules.o : $(PWD)/../../game/shared/portal/portal_gamerules.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_gamestats_shared.P
endif

$(OBJ_DIR)/portal_gamestats_shared.o : $(PWD)/../../game/shared/portal/portal_gamestats_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_mp_gamerules.P
endif

$(OBJ_DIR)/portal_mp_gamerules.o : $(PWD)/../../game/shared/portal/portal_mp_gamerules.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_placement.P
endif

$(OBJ_DIR)/portal_placement.o : $(PWD)/../../game/shared/portal/portal_placement.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_playeranimstate.P
endif

$(OBJ_DIR)/portal_playeranimstate.o : $(PWD)/../../game/shared/portal/portal_playeranimstate.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_player_shared.P
endif

$(OBJ_DIR)/portal_player_shared.o : $(PWD)/../../game/shared/portal/portal_player_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_shareddefs.P
endif

$(OBJ_DIR)/portal_shareddefs.o : $(PWD)/../../game/shared/portal/portal_shareddefs.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_usermessages.P
endif

$(OBJ_DIR)/portal_usermessages.o : $(PWD)/../../game/shared/portal/portal_usermessages.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_util_shared.P
endif

$(OBJ_DIR)/portal_util_shared.o : $(PWD)/../../game/shared/portal/portal_util_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_weapon_parse.P
endif

$(OBJ_DIR)/portal_weapon_parse.o : $(PWD)/../../game/shared/portal/portal_weapon_parse.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/projectedwallentity_shared.P
endif

$(OBJ_DIR)/projectedwallentity_shared.o : $(PWD)/../../game/shared/portal/projectedwallentity_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/prop_portal_shared.P
endif

$(OBJ_DIR)/prop_portal_shared.o : $(PWD)/../../game/shared/portal/prop_portal_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/staticcollisionpolyhedroncache.P
endif

$(OBJ_DIR)/staticcollisionpolyhedroncache.o : $(PWD)/../../game/shared/portal/staticcollisionpolyhedroncache.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/stick_partner.P
endif

$(OBJ_DIR)/stick_partner.o : $(PWD)/../../game/shared/portal/stick_partner.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/trigger_tractorbeam_shared.P
endif

$(OBJ_DIR)/trigger_tractorbeam_shared.o : $(PWD)/../../game/shared/portal/trigger_tractorbeam_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/weapon_paintgun_shared.P
endif

$(OBJ_DIR)/weapon_paintgun_shared.o : $(PWD)/../../game/shared/portal/weapon_paintgun_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/weapon_portalbase.P
endif

$(OBJ_DIR)/weapon_portalbase.o : $(PWD)/../../game/shared/portal/weapon_portalbase.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/weapon_portalbasecombatweapon.P
endif

$(OBJ_DIR)/weapon_portalbasecombatweapon.o : $(PWD)/../../game/shared/portal/weapon_portalbasecombatweapon.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/weapon_portalgun_shared.P
endif

$(OBJ_DIR)/weapon_portalgun_shared.o : $(PWD)/../../game/shared/portal/weapon_portalgun_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/damage_database.P
endif

$(OBJ_DIR)/damage_database.o : $(PWD)/../../game/shared/portal2/damage_database.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hitbox_damaged_entity_shared.P
endif

$(OBJ_DIR)/hitbox_damaged_entity_shared.o : $(PWD)/../../game/shared/portal2/hitbox_damaged_entity_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/material_index_data_ops_proxy.P
endif

$(OBJ_DIR)/material_index_data_ops_proxy.o : $(PWD)/../../game/shared/portal2/material_index_data_ops_proxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/paint_saverestore.P
endif

$(OBJ_DIR)/paint_saverestore.o : $(PWD)/../../game/shared/portal2/paint_saverestore.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/player_pickup.P
endif

$(OBJ_DIR)/player_pickup.o : $(PWD)/../../game/shared/portal2/player_pickup.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal2_item_inventory.P
endif

$(OBJ_DIR)/portal2_item_inventory.o : $(PWD)/../../game/shared/portal2/portal2_item_inventory.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal2_item_schema.P
endif

$(OBJ_DIR)/portal2_item_schema.o : $(PWD)/../../game/shared/portal2/portal2_item_schema.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal2_item_system.P
endif

$(OBJ_DIR)/portal2_item_system.o : $(PWD)/../../game/shared/portal2/portal2_item_system.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal2_leaderboard_bucketizer.P
endif

$(OBJ_DIR)/portal2_leaderboard_bucketizer.o : $(PWD)/../../game/shared/portal2/portal2_leaderboard_bucketizer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_grabcontroller_shared.P
endif

$(OBJ_DIR)/portal_grabcontroller_shared.o : $(PWD)/../../game/shared/portal2/portal_grabcontroller_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_pointpush_shared.P
endif

$(OBJ_DIR)/portal_pointpush_shared.o : $(PWD)/../../game/shared/portal2/portal_pointpush_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/trigger_catapult_shared.P
endif

$(OBJ_DIR)/trigger_catapult_shared.o : $(PWD)/../../game/shared/portal2/trigger_catapult_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/weapon_item_base_shared.P
endif

$(OBJ_DIR)/weapon_item_base_shared.o : $(PWD)/../../game/shared/portal2/weapon_item_base_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/weapon_promo_items_shared.P
endif

$(OBJ_DIR)/weapon_promo_items_shared.o : $(PWD)/../../game/shared/portal2/weapon_promo_items_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/precache_register.P
endif

$(OBJ_DIR)/precache_register.o : $(PWD)/../../game/shared/precache_register.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/predictableid.P
endif

$(OBJ_DIR)/predictableid.o : $(PWD)/../../game/shared/predictableid.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/predicted_viewmodel.P
endif

$(OBJ_DIR)/predicted_viewmodel.o : $(PWD)/../../game/shared/predicted_viewmodel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/predictioncopy.P
endif

$(OBJ_DIR)/predictioncopy.o : $(PWD)/../../game/shared/predictioncopy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/predictioncopy_helpers.P
endif

$(OBJ_DIR)/predictioncopy_helpers.o : $(PWD)/../../game/shared/predictioncopy_helpers.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/predictioncopy_test.P
endif

$(OBJ_DIR)/predictioncopy_test.o : $(PWD)/../../game/shared/predictioncopy_test.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/props_shared.P
endif

$(OBJ_DIR)/props_shared.o : $(PWD)/../../game/shared/props_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/ragdoll_shared.P
endif

$(OBJ_DIR)/ragdoll_shared.o : $(PWD)/../../game/shared/ragdoll_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/rope_helpers.P
endif

$(OBJ_DIR)/rope_helpers.o : $(PWD)/../../game/shared/rope_helpers.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/saverestore.P
endif

$(OBJ_DIR)/saverestore.o : $(PWD)/../../game/shared/saverestore.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sceneentity_shared.P
endif

$(OBJ_DIR)/sceneentity_shared.o : $(PWD)/../../game/shared/sceneentity_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/script_intro_shared.P
endif

$(OBJ_DIR)/script_intro_shared.o : $(PWD)/../../game/shared/script_intro_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sequence_transitioner.P
endif

$(OBJ_DIR)/sequence_transitioner.o : $(PWD)/../../game/shared/sequence_transitioner.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sharedfunctorutils.P
endif

$(OBJ_DIR)/sharedfunctorutils.o : $(PWD)/../../game/shared/sharedfunctorutils.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sheetsimulator.P
endif

$(OBJ_DIR)/sheetsimulator.o : $(PWD)/../../game/shared/sheetsimulator.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/simtimer.P
endif

$(OBJ_DIR)/simtimer.o : $(PWD)/../../game/shared/simtimer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/singleplay_gamerules.P
endif

$(OBJ_DIR)/singleplay_gamerules.o : $(PWD)/../../game/shared/singleplay_gamerules.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/soundemittersystem.P
endif

$(OBJ_DIR)/soundemittersystem.o : $(PWD)/../../game/shared/soundemittersystem.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/soundenvelope.P
endif

$(OBJ_DIR)/soundenvelope.o : $(PWD)/../../game/shared/soundenvelope.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sprite.P
endif

$(OBJ_DIR)/sprite.o : $(PWD)/../../game/shared/sprite.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/spritetrail.P
endif

$(OBJ_DIR)/spritetrail.o : $(PWD)/../../game/shared/spritetrail.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/steamworks_gamestats.P
endif

$(OBJ_DIR)/steamworks_gamestats.o : $(PWD)/../../game/shared/steamworks_gamestats.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/studio_shared.P
endif

$(OBJ_DIR)/studio_shared.o : $(PWD)/../../game/shared/studio_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/takedamageinfo.P
endif

$(OBJ_DIR)/takedamageinfo.o : $(PWD)/../../game/shared/takedamageinfo.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/teamplayroundbased_gamerules.P
endif

$(OBJ_DIR)/teamplayroundbased_gamerules.o : $(PWD)/../../game/shared/teamplayroundbased_gamerules.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/teamplay_gamerules.P
endif

$(OBJ_DIR)/teamplay_gamerules.o : $(PWD)/../../game/shared/teamplay_gamerules.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/test_ehandle.P
endif

$(OBJ_DIR)/test_ehandle.o : $(PWD)/../../game/shared/test_ehandle.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/ugc_file_info_manager.P
endif

$(OBJ_DIR)/ugc_file_info_manager.o : $(PWD)/../../game/shared/ugc_file_info_manager.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/ugc_request_manager.P
endif

$(OBJ_DIR)/ugc_request_manager.o : $(PWD)/../../game/shared/ugc_request_manager.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/ugc_utils.P
endif

$(OBJ_DIR)/ugc_utils.o : $(PWD)/../../game/shared/ugc_utils.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/ugc_workshop_manager.P
endif

$(OBJ_DIR)/ugc_workshop_manager.o : $(PWD)/../../game/shared/ugc_workshop_manager.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/usercmd.P
endif

$(OBJ_DIR)/usercmd.o : $(PWD)/../../game/shared/usercmd.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/usermessages.P
endif

$(OBJ_DIR)/usermessages.o : $(PWD)/../../game/shared/usermessages.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/util_shared.P
endif

$(OBJ_DIR)/util_shared.o : $(PWD)/../../game/shared/util_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vehicle_viewblend_shared.P
endif

$(OBJ_DIR)/vehicle_viewblend_shared.o : $(PWD)/../../game/shared/vehicle_viewblend_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/voice_banmgr.P
endif

$(OBJ_DIR)/voice_banmgr.o : $(PWD)/../../game/shared/voice_banmgr.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/voice_status.P
endif

$(OBJ_DIR)/voice_status.o : $(PWD)/../../game/shared/voice_status.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vscript_shared.P
endif

$(OBJ_DIR)/vscript_shared.o : $(PWD)/../../game/shared/vscript_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/weapon_parse.P
endif

$(OBJ_DIR)/weapon_parse.o : $(PWD)/../../game/shared/weapon_parse.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)
../../game/client/portal2/generated_proto/steammessages.pb.cc ../../game/client/portal2/generated_proto/steammessages.pb.h : $(SRCROOT)/gcsdk/steammessages.proto
	 @echo "Running Protocol Buffer Compiler on steammessages.proto...";mkdir -p $(OBJ_DIR) 2> /dev/null;mkdir ../../game/client/portal2/generated_proto 2> /dev/null;../../gcsdk/bin/linux/protoc --proto_path=../../thirdparty/protobuf-2.3.0/src --proto_path=$(SRCROOT)/gcsdk/ --proto_path=../../gcsdk --cpp_out=../../game/client/portal2/generated_proto $(SRCROOT)/gcsdk/steammessages.proto


ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/bone_accessor.P
endif

$(OBJ_DIR)/bone_accessor.o : $(PWD)/../../public/bone_accessor.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/client_class.P
endif

$(OBJ_DIR)/client_class.o : $(PWD)/../../public/client_class.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/closedcaptions.P
endif

$(OBJ_DIR)/closedcaptions.o : $(PWD)/../../public/closedcaptions.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/collisionutils.P
endif

$(OBJ_DIR)/collisionutils.o : $(PWD)/../../public/collisionutils.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/crtmemdebug.P
endif

$(OBJ_DIR)/crtmemdebug.o : $(PWD)/../../public/crtmemdebug.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/dt_recv.P
endif

$(OBJ_DIR)/dt_recv.o : $(PWD)/../../public/dt_recv.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/dt_utlvector_common.P
endif

$(OBJ_DIR)/dt_utlvector_common.o : $(PWD)/../../public/dt_utlvector_common.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/dt_utlvector_recv.P
endif

$(OBJ_DIR)/dt_utlvector_recv.o : $(PWD)/../../public/dt_utlvector_recv.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/filesystem_helpers.P
endif

$(OBJ_DIR)/filesystem_helpers.o : $(PWD)/../../public/filesystem_helpers.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/interpolatortypes.P
endif

$(OBJ_DIR)/interpolatortypes.o : $(PWD)/../../public/interpolatortypes.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/jigglebones.P
endif

$(OBJ_DIR)/jigglebones.o : $(PWD)/../../public/jigglebones.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/networkvar.P
endif

$(OBJ_DIR)/networkvar.o : $(PWD)/../../public/networkvar.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/phonemeconverter.P
endif

$(OBJ_DIR)/phonemeconverter.o : $(PWD)/../../public/phonemeconverter.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/posedebugger.P
endif

$(OBJ_DIR)/posedebugger.o : $(PWD)/../../public/posedebugger.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/rope_physics.P
endif

$(OBJ_DIR)/rope_physics.o : $(PWD)/../../public/rope_physics.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/scratchpad3d.P
endif

$(OBJ_DIR)/scratchpad3d.o : $(PWD)/../../public/scratchpad3d.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/scratchpadutils.P
endif

$(OBJ_DIR)/scratchpadutils.o : $(PWD)/../../public/scratchpadutils.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sentence.P
endif

$(OBJ_DIR)/sentence.o : $(PWD)/../../public/sentence.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/simple_physics.P
endif

$(OBJ_DIR)/simple_physics.o : $(PWD)/../../public/simple_physics.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/soundparametersinternal.P
endif

$(OBJ_DIR)/soundparametersinternal.o : $(PWD)/../../public/soundparametersinternal.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/stringregistry.P
endif

$(OBJ_DIR)/stringregistry.o : $(PWD)/../../public/stringregistry.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/studio.P
endif

$(OBJ_DIR)/studio.o : $(PWD)/../../public/studio.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/memoverride.P
endif

$(OBJ_DIR)/memoverride.o : $(PWD)/../../public/tier0/memoverride.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/interpolatedvar.P
endif

$(OBJ_DIR)/interpolatedvar.o : $(PWD)/../../public/tier1/interpolatedvar.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/bonelist.P
endif

$(OBJ_DIR)/bonelist.o : $(PWD)/../../public/tools/bonelist.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vallocator.P
endif

$(OBJ_DIR)/vallocator.o : $(PWD)/../../public/vallocator.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_controls.P
endif

$(OBJ_DIR)/vgui_controls.o : $(PWD)/../../public/vgui_controls/vgui_controls.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)
../../game/client/portal2/generated_proto/base_gcmessages.pb.cc ../../game/client/portal2/generated_proto/base_gcmessages.pb.h : $(SRCROOT)/game/shared/base_gcmessages.proto
	 @echo "Running Protocol Buffer Compiler on base_gcmessages.proto...";mkdir -p $(OBJ_DIR) 2> /dev/null;mkdir ../../game/client/portal2/generated_proto 2> /dev/null;../../gcsdk/bin/linux/protoc --proto_path=../../thirdparty/protobuf-2.3.0/src --proto_path=$(SRCROOT)/game/shared/ --proto_path=../../gcsdk --cpp_out=../../game/client/portal2/generated_proto $(SRCROOT)/game/shared/base_gcmessages.proto


ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/animatedentitytextureproxy.P
endif

$(OBJ_DIR)/animatedentitytextureproxy.o : $(PWD)/animatedentitytextureproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/animatedoffsettextureproxy.P
endif

$(OBJ_DIR)/animatedoffsettextureproxy.o : $(PWD)/animatedoffsettextureproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/animatedtextureproxy.P
endif

$(OBJ_DIR)/animatedtextureproxy.o : $(PWD)/animatedtextureproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/animatespecifictextureproxy.P
endif

$(OBJ_DIR)/animatespecifictextureproxy.o : $(PWD)/animatespecifictextureproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/baseanimatedtextureproxy.P
endif

$(OBJ_DIR)/baseanimatedtextureproxy.o : $(PWD)/baseanimatedtextureproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/baseclientrendertargets.P
endif

$(OBJ_DIR)/baseclientrendertargets.o : $(PWD)/baseclientrendertargets.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/beamdraw.P
endif

$(OBJ_DIR)/beamdraw.o : $(PWD)/beamdraw.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/bone_merge_cache.P
endif

$(OBJ_DIR)/bone_merge_cache.o : $(PWD)/bone_merge_cache.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/camomaterialproxy.P
endif

$(OBJ_DIR)/camomaterialproxy.o : $(PWD)/camomaterialproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cdll_bounded_cvars.P
endif

$(OBJ_DIR)/cdll_bounded_cvars.o : $(PWD)/cdll_bounded_cvars.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cdll_client_int.P
endif

$(OBJ_DIR)/cdll_client_int.o : $(PWD)/cdll_client_int.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cdll_util.P
endif

$(OBJ_DIR)/cdll_util.o : $(PWD)/cdll_util.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/classmap.P
endif

$(OBJ_DIR)/classmap.o : $(PWD)/classmap.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/clientalphaproperty.P
endif

$(OBJ_DIR)/clientalphaproperty.o : $(PWD)/clientalphaproperty.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cliententitylist.P
endif

$(OBJ_DIR)/cliententitylist.o : $(PWD)/cliententitylist.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/clientleafsystem.P
endif

$(OBJ_DIR)/clientleafsystem.o : $(PWD)/clientleafsystem.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/clientmode_shared.P
endif

$(OBJ_DIR)/clientmode_shared.o : $(PWD)/clientmode_shared.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/clientshadowmgr.P
endif

$(OBJ_DIR)/clientshadowmgr.o : $(PWD)/clientshadowmgr.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/clientsideeffects.P
endif

$(OBJ_DIR)/clientsideeffects.o : $(PWD)/clientsideeffects.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/clientsideeffects_test.P
endif

$(OBJ_DIR)/clientsideeffects_test.o : $(PWD)/clientsideeffects_test.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/clientsteamcontext.P
endif

$(OBJ_DIR)/clientsteamcontext.o : $(PWD)/clientsteamcontext.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/client_factorylist.P
endif

$(OBJ_DIR)/client_factorylist.o : $(PWD)/client_factorylist.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/client_thinklist.P
endif

$(OBJ_DIR)/client_thinklist.o : $(PWD)/client_thinklist.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cl_mat_stub.P
endif

$(OBJ_DIR)/cl_mat_stub.o : $(PWD)/cl_mat_stub.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/colorcorrectionmgr.P
endif

$(OBJ_DIR)/colorcorrectionmgr.o : $(PWD)/colorcorrectionmgr.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/commentary_modelviewer.P
endif

$(OBJ_DIR)/commentary_modelviewer.o : $(PWD)/commentary_modelviewer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/convarproxy.P
endif

$(OBJ_DIR)/convarproxy.o : $(PWD)/convarproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cycleproxy.P
endif

$(OBJ_DIR)/cycleproxy.o : $(PWD)/cycleproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_ai_basehumanoid.P
endif

$(OBJ_DIR)/c_ai_basehumanoid.o : $(PWD)/c_ai_basehumanoid.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_ai_basenpc.P
endif

$(OBJ_DIR)/c_ai_basenpc.o : $(PWD)/c_ai_basenpc.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_baseanimating.P
endif

$(OBJ_DIR)/c_baseanimating.o : $(PWD)/c_baseanimating.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_baseanimatingoverlay.P
endif

$(OBJ_DIR)/c_baseanimatingoverlay.o : $(PWD)/c_baseanimatingoverlay.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_basecombatcharacter.P
endif

$(OBJ_DIR)/c_basecombatcharacter.o : $(PWD)/c_basecombatcharacter.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_basecombatweapon.P
endif

$(OBJ_DIR)/c_basecombatweapon.o : $(PWD)/c_basecombatweapon.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_basedoor.P
endif

$(OBJ_DIR)/c_basedoor.o : $(PWD)/c_basedoor.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_baseentity.P
endif

$(OBJ_DIR)/c_baseentity.o : $(PWD)/c_baseentity.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_baseflex.P
endif

$(OBJ_DIR)/c_baseflex.o : $(PWD)/c_baseflex.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_baselesson.P
endif

$(OBJ_DIR)/c_baselesson.o : $(PWD)/c_baselesson.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_baseplayer.P
endif

$(OBJ_DIR)/c_baseplayer.o : $(PWD)/c_baseplayer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_basetempentity.P
endif

$(OBJ_DIR)/c_basetempentity.o : $(PWD)/c_basetempentity.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_basetoggle.P
endif

$(OBJ_DIR)/c_basetoggle.o : $(PWD)/c_basetoggle.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_baseviewmodel.P
endif

$(OBJ_DIR)/c_baseviewmodel.o : $(PWD)/c_baseviewmodel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_beamspotlight.P
endif

$(OBJ_DIR)/c_beamspotlight.o : $(PWD)/c_beamspotlight.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_breakableprop.P
endif

$(OBJ_DIR)/c_breakableprop.o : $(PWD)/c_breakableprop.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_colorcorrection.P
endif

$(OBJ_DIR)/c_colorcorrection.o : $(PWD)/c_colorcorrection.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_colorcorrectionvolume.P
endif

$(OBJ_DIR)/c_colorcorrectionvolume.o : $(PWD)/c_colorcorrectionvolume.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_combatweaponworldclone.P
endif

$(OBJ_DIR)/c_combatweaponworldclone.o : $(PWD)/c_combatweaponworldclone.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_dynamiclight.P
endif

$(OBJ_DIR)/c_dynamiclight.o : $(PWD)/c_dynamiclight.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_effects.P
endif

$(OBJ_DIR)/c_effects.o : $(PWD)/c_effects.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_entitydissolve.P
endif

$(OBJ_DIR)/c_entitydissolve.o : $(PWD)/c_entitydissolve.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_entityflame.P
endif

$(OBJ_DIR)/c_entityflame.o : $(PWD)/c_entityflame.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_entityfreezing.P
endif

$(OBJ_DIR)/c_entityfreezing.o : $(PWD)/c_entityfreezing.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_entityparticletrail.P
endif

$(OBJ_DIR)/c_entityparticletrail.o : $(PWD)/c_entityparticletrail.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_env_ambient_light.P
endif

$(OBJ_DIR)/c_env_ambient_light.o : $(PWD)/c_env_ambient_light.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_env_dof_controller.P
endif

$(OBJ_DIR)/c_env_dof_controller.o : $(PWD)/c_env_dof_controller.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_env_fog_controller.P
endif

$(OBJ_DIR)/c_env_fog_controller.o : $(PWD)/c_env_fog_controller.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_env_particlescript.P
endif

$(OBJ_DIR)/c_env_particlescript.o : $(PWD)/c_env_particlescript.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_env_projectedtexture.P
endif

$(OBJ_DIR)/c_env_projectedtexture.o : $(PWD)/c_env_projectedtexture.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_env_screenoverlay.P
endif

$(OBJ_DIR)/c_env_screenoverlay.o : $(PWD)/c_env_screenoverlay.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_env_tonemap_controller.P
endif

$(OBJ_DIR)/c_env_tonemap_controller.o : $(PWD)/c_env_tonemap_controller.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_fire_smoke.P
endif

$(OBJ_DIR)/c_fire_smoke.o : $(PWD)/c_fire_smoke.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_fish.P
endif

$(OBJ_DIR)/c_fish.o : $(PWD)/c_fish.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_areaportalwindow.P
endif

$(OBJ_DIR)/c_func_areaportalwindow.o : $(PWD)/c_func_areaportalwindow.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_breakablesurf.P
endif

$(OBJ_DIR)/c_func_breakablesurf.o : $(PWD)/c_func_breakablesurf.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_brush.P
endif

$(OBJ_DIR)/c_func_brush.o : $(PWD)/c_func_brush.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_conveyor.P
endif

$(OBJ_DIR)/c_func_conveyor.o : $(PWD)/c_func_conveyor.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_dust.P
endif

$(OBJ_DIR)/c_func_dust.o : $(PWD)/c_func_dust.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_lod.P
endif

$(OBJ_DIR)/c_func_lod.o : $(PWD)/c_func_lod.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_movelinear.P
endif

$(OBJ_DIR)/c_func_movelinear.o : $(PWD)/c_func_movelinear.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_occluder.P
endif

$(OBJ_DIR)/c_func_occluder.o : $(PWD)/c_func_occluder.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_reflective_glass.P
endif

$(OBJ_DIR)/c_func_reflective_glass.o : $(PWD)/c_func_reflective_glass.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_rotating.P
endif

$(OBJ_DIR)/c_func_rotating.o : $(PWD)/c_func_rotating.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_smokevolume.P
endif

$(OBJ_DIR)/c_func_smokevolume.o : $(PWD)/c_func_smokevolume.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_tracktrain.P
endif

$(OBJ_DIR)/c_func_tracktrain.o : $(PWD)/c_func_tracktrain.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_gameinstructor.P
endif

$(OBJ_DIR)/c_gameinstructor.o : $(PWD)/c_gameinstructor.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_gib.P
endif

$(OBJ_DIR)/c_gib.o : $(PWD)/c_gib.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_hairball.P
endif

$(OBJ_DIR)/c_hairball.o : $(PWD)/c_hairball.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_impact_effects.P
endif

$(OBJ_DIR)/c_impact_effects.o : $(PWD)/c_impact_effects.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_info_overlay_accessor.P
endif

$(OBJ_DIR)/c_info_overlay_accessor.o : $(PWD)/c_info_overlay_accessor.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_keyvalue_saver.P
endif

$(OBJ_DIR)/c_keyvalue_saver.o : $(PWD)/c_keyvalue_saver.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_lightglow.P
endif

$(OBJ_DIR)/c_lightglow.o : $(PWD)/c_lightglow.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_materialmodifycontrol.P
endif

$(OBJ_DIR)/c_materialmodifycontrol.o : $(PWD)/c_materialmodifycontrol.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_movie_display.P
endif

$(OBJ_DIR)/c_movie_display.o : $(PWD)/c_movie_display.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_movie_explosion.P
endif

$(OBJ_DIR)/c_movie_explosion.o : $(PWD)/c_movie_explosion.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_particle_fire.P
endif

$(OBJ_DIR)/c_particle_fire.o : $(PWD)/c_particle_fire.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_particle_smokegrenade.P
endif

$(OBJ_DIR)/c_particle_smokegrenade.o : $(PWD)/c_particle_smokegrenade.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_particle_system.P
endif

$(OBJ_DIR)/c_particle_system.o : $(PWD)/c_particle_system.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_physbox.P
endif

$(OBJ_DIR)/c_physbox.o : $(PWD)/c_physbox.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_physicsprop.P
endif

$(OBJ_DIR)/c_physicsprop.o : $(PWD)/c_physicsprop.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_physics_prop_statue.P
endif

$(OBJ_DIR)/c_physics_prop_statue.o : $(PWD)/c_physics_prop_statue.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_physmagnet.P
endif

$(OBJ_DIR)/c_physmagnet.o : $(PWD)/c_physmagnet.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_pixel_visibility.P
endif

$(OBJ_DIR)/c_pixel_visibility.o : $(PWD)/c_pixel_visibility.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_plasma.P
endif

$(OBJ_DIR)/c_plasma.o : $(PWD)/c_plasma.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_playerresource.P
endif

$(OBJ_DIR)/c_playerresource.o : $(PWD)/c_playerresource.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_point_camera.P
endif

$(OBJ_DIR)/c_point_camera.o : $(PWD)/c_point_camera.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_point_commentary_node.P
endif

$(OBJ_DIR)/c_point_commentary_node.o : $(PWD)/c_point_commentary_node.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_postprocesscontroller.P
endif

$(OBJ_DIR)/c_postprocesscontroller.o : $(PWD)/c_postprocesscontroller.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_props.P
endif

$(OBJ_DIR)/c_props.o : $(PWD)/c_props.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_prop_hallucination.P
endif

$(OBJ_DIR)/c_prop_hallucination.o : $(PWD)/c_prop_hallucination.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_prop_vehicle.P
endif

$(OBJ_DIR)/c_prop_vehicle.o : $(PWD)/c_prop_vehicle.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_ragdoll_manager.P
endif

$(OBJ_DIR)/c_ragdoll_manager.o : $(PWD)/c_ragdoll_manager.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_recipientfilter.P
endif

$(OBJ_DIR)/c_recipientfilter.o : $(PWD)/c_recipientfilter.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_rope.P
endif

$(OBJ_DIR)/c_rope.o : $(PWD)/c_rope.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_rumble.P
endif

$(OBJ_DIR)/c_rumble.o : $(PWD)/c_rumble.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_sceneentity.P
endif

$(OBJ_DIR)/c_sceneentity.o : $(PWD)/c_sceneentity.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_shadowcontrol.P
endif

$(OBJ_DIR)/c_shadowcontrol.o : $(PWD)/c_shadowcontrol.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_slideshow_display.P
endif

$(OBJ_DIR)/c_slideshow_display.o : $(PWD)/c_slideshow_display.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_smokestack.P
endif

$(OBJ_DIR)/c_smokestack.o : $(PWD)/c_smokestack.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_smoke_trail.P
endif

$(OBJ_DIR)/c_smoke_trail.o : $(PWD)/c_smoke_trail.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_soundscape.P
endif

$(OBJ_DIR)/c_soundscape.o : $(PWD)/c_soundscape.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_spatialentity.P
endif

$(OBJ_DIR)/c_spatialentity.o : $(PWD)/c_spatialentity.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_spotlight_end.P
endif

$(OBJ_DIR)/c_spotlight_end.o : $(PWD)/c_spotlight_end.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_sprite.P
endif

$(OBJ_DIR)/c_sprite.o : $(PWD)/c_sprite.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_sprite_perfmonitor.P
endif

$(OBJ_DIR)/c_sprite_perfmonitor.o : $(PWD)/c_sprite_perfmonitor.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_steamjet.P
endif

$(OBJ_DIR)/c_steamjet.o : $(PWD)/c_steamjet.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_stickybolt.P
endif

$(OBJ_DIR)/c_stickybolt.o : $(PWD)/c_stickybolt.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_sun.P
endif

$(OBJ_DIR)/c_sun.o : $(PWD)/c_sun.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_sunlightshadowcontrol.P
endif

$(OBJ_DIR)/c_sunlightshadowcontrol.o : $(PWD)/c_sunlightshadowcontrol.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_surfacerender.P
endif

$(OBJ_DIR)/c_surfacerender.o : $(PWD)/c_surfacerender.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te.P
endif

$(OBJ_DIR)/c_te.o : $(PWD)/c_te.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_team.P
endif

$(OBJ_DIR)/c_team.o : $(PWD)/c_team.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_team_objectiveresource.P
endif

$(OBJ_DIR)/c_team_objectiveresource.o : $(PWD)/c_team_objectiveresource.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_tesla.P
endif

$(OBJ_DIR)/c_tesla.o : $(PWD)/c_tesla.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_testtraceline.P
endif

$(OBJ_DIR)/c_testtraceline.o : $(PWD)/c_testtraceline.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_test_proxytoggle.P
endif

$(OBJ_DIR)/c_test_proxytoggle.o : $(PWD)/c_test_proxytoggle.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_armorricochet.P
endif

$(OBJ_DIR)/c_te_armorricochet.o : $(PWD)/c_te_armorricochet.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_basebeam.P
endif

$(OBJ_DIR)/c_te_basebeam.o : $(PWD)/c_te_basebeam.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_beamentpoint.P
endif

$(OBJ_DIR)/c_te_beamentpoint.o : $(PWD)/c_te_beamentpoint.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_beaments.P
endif

$(OBJ_DIR)/c_te_beaments.o : $(PWD)/c_te_beaments.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_beamfollow.P
endif

$(OBJ_DIR)/c_te_beamfollow.o : $(PWD)/c_te_beamfollow.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_beamlaser.P
endif

$(OBJ_DIR)/c_te_beamlaser.o : $(PWD)/c_te_beamlaser.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_beampoints.P
endif

$(OBJ_DIR)/c_te_beampoints.o : $(PWD)/c_te_beampoints.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_beamring.P
endif

$(OBJ_DIR)/c_te_beamring.o : $(PWD)/c_te_beamring.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_beamringpoint.P
endif

$(OBJ_DIR)/c_te_beamringpoint.o : $(PWD)/c_te_beamringpoint.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_beamspline.P
endif

$(OBJ_DIR)/c_te_beamspline.o : $(PWD)/c_te_beamspline.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_bloodsprite.P
endif

$(OBJ_DIR)/c_te_bloodsprite.o : $(PWD)/c_te_bloodsprite.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_bloodstream.P
endif

$(OBJ_DIR)/c_te_bloodstream.o : $(PWD)/c_te_bloodstream.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_breakmodel.P
endif

$(OBJ_DIR)/c_te_breakmodel.o : $(PWD)/c_te_breakmodel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_bspdecal.P
endif

$(OBJ_DIR)/c_te_bspdecal.o : $(PWD)/c_te_bspdecal.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_bubbles.P
endif

$(OBJ_DIR)/c_te_bubbles.o : $(PWD)/c_te_bubbles.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_bubbletrail.P
endif

$(OBJ_DIR)/c_te_bubbletrail.o : $(PWD)/c_te_bubbletrail.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_clientprojectile.P
endif

$(OBJ_DIR)/c_te_clientprojectile.o : $(PWD)/c_te_clientprojectile.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_decal.P
endif

$(OBJ_DIR)/c_te_decal.o : $(PWD)/c_te_decal.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_dynamiclight.P
endif

$(OBJ_DIR)/c_te_dynamiclight.o : $(PWD)/c_te_dynamiclight.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_effect_dispatch.P
endif

$(OBJ_DIR)/c_te_effect_dispatch.o : $(PWD)/c_te_effect_dispatch.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_energysplash.P
endif

$(OBJ_DIR)/c_te_energysplash.o : $(PWD)/c_te_energysplash.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_explosion.P
endif

$(OBJ_DIR)/c_te_explosion.o : $(PWD)/c_te_explosion.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_fizz.P
endif

$(OBJ_DIR)/c_te_fizz.o : $(PWD)/c_te_fizz.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_footprint.P
endif

$(OBJ_DIR)/c_te_footprint.o : $(PWD)/c_te_footprint.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_glassshatter.P
endif

$(OBJ_DIR)/c_te_glassshatter.o : $(PWD)/c_te_glassshatter.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_glowsprite.P
endif

$(OBJ_DIR)/c_te_glowsprite.o : $(PWD)/c_te_glowsprite.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_impact.P
endif

$(OBJ_DIR)/c_te_impact.o : $(PWD)/c_te_impact.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_killplayerattachments.P
endif

$(OBJ_DIR)/c_te_killplayerattachments.o : $(PWD)/c_te_killplayerattachments.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_largefunnel.P
endif

$(OBJ_DIR)/c_te_largefunnel.o : $(PWD)/c_te_largefunnel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_legacytempents.P
endif

$(OBJ_DIR)/c_te_legacytempents.o : $(PWD)/c_te_legacytempents.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_muzzleflash.P
endif

$(OBJ_DIR)/c_te_muzzleflash.o : $(PWD)/c_te_muzzleflash.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_particlesystem.P
endif

$(OBJ_DIR)/c_te_particlesystem.o : $(PWD)/c_te_particlesystem.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_physicsprop.P
endif

$(OBJ_DIR)/c_te_physicsprop.o : $(PWD)/c_te_physicsprop.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_playerdecal.P
endif

$(OBJ_DIR)/c_te_playerdecal.o : $(PWD)/c_te_playerdecal.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_projecteddecal.P
endif

$(OBJ_DIR)/c_te_projecteddecal.o : $(PWD)/c_te_projecteddecal.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_showline.P
endif

$(OBJ_DIR)/c_te_showline.o : $(PWD)/c_te_showline.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_smoke.P
endif

$(OBJ_DIR)/c_te_smoke.o : $(PWD)/c_te_smoke.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_sparks.P
endif

$(OBJ_DIR)/c_te_sparks.o : $(PWD)/c_te_sparks.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_sprite.P
endif

$(OBJ_DIR)/c_te_sprite.o : $(PWD)/c_te_sprite.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_spritespray.P
endif

$(OBJ_DIR)/c_te_spritespray.o : $(PWD)/c_te_spritespray.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_te_worlddecal.P
endif

$(OBJ_DIR)/c_te_worlddecal.o : $(PWD)/c_te_worlddecal.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_tracer.P
endif

$(OBJ_DIR)/c_tracer.o : $(PWD)/c_tracer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_triggers.P
endif

$(OBJ_DIR)/c_triggers.o : $(PWD)/c_triggers.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_user_message_register.P
endif

$(OBJ_DIR)/c_user_message_register.o : $(PWD)/c_user_message_register.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_vehicle_choreo_generic.P
endif

$(OBJ_DIR)/c_vehicle_choreo_generic.o : $(PWD)/c_vehicle_choreo_generic.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_vehicle_jeep.P
endif

$(OBJ_DIR)/c_vehicle_jeep.o : $(PWD)/c_vehicle_jeep.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_vguiscreen.P
endif

$(OBJ_DIR)/c_vguiscreen.o : $(PWD)/c_vguiscreen.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_waterlodcontrol.P
endif

$(OBJ_DIR)/c_waterlodcontrol.o : $(PWD)/c_waterlodcontrol.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_world.P
endif

$(OBJ_DIR)/c_world.o : $(PWD)/c_world.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/detailobjectsystem.P
endif

$(OBJ_DIR)/detailobjectsystem.o : $(PWD)/detailobjectsystem.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/dummyproxy.P
endif

$(OBJ_DIR)/dummyproxy.o : $(PWD)/dummyproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/backpack_panel.P
endif

$(OBJ_DIR)/backpack_panel.o : $(PWD)/econ/backpack_panel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/base_loadout_panel.P
endif

$(OBJ_DIR)/base_loadout_panel.o : $(PWD)/econ/base_loadout_panel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/confirm_delete_dialog.P
endif

$(OBJ_DIR)/confirm_delete_dialog.o : $(PWD)/econ/confirm_delete_dialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/confirm_dialog.P
endif

$(OBJ_DIR)/confirm_dialog.o : $(PWD)/econ/confirm_dialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/econ_controls.P
endif

$(OBJ_DIR)/econ_controls.o : $(PWD)/econ/econ_controls.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/item_confirm_delete_dialog.P
endif

$(OBJ_DIR)/item_confirm_delete_dialog.o : $(PWD)/econ/item_confirm_delete_dialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/item_model_panel.P
endif

$(OBJ_DIR)/item_model_panel.o : $(PWD)/econ/item_model_panel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/item_pickup_panel.P
endif

$(OBJ_DIR)/item_pickup_panel.o : $(PWD)/econ/item_pickup_panel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/item_style_select_dialog.P
endif

$(OBJ_DIR)/item_style_select_dialog.o : $(PWD)/econ/item_style_select_dialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/store_page.P
endif

$(OBJ_DIR)/store_page.o : $(PWD)/econ/store/store_page.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/store_page_new.P
endif

$(OBJ_DIR)/store_page_new.o : $(PWD)/econ/store/store_page_new.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/store_panel.P
endif

$(OBJ_DIR)/store_panel.o : $(PWD)/econ/store/store_panel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/store_preview_item.P
endif

$(OBJ_DIR)/store_preview_item.o : $(PWD)/econ/store/store_preview_item.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/store_viewcart.P
endif

$(OBJ_DIR)/store_viewcart.o : $(PWD)/econ/store/store_viewcart.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/collection_tool_ui.P
endif

$(OBJ_DIR)/collection_tool_ui.o : $(PWD)/econ/tool_items/collection_tool_ui.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/custom_texture_cache.P
endif

$(OBJ_DIR)/custom_texture_cache.o : $(PWD)/econ/tool_items/custom_texture_cache.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/custom_texture_tool.P
endif

$(OBJ_DIR)/custom_texture_tool.o : $(PWD)/econ/tool_items/custom_texture_tool.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/decoder_ring_tool.P
endif

$(OBJ_DIR)/decoder_ring_tool.o : $(PWD)/econ/tool_items/decoder_ring_tool.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gift_wrap_tool.P
endif

$(OBJ_DIR)/gift_wrap_tool.o : $(PWD)/econ/tool_items/gift_wrap_tool.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/paint_can_tool.P
endif

$(OBJ_DIR)/paint_can_tool.o : $(PWD)/econ/tool_items/paint_can_tool.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/rename_tool_ui.P
endif

$(OBJ_DIR)/rename_tool_ui.o : $(PWD)/econ/tool_items/rename_tool_ui.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/tool_items.P
endif

$(OBJ_DIR)/tool_items.o : $(PWD)/econ/tool_items/tool_items.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/effectsclient.P
endif

$(OBJ_DIR)/effectsclient.o : $(PWD)/effectsclient.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/entityoriginmaterialproxy.P
endif

$(OBJ_DIR)/entityoriginmaterialproxy.o : $(PWD)/entityoriginmaterialproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/entity_client_tools.P
endif

$(OBJ_DIR)/entity_client_tools.o : $(PWD)/entity_client_tools.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/flesh_internal_material_proxy.P
endif

$(OBJ_DIR)/flesh_internal_material_proxy.o : $(PWD)/episodic/flesh_internal_material_proxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/flashlighteffect.P
endif

$(OBJ_DIR)/flashlighteffect.o : $(PWD)/flashlighteffect.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/foundryhelpers_client.P
endif

$(OBJ_DIR)/foundryhelpers_client.o : $(PWD)/foundryhelpers_client.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/functionproxy.P
endif

$(OBJ_DIR)/functionproxy.o : $(PWD)/functionproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx.P
endif

$(OBJ_DIR)/fx.o : $(PWD)/fx.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_blood.P
endif

$(OBJ_DIR)/fx_blood.o : $(PWD)/fx_blood.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_cube.P
endif

$(OBJ_DIR)/fx_cube.o : $(PWD)/fx_cube.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_discreetline.P
endif

$(OBJ_DIR)/fx_discreetline.o : $(PWD)/fx_discreetline.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_envelope.P
endif

$(OBJ_DIR)/fx_envelope.o : $(PWD)/fx_envelope.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_explosion.P
endif

$(OBJ_DIR)/fx_explosion.o : $(PWD)/fx_explosion.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_fleck.P
endif

$(OBJ_DIR)/fx_fleck.o : $(PWD)/fx_fleck.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_impact.P
endif

$(OBJ_DIR)/fx_impact.o : $(PWD)/fx_impact.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_interpvalue.P
endif

$(OBJ_DIR)/fx_interpvalue.o : $(PWD)/fx_interpvalue.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_line.P
endif

$(OBJ_DIR)/fx_line.o : $(PWD)/fx_line.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_quad.P
endif

$(OBJ_DIR)/fx_quad.o : $(PWD)/fx_quad.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_shelleject.P
endif

$(OBJ_DIR)/fx_shelleject.o : $(PWD)/fx_shelleject.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_sparks.P
endif

$(OBJ_DIR)/fx_sparks.o : $(PWD)/fx_sparks.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_staticline.P
endif

$(OBJ_DIR)/fx_staticline.o : $(PWD)/fx_staticline.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_tracer.P
endif

$(OBJ_DIR)/fx_tracer.o : $(PWD)/fx_tracer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_trail.P
endif

$(OBJ_DIR)/fx_trail.o : $(PWD)/fx_trail.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_water.P
endif

$(OBJ_DIR)/fx_water.o : $(PWD)/fx_water.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gametrace_client.P
endif

$(OBJ_DIR)/gametrace_client.o : $(PWD)/gametrace_client.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/basemodel_panel.P
endif

$(OBJ_DIR)/basemodel_panel.o : $(PWD)/game_controls/basemodel_panel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/baseviewport.P
endif

$(OBJ_DIR)/baseviewport.o : $(PWD)/game_controls/baseviewport.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/clientscoreboarddialog.P
endif

$(OBJ_DIR)/clientscoreboarddialog.o : $(PWD)/game_controls/clientscoreboarddialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/commandmenu.P
endif

$(OBJ_DIR)/commandmenu.o : $(PWD)/game_controls/commandmenu.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/iconpanel.P
endif

$(OBJ_DIR)/iconpanel.o : $(PWD)/game_controls/iconpanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/intromenu.P
endif

$(OBJ_DIR)/intromenu.o : $(PWD)/game_controls/intromenu.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mapoverview.P
endif

$(OBJ_DIR)/mapoverview.o : $(PWD)/game_controls/mapoverview.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/navigationpanel.P
endif

$(OBJ_DIR)/navigationpanel.o : $(PWD)/game_controls/navigationpanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/navprogress.P
endif

$(OBJ_DIR)/navprogress.o : $(PWD)/game_controls/navprogress.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/spectatorgui.P
endif

$(OBJ_DIR)/spectatorgui.o : $(PWD)/game_controls/spectatorgui.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/teammenu.P
endif

$(OBJ_DIR)/teammenu.o : $(PWD)/game_controls/teammenu.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vguitextwindow.P
endif

$(OBJ_DIR)/vguitextwindow.o : $(PWD)/game_controls/vguitextwindow.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/glow_outline_effect.P
endif

$(OBJ_DIR)/glow_outline_effect.o : $(PWD)/glow_outline_effect.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/glow_overlay.P
endif

$(OBJ_DIR)/glow_overlay.o : $(PWD)/glow_overlay.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/history_resource.P
endif

$(OBJ_DIR)/history_resource.o : $(PWD)/history_resource.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_antlion_dust.P
endif

$(OBJ_DIR)/c_antlion_dust.o : $(PWD)/hl2/c_antlion_dust.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_ar2_explosion.P
endif

$(OBJ_DIR)/c_ar2_explosion.o : $(PWD)/hl2/c_ar2_explosion.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_barney.P
endif

$(OBJ_DIR)/c_barney.o : $(PWD)/hl2/c_barney.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_basehlcombatweapon.P
endif

$(OBJ_DIR)/c_basehlcombatweapon.o : $(PWD)/hl2/c_basehlcombatweapon.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_basehlplayer.P
endif

$(OBJ_DIR)/c_basehlplayer.o : $(PWD)/hl2/c_basehlplayer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_citadel_effects.P
endif

$(OBJ_DIR)/c_citadel_effects.o : $(PWD)/hl2/c_citadel_effects.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_corpse.P
endif

$(OBJ_DIR)/c_corpse.o : $(PWD)/hl2/c_corpse.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_monitor.P
endif

$(OBJ_DIR)/c_func_monitor.o : $(PWD)/hl2/c_func_monitor.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_tankmortar.P
endif

$(OBJ_DIR)/c_func_tankmortar.o : $(PWD)/hl2/c_func_tankmortar.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_hl2_playerlocaldata.P
endif

$(OBJ_DIR)/c_hl2_playerlocaldata.o : $(PWD)/hl2/c_hl2_playerlocaldata.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_info_teleporter_countdown.P
endif

$(OBJ_DIR)/c_info_teleporter_countdown.o : $(PWD)/hl2/c_info_teleporter_countdown.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_plasma_beam_node.P
endif

$(OBJ_DIR)/c_plasma_beam_node.o : $(PWD)/hl2/c_plasma_beam_node.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_prop_combine_ball.P
endif

$(OBJ_DIR)/c_prop_combine_ball.o : $(PWD)/hl2/c_prop_combine_ball.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_script_intro.P
endif

$(OBJ_DIR)/c_script_intro.o : $(PWD)/hl2/c_script_intro.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_waterbullet.P
endif

$(OBJ_DIR)/c_waterbullet.o : $(PWD)/hl2/c_waterbullet.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_weapon_stunstick.P
endif

$(OBJ_DIR)/c_weapon_stunstick.o : $(PWD)/hl2/c_weapon_stunstick.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_bugbait.P
endif

$(OBJ_DIR)/fx_bugbait.o : $(PWD)/hl2/fx_bugbait.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_hl2_impacts.P
endif

$(OBJ_DIR)/fx_hl2_impacts.o : $(PWD)/hl2/fx_hl2_impacts.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_hl2_tracers.P
endif

$(OBJ_DIR)/fx_hl2_tracers.o : $(PWD)/hl2/fx_hl2_tracers.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hl_in_main.P
endif

$(OBJ_DIR)/hl_in_main.o : $(PWD)/hl2/hl_in_main.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hl_prediction.P
endif

$(OBJ_DIR)/hl_prediction.o : $(PWD)/hl2/hl_prediction.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_autoaim.P
endif

$(OBJ_DIR)/hud_autoaim.o : $(PWD)/hl2/hud_autoaim.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_rootpanel_hl2.P
endif

$(OBJ_DIR)/vgui_rootpanel_hl2.o : $(PWD)/hl2/vgui_rootpanel_hl2.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hltvcamera.P
endif

$(OBJ_DIR)/hltvcamera.o : $(PWD)/hltvcamera.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud.P
endif

$(OBJ_DIR)/hud.o : $(PWD)/hud.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_basechat.P
endif

$(OBJ_DIR)/hud_basechat.o : $(PWD)/hud_basechat.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_chat.P
endif

$(OBJ_DIR)/hud_chat.o : $(PWD)/hud_chat.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_closecaption.P
endif

$(OBJ_DIR)/hud_closecaption.o : $(PWD)/hud_closecaption.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_crosshair.P
endif

$(OBJ_DIR)/hud_crosshair.o : $(PWD)/hud_crosshair.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_element_helper.P
endif

$(OBJ_DIR)/hud_element_helper.o : $(PWD)/hud_element_helper.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_lcd.P
endif

$(OBJ_DIR)/hud_lcd.o : $(PWD)/hud_lcd.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_locator_target.P
endif

$(OBJ_DIR)/hud_locator_target.o : $(PWD)/hud_locator_target.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_msg.P
endif

$(OBJ_DIR)/hud_msg.o : $(PWD)/hud_msg.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_pdump.P
endif

$(OBJ_DIR)/hud_pdump.o : $(PWD)/hud_pdump.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_redraw.P
endif

$(OBJ_DIR)/hud_redraw.o : $(PWD)/hud_redraw.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_savestatus.P
endif

$(OBJ_DIR)/hud_savestatus.o : $(PWD)/hud_savestatus.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_subtitles.P
endif

$(OBJ_DIR)/hud_subtitles.o : $(PWD)/hud_subtitles.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_weapon.P
endif

$(OBJ_DIR)/hud_weapon.o : $(PWD)/hud_weapon.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/initializer.P
endif

$(OBJ_DIR)/initializer.o : $(PWD)/initializer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/in_camera.P
endif

$(OBJ_DIR)/in_camera.o : $(PWD)/in_camera.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/in_joystick.P
endif

$(OBJ_DIR)/in_joystick.o : $(PWD)/in_joystick.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/in_main.P
endif

$(OBJ_DIR)/in_main.o : $(PWD)/in_main.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/in_mouse.P
endif

$(OBJ_DIR)/in_mouse.o : $(PWD)/in_mouse.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/in_steamcontroller.P
endif

$(OBJ_DIR)/in_steamcontroller.o : $(PWD)/in_steamcontroller.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/in_trackir.P
endif

$(OBJ_DIR)/in_trackir.o : $(PWD)/in_trackir.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/isnpcproxy.P
endif

$(OBJ_DIR)/isnpcproxy.o : $(PWD)/isnpcproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/lampbeamproxy.P
endif

$(OBJ_DIR)/lampbeamproxy.o : $(PWD)/lampbeamproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/lamphaloproxy.P
endif

$(OBJ_DIR)/lamphaloproxy.o : $(PWD)/lamphaloproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/materialproxydict.P
endif

$(OBJ_DIR)/materialproxydict.o : $(PWD)/materialproxydict.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mathproxy.P
endif

$(OBJ_DIR)/mathproxy.o : $(PWD)/mathproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/matrixproxy.P
endif

$(OBJ_DIR)/matrixproxy.o : $(PWD)/matrixproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/menu.P
endif

$(OBJ_DIR)/menu.o : $(PWD)/menu.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/message.P
endif

$(OBJ_DIR)/message.o : $(PWD)/message.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/modelrendersystem.P
endif

$(OBJ_DIR)/modelrendersystem.o : $(PWD)/modelrendersystem.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/movehelper_client.P
endif

$(OBJ_DIR)/movehelper_client.o : $(PWD)/movehelper_client.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mp3player.P
endif

$(OBJ_DIR)/mp3player.o : $(PWD)/mp3player.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_nextbot.P
endif

$(OBJ_DIR)/c_nextbot.o : $(PWD)/nextbot/c_nextbot.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/object_motion_blur_effect.P
endif

$(OBJ_DIR)/object_motion_blur_effect.o : $(PWD)/object_motion_blur_effect.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/panelmetaclassmgr.P
endif

$(OBJ_DIR)/panelmetaclassmgr.o : $(PWD)/panelmetaclassmgr.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particlemgr.P
endif

$(OBJ_DIR)/particlemgr.o : $(PWD)/particlemgr.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particlesphererenderer.P
endif

$(OBJ_DIR)/particlesphererenderer.o : $(PWD)/particlesphererenderer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particles_attractor.P
endif

$(OBJ_DIR)/particles_attractor.o : $(PWD)/particles_attractor.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particles_ez.P
endif

$(OBJ_DIR)/particles_ez.o : $(PWD)/particles_ez.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particles_localspace.P
endif

$(OBJ_DIR)/particles_localspace.o : $(PWD)/particles_localspace.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particles_new.P
endif

$(OBJ_DIR)/particles_new.o : $(PWD)/particles_new.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particles_simple.P
endif

$(OBJ_DIR)/particles_simple.o : $(PWD)/particles_simple.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particle_collision.P
endif

$(OBJ_DIR)/particle_collision.o : $(PWD)/particle_collision.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particle_litsmokeemitter.P
endif

$(OBJ_DIR)/particle_litsmokeemitter.o : $(PWD)/particle_litsmokeemitter.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particle_proxies.P
endif

$(OBJ_DIR)/particle_proxies.o : $(PWD)/particle_proxies.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/particle_simple3d.P
endif

$(OBJ_DIR)/particle_simple3d.o : $(PWD)/particle_simple3d.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/perfvisualbenchmark.P
endif

$(OBJ_DIR)/perfvisualbenchmark.o : $(PWD)/perfvisualbenchmark.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/physics.P
endif

$(OBJ_DIR)/physics.o : $(PWD)/physics.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/physics_main_client.P
endif

$(OBJ_DIR)/physics_main_client.o : $(PWD)/physics_main_client.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/physpropclientside.P
endif

$(OBJ_DIR)/physpropclientside.o : $(PWD)/physpropclientside.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/playerandobjectenumerator.P
endif

$(OBJ_DIR)/playerandobjectenumerator.o : $(PWD)/playerandobjectenumerator.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/clientmode_portal.P
endif

$(OBJ_DIR)/clientmode_portal.o : $(PWD)/portal/clientmode_portal.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_env_lightraill_endpoint.P
endif

$(OBJ_DIR)/c_env_lightraill_endpoint.o : $(PWD)/portal/c_env_lightraill_endpoint.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_env_portal_path_track.P
endif

$(OBJ_DIR)/c_env_portal_path_track.o : $(PWD)/portal/c_env_portal_path_track.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_noportal_volume.P
endif

$(OBJ_DIR)/c_func_noportal_volume.o : $(PWD)/portal/c_func_noportal_volume.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_func_portal_bumper.P
endif

$(OBJ_DIR)/c_func_portal_bumper.o : $(PWD)/portal/c_func_portal_bumper.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_neurotoxin_countdown.P
endif

$(OBJ_DIR)/c_neurotoxin_countdown.o : $(PWD)/portal/c_neurotoxin_countdown.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_npc_portal_turret_floor.P
endif

$(OBJ_DIR)/c_npc_portal_turret_floor.o : $(PWD)/portal/c_npc_portal_turret_floor.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_npc_rocket_turret.P
endif

$(OBJ_DIR)/c_npc_rocket_turret.o : $(PWD)/portal/c_npc_rocket_turret.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_portalghostrenderable.P
endif

$(OBJ_DIR)/c_portalghostrenderable.o : $(PWD)/portal/c_portalghostrenderable.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_portal_base2d.P
endif

$(OBJ_DIR)/c_portal_base2d.o : $(PWD)/portal/c_portal_base2d.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_portal_gamestats.P
endif

$(OBJ_DIR)/c_portal_gamestats.o : $(PWD)/portal/c_portal_gamestats.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_portal_player.P
endif

$(OBJ_DIR)/c_portal_player.o : $(PWD)/portal/c_portal_player.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_prop_energy_ball.P
endif

$(OBJ_DIR)/c_prop_energy_ball.o : $(PWD)/portal/c_prop_energy_ball.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_prop_mirror.P
endif

$(OBJ_DIR)/c_prop_mirror.o : $(PWD)/portal/c_prop_mirror.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_prop_portal.P
endif

$(OBJ_DIR)/c_prop_portal.o : $(PWD)/portal/c_prop_portal.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_prop_portal_stats_display.P
endif

$(OBJ_DIR)/c_prop_portal_stats_display.o : $(PWD)/portal/c_prop_portal_stats_display.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_trigger_portal_cleanser.P
endif

$(OBJ_DIR)/c_trigger_portal_cleanser.o : $(PWD)/portal/c_trigger_portal_cleanser.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_weapon_physcannon.P
endif

$(OBJ_DIR)/c_weapon_physcannon.o : $(PWD)/portal/c_weapon_physcannon.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_weapon_portalgun.P
endif

$(OBJ_DIR)/c_weapon_portalgun.o : $(PWD)/portal/c_weapon_portalgun.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_weapon_stubs_portal.P
endif

$(OBJ_DIR)/c_weapon_stubs_portal.o : $(PWD)/portal/c_weapon_stubs_portal.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/fx_portal.P
endif

$(OBJ_DIR)/fx_portal.o : $(PWD)/portal/fx_portal.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_quickinfo.P
endif

$(OBJ_DIR)/hud_quickinfo.o : $(PWD)/portal/hud_quickinfo.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/materialproxy_portalstatic.P
endif

$(OBJ_DIR)/materialproxy_portalstatic.o : $(PWD)/portal/materialproxy_portalstatic.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/materialproxy_portal_pickalphamask.P
endif

$(OBJ_DIR)/materialproxy_portal_pickalphamask.o : $(PWD)/portal/materialproxy_portal_pickalphamask.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portalrender.P
endif

$(OBJ_DIR)/portalrender.o : $(PWD)/portal/portalrender.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portalrenderable_flatbasic.P
endif

$(OBJ_DIR)/portalrenderable_flatbasic.o : $(PWD)/portal/portalrenderable_flatbasic.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_credits.P
endif

$(OBJ_DIR)/portal_credits.o : $(PWD)/portal/portal_credits.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_dynamicmeshrenderingutils.P
endif

$(OBJ_DIR)/portal_dynamicmeshrenderingutils.o : $(PWD)/portal/portal_dynamicmeshrenderingutils.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_hud_crosshair.P
endif

$(OBJ_DIR)/portal_hud_crosshair.o : $(PWD)/portal/portal_hud_crosshair.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_render_targets.P
endif

$(OBJ_DIR)/portal_render_targets.o : $(PWD)/portal/portal_render_targets.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_neurotoxin_countdown_screen.P
endif

$(OBJ_DIR)/vgui_neurotoxin_countdown_screen.o : $(PWD)/portal/vgui_neurotoxin_countdown_screen.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_portal_stats_display_screen.P
endif

$(OBJ_DIR)/vgui_portal_stats_display_screen.o : $(PWD)/portal/vgui_portal_stats_display_screen.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_baseprojectedentity.P
endif

$(OBJ_DIR)/c_baseprojectedentity.o : $(PWD)/portal2/c_baseprojectedentity.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_baseprojector.P
endif

$(OBJ_DIR)/c_baseprojector.o : $(PWD)/portal2/c_baseprojector.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_community_coop.P
endif

$(OBJ_DIR)/c_community_coop.o : $(PWD)/portal2/c_community_coop.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_env_portal_laser.P
endif

$(OBJ_DIR)/c_env_portal_laser.o : $(PWD)/portal2/c_env_portal_laser.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_fizzler_effects.P
endif

$(OBJ_DIR)/c_fizzler_effects.o : $(PWD)/portal2/c_fizzler_effects.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_fizzler_multiorigin_sound_player.P
endif

$(OBJ_DIR)/c_fizzler_multiorigin_sound_player.o : $(PWD)/portal2/c_fizzler_multiorigin_sound_player.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_hitbox_damaged_entity.P
endif

$(OBJ_DIR)/c_hitbox_damaged_entity.o : $(PWD)/portal2/c_hitbox_damaged_entity.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_indicator_panel.P
endif

$(OBJ_DIR)/c_indicator_panel.o : $(PWD)/portal2/c_indicator_panel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_info_placement_helper.P
endif

$(OBJ_DIR)/c_info_placement_helper.o : $(PWD)/portal2/c_info_placement_helper.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_info_portal_score.P
endif

$(OBJ_DIR)/c_info_portal_score.o : $(PWD)/portal2/c_info_portal_score.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_item_photo.P
endif

$(OBJ_DIR)/c_item_photo.o : $(PWD)/portal2/c_item_photo.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_level_placard_display.P
endif

$(OBJ_DIR)/c_level_placard_display.o : $(PWD)/portal2/c_level_placard_display.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_mp_lobby_screen.P
endif

$(OBJ_DIR)/c_mp_lobby_screen.o : $(PWD)/portal2/c_mp_lobby_screen.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_npc_hover_turret.P
endif

$(OBJ_DIR)/c_npc_hover_turret.o : $(PWD)/portal2/c_npc_hover_turret.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_npc_personality_core.P
endif

$(OBJ_DIR)/c_npc_personality_core.o : $(PWD)/portal2/c_npc_personality_core.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_paintblob.P
endif

$(OBJ_DIR)/c_paintblob.o : $(PWD)/portal2/c_paintblob.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_paintblob_render.P
endif

$(OBJ_DIR)/c_paintblob_render.o : $(PWD)/portal2/c_paintblob_render.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_paint_input.P
endif

$(OBJ_DIR)/c_paint_input.o : $(PWD)/portal2/c_paint_input.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_paint_messages.P
endif

$(OBJ_DIR)/c_paint_messages.o : $(PWD)/portal2/c_paint_messages.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_paint_sprayer.P
endif

$(OBJ_DIR)/c_paint_sprayer.o : $(PWD)/portal2/c_paint_sprayer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_paint_stream.P
endif

$(OBJ_DIR)/c_paint_stream.o : $(PWD)/portal2/c_paint_stream.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_perfmonitor.P
endif

$(OBJ_DIR)/c_perfmonitor.o : $(PWD)/portal2/c_perfmonitor.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_pointsurvey.P
endif

$(OBJ_DIR)/c_pointsurvey.o : $(PWD)/portal2/c_pointsurvey.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_portal2_lesson.P
endif

$(OBJ_DIR)/c_portal2_lesson.o : $(PWD)/portal2/c_portal2_lesson.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_portal_beam_helper.P
endif

$(OBJ_DIR)/c_portal_beam_helper.o : $(PWD)/portal2/c_portal_beam_helper.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_portal_mp_stats.P
endif

$(OBJ_DIR)/c_portal_mp_stats.o : $(PWD)/portal2/c_portal_mp_stats.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_portal_playerlocaldata.P
endif

$(OBJ_DIR)/c_portal_playerlocaldata.o : $(PWD)/portal2/c_portal_playerlocaldata.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_portal_pointpush.P
endif

$(OBJ_DIR)/c_portal_pointpush.o : $(PWD)/portal2/c_portal_pointpush.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_portal_race_checkpoint.P
endif

$(OBJ_DIR)/c_portal_race_checkpoint.o : $(PWD)/portal2/c_portal_race_checkpoint.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_projectedwallentity.P
endif

$(OBJ_DIR)/c_projectedwallentity.o : $(PWD)/portal2/c_projectedwallentity.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_projected_entity_ambient_sound_proxy.P
endif

$(OBJ_DIR)/c_projected_entity_ambient_sound_proxy.o : $(PWD)/portal2/c_projected_entity_ambient_sound_proxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_prop_floor_button.P
endif

$(OBJ_DIR)/c_prop_floor_button.o : $(PWD)/portal2/c_prop_floor_button.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_prop_linked_portal_door.P
endif

$(OBJ_DIR)/c_prop_linked_portal_door.o : $(PWD)/portal2/c_prop_linked_portal_door.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_prop_paint_bomb.P
endif

$(OBJ_DIR)/c_prop_paint_bomb.o : $(PWD)/portal2/c_prop_paint_bomb.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_prop_rockettripwire.P
endif

$(OBJ_DIR)/c_prop_rockettripwire.o : $(PWD)/portal2/c_prop_rockettripwire.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_prop_tractorbeam.P
endif

$(OBJ_DIR)/c_prop_tractorbeam.o : $(PWD)/portal2/c_prop_tractorbeam.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_prop_weightedcube.P
endif

$(OBJ_DIR)/c_prop_weightedcube.o : $(PWD)/portal2/c_prop_weightedcube.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_trigger_catapult.P
endif

$(OBJ_DIR)/c_trigger_catapult.o : $(PWD)/portal2/c_trigger_catapult.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_trigger_paint_cleanser.P
endif

$(OBJ_DIR)/c_trigger_paint_cleanser.o : $(PWD)/portal2/c_trigger_paint_cleanser.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_trigger_tractorbeam.P
endif

$(OBJ_DIR)/c_trigger_tractorbeam.o : $(PWD)/portal2/c_trigger_tractorbeam.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/c_weapon_paintgun.P
endif

$(OBJ_DIR)/c_weapon_paintgun.o : $(PWD)/portal2/c_weapon_paintgun.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/backgroundmenubutton.P
endif

$(OBJ_DIR)/backgroundmenubutton.o : $(PWD)/portal2/gameui/backgroundmenubutton.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/basesavegamedialog.P
endif

$(OBJ_DIR)/basesavegamedialog.o : $(PWD)/portal2/gameui/basesavegamedialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/bitmapimagepanel.P
endif

$(OBJ_DIR)/bitmapimagepanel.o : $(PWD)/portal2/gameui/bitmapimagepanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/commandcheckbutton.P
endif

$(OBJ_DIR)/commandcheckbutton.o : $(PWD)/portal2/gameui/commandcheckbutton.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/contentcontroldialog.P
endif

$(OBJ_DIR)/contentcontroldialog.o : $(PWD)/portal2/gameui/contentcontroldialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/createmultiplayergamebotpage.P
endif

$(OBJ_DIR)/createmultiplayergamebotpage.o : $(PWD)/portal2/gameui/createmultiplayergamebotpage.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/createmultiplayergamedialog.P
endif

$(OBJ_DIR)/createmultiplayergamedialog.o : $(PWD)/portal2/gameui/createmultiplayergamedialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/createmultiplayergamegameplaypage.P
endif

$(OBJ_DIR)/createmultiplayergamegameplaypage.o : $(PWD)/portal2/gameui/createmultiplayergamegameplaypage.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/createmultiplayergameserverpage.P
endif

$(OBJ_DIR)/createmultiplayergameserverpage.o : $(PWD)/portal2/gameui/createmultiplayergameserverpage.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/customtabexplanationdialog.P
endif

$(OBJ_DIR)/customtabexplanationdialog.o : $(PWD)/portal2/gameui/customtabexplanationdialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cvarnegatecheckbutton.P
endif

$(OBJ_DIR)/cvarnegatecheckbutton.o : $(PWD)/portal2/gameui/cvarnegatecheckbutton.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cvarslider.P
endif

$(OBJ_DIR)/cvarslider.o : $(PWD)/portal2/gameui/cvarslider.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cvartextentry.P
endif

$(OBJ_DIR)/cvartextentry.o : $(PWD)/portal2/gameui/cvartextentry.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/cvartogglecheckbutton.P
endif

$(OBJ_DIR)/cvartogglecheckbutton.o : $(PWD)/portal2/gameui/cvartogglecheckbutton.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gameconsole.P
endif

$(OBJ_DIR)/gameconsole.o : $(PWD)/portal2/gameui/gameconsole.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gameconsoledialog.P
endif

$(OBJ_DIR)/gameconsoledialog.o : $(PWD)/portal2/gameui/gameconsoledialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gameui_interface.P
endif

$(OBJ_DIR)/gameui_interface.o : $(PWD)/portal2/gameui/gameui_interface.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gameui_util.P
endif

$(OBJ_DIR)/gameui_util.o : $(PWD)/portal2/gameui/gameui_util.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/keytogglecheckbutton.P
endif

$(OBJ_DIR)/keytogglecheckbutton.o : $(PWD)/portal2/gameui/keytogglecheckbutton.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/labeledcommandcombobox.P
endif

$(OBJ_DIR)/labeledcommandcombobox.o : $(PWD)/portal2/gameui/labeledcommandcombobox.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/loadingdialog.P
endif

$(OBJ_DIR)/loadingdialog.o : $(PWD)/portal2/gameui/loadingdialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/loadingtippanel.P
endif

$(OBJ_DIR)/loadingtippanel.o : $(PWD)/portal2/gameui/loadingtippanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/modinfo.P
endif

$(OBJ_DIR)/modinfo.o : $(PWD)/portal2/gameui/modinfo.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/mousemessageforwardingpanel.P
endif

$(OBJ_DIR)/mousemessageforwardingpanel.o : $(PWD)/portal2/gameui/mousemessageforwardingpanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/multiplayeradvanceddialog.P
endif

$(OBJ_DIR)/multiplayeradvanceddialog.o : $(PWD)/portal2/gameui/multiplayeradvanceddialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/optionsdialog.P
endif

$(OBJ_DIR)/optionsdialog.o : $(PWD)/portal2/gameui/optionsdialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/optionssubaudio.P
endif

$(OBJ_DIR)/optionssubaudio.o : $(PWD)/portal2/gameui/optionssubaudio.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/optionssubdifficulty.P
endif

$(OBJ_DIR)/optionssubdifficulty.o : $(PWD)/portal2/gameui/optionssubdifficulty.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/optionssubgame.P
endif

$(OBJ_DIR)/optionssubgame.o : $(PWD)/portal2/gameui/optionssubgame.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/optionssubkeyboard.P
endif

$(OBJ_DIR)/optionssubkeyboard.o : $(PWD)/portal2/gameui/optionssubkeyboard.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/optionssubmouse.P
endif

$(OBJ_DIR)/optionssubmouse.o : $(PWD)/portal2/gameui/optionssubmouse.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/optionssubmultiplayer.P
endif

$(OBJ_DIR)/optionssubmultiplayer.o : $(PWD)/portal2/gameui/optionssubmultiplayer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/optionssubportal.P
endif

$(OBJ_DIR)/optionssubportal.o : $(PWD)/portal2/gameui/optionssubportal.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/optionssubvideo.P
endif

$(OBJ_DIR)/optionssubvideo.o : $(PWD)/portal2/gameui/optionssubvideo.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/optionssubvoice.P
endif

$(OBJ_DIR)/optionssubvoice.o : $(PWD)/portal2/gameui/optionssubvoice.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/panellistpanel.P
endif

$(OBJ_DIR)/panellistpanel.o : $(PWD)/portal2/gameui/panellistpanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/playerlistdialog.P
endif

$(OBJ_DIR)/playerlistdialog.o : $(PWD)/portal2/gameui/playerlistdialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/basemodframe.P
endif

$(OBJ_DIR)/basemodframe.o : $(PWD)/portal2/gameui/portal2/basemodframe.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/basemodpanel.P
endif

$(OBJ_DIR)/basemodpanel.o : $(PWD)/portal2/gameui/portal2/basemodpanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/gamemodes.P
endif

$(OBJ_DIR)/gamemodes.o : $(PWD)/portal2/gameui/portal2/gamemodes.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/steamcloudsync.P
endif

$(OBJ_DIR)/steamcloudsync.o : $(PWD)/portal2/gameui/portal2/steamcloudsync.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/transitionpanel.P
endif

$(OBJ_DIR)/transitionpanel.o : $(PWD)/portal2/gameui/portal2/transitionpanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/uiavatarimage.P
endif

$(OBJ_DIR)/uiavatarimage.o : $(PWD)/portal2/gameui/portal2/uiavatarimage.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/uigamedata.P
endif

$(OBJ_DIR)/uigamedata.o : $(PWD)/portal2/gameui/portal2/uigamedata.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/uigamedata_invite.P
endif

$(OBJ_DIR)/uigamedata_invite.o : $(PWD)/portal2/gameui/portal2/uigamedata_invite.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/uigamedata_storage.P
endif

$(OBJ_DIR)/uigamedata_storage.o : $(PWD)/portal2/gameui/portal2/uigamedata_storage.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vachievements.P
endif

$(OBJ_DIR)/vachievements.o : $(PWD)/portal2/gameui/portal2/vachievements.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vaddonassociation.P
endif

$(OBJ_DIR)/vaddonassociation.o : $(PWD)/portal2/gameui/portal2/vaddonassociation.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vaddons.P
endif

$(OBJ_DIR)/vaddons.o : $(PWD)/portal2/gameui/portal2/vaddons.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vadvancedvideo.P
endif

$(OBJ_DIR)/vadvancedvideo.o : $(PWD)/portal2/gameui/portal2/vadvancedvideo.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vattractscreen.P
endif

$(OBJ_DIR)/vattractscreen.o : $(PWD)/portal2/gameui/portal2/vattractscreen.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vaudio.P
endif

$(OBJ_DIR)/vaudio.o : $(PWD)/portal2/gameui/portal2/vaudio.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vaudiovideo.P
endif

$(OBJ_DIR)/vaudiovideo.o : $(PWD)/portal2/gameui/portal2/vaudiovideo.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vautosavenotice.P
endif

$(OBJ_DIR)/vautosavenotice.o : $(PWD)/portal2/gameui/portal2/vautosavenotice.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vchallengemodedialog.P
endif

$(OBJ_DIR)/vchallengemodedialog.o : $(PWD)/portal2/gameui/portal2/vchallengemodedialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vcloud.P
endif

$(OBJ_DIR)/vcloud.o : $(PWD)/portal2/gameui/portal2/vcloud.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vcommunitymapdialog.P
endif

$(OBJ_DIR)/vcommunitymapdialog.o : $(PWD)/portal2/gameui/portal2/vcommunitymapdialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vcontrolleroptions.P
endif

$(OBJ_DIR)/vcontrolleroptions.o : $(PWD)/portal2/gameui/portal2/vcontrolleroptions.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vcontrolleroptionsbuttons.P
endif

$(OBJ_DIR)/vcontrolleroptionsbuttons.o : $(PWD)/portal2/gameui/portal2/vcontrolleroptionsbuttons.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vcontrolleroptionssticks.P
endif

$(OBJ_DIR)/vcontrolleroptionssticks.o : $(PWD)/portal2/gameui/portal2/vcontrolleroptionssticks.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vcoopexitchoice.P
endif

$(OBJ_DIR)/vcoopexitchoice.o : $(PWD)/portal2/gameui/portal2/vcoopexitchoice.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vcoopmode.P
endif

$(OBJ_DIR)/vcoopmode.o : $(PWD)/portal2/gameui/portal2/vcoopmode.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vcustomcampaigns.P
endif

$(OBJ_DIR)/vcustomcampaigns.o : $(PWD)/portal2/gameui/portal2/vcustomcampaigns.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vdialoglistbutton.P
endif

$(OBJ_DIR)/vdialoglistbutton.o : $(PWD)/portal2/gameui/portal2/vdialoglistbutton.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vdownloadcampaign.P
endif

$(OBJ_DIR)/vdownloadcampaign.o : $(PWD)/portal2/gameui/portal2/vdownloadcampaign.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vdownloads.P
endif

$(OBJ_DIR)/vdownloads.o : $(PWD)/portal2/gameui/portal2/vdownloads.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vdropdownmenu.P
endif

$(OBJ_DIR)/vdropdownmenu.o : $(PWD)/portal2/gameui/portal2/vdropdownmenu.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vendingsplitscreen.P
endif

$(OBJ_DIR)/vendingsplitscreen.o : $(PWD)/portal2/gameui/portal2/vendingsplitscreen.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vextrasdialog.P
endif

$(OBJ_DIR)/vextrasdialog.o : $(PWD)/portal2/gameui/portal2/vextrasdialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vfadeoutstartgame.P
endif

$(OBJ_DIR)/vfadeoutstartgame.o : $(PWD)/portal2/gameui/portal2/vfadeoutstartgame.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vfadeouttoeconui.P
endif

$(OBJ_DIR)/vfadeouttoeconui.o : $(PWD)/portal2/gameui/portal2/vfadeouttoeconui.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vflyoutmenu.P
endif

$(OBJ_DIR)/vflyoutmenu.o : $(PWD)/portal2/gameui/portal2/vflyoutmenu.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vfooterpanel.P
endif

$(OBJ_DIR)/vfooterpanel.o : $(PWD)/portal2/gameui/portal2/vfooterpanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vfoundgames.P
endif

$(OBJ_DIR)/vfoundgames.o : $(PWD)/portal2/gameui/portal2/vfoundgames.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vfoundgroupgames.P
endif

$(OBJ_DIR)/vfoundgroupgames.o : $(PWD)/portal2/gameui/portal2/vfoundgroupgames.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vfoundpublicgames.P
endif

$(OBJ_DIR)/vfoundpublicgames.o : $(PWD)/portal2/gameui/portal2/vfoundpublicgames.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgamelobby.P
endif

$(OBJ_DIR)/vgamelobby.o : $(PWD)/portal2/gameui/portal2/vgamelobby.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgamelobbychat.P
endif

$(OBJ_DIR)/vgamelobbychat.o : $(PWD)/portal2/gameui/portal2/vgamelobbychat.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgameoptions.P
endif

$(OBJ_DIR)/vgameoptions.o : $(PWD)/portal2/gameui/portal2/vgameoptions.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgamesettings.P
endif

$(OBJ_DIR)/vgamesettings.o : $(PWD)/portal2/gameui/portal2/vgamesettings.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgenericconfirmation.P
endif

$(OBJ_DIR)/vgenericconfirmation.o : $(PWD)/portal2/gameui/portal2/vgenericconfirmation.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgenericpanellist.P
endif

$(OBJ_DIR)/vgenericpanellist.o : $(PWD)/portal2/gameui/portal2/vgenericpanellist.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgenericwaitscreen.P
endif

$(OBJ_DIR)/vgenericwaitscreen.o : $(PWD)/portal2/gameui/portal2/vgenericwaitscreen.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgetlegacydata.P
endif

$(OBJ_DIR)/vgetlegacydata.o : $(PWD)/portal2/gameui/portal2/vgetlegacydata.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vhybridbutton.P
endif

$(OBJ_DIR)/vhybridbutton.o : $(PWD)/portal2/gameui/portal2/vhybridbutton.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vingamechapterselect.P
endif

$(OBJ_DIR)/vingamechapterselect.o : $(PWD)/portal2/gameui/portal2/vingamechapterselect.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vingamedifficultyselect.P
endif

$(OBJ_DIR)/vingamedifficultyselect.o : $(PWD)/portal2/gameui/portal2/vingamedifficultyselect.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vingamekickplayerlist.P
endif

$(OBJ_DIR)/vingamekickplayerlist.o : $(PWD)/portal2/gameui/portal2/vingamekickplayerlist.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vingamemainmenu.P
endif

$(OBJ_DIR)/vingamemainmenu.o : $(PWD)/portal2/gameui/portal2/vingamemainmenu.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vkeybindings.P
endif

$(OBJ_DIR)/vkeybindings.o : $(PWD)/portal2/gameui/portal2/vkeybindings.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vkeyboardmouse.P
endif

$(OBJ_DIR)/vkeyboardmouse.o : $(PWD)/portal2/gameui/portal2/vkeyboardmouse.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vleaderboard.P
endif

$(OBJ_DIR)/vleaderboard.o : $(PWD)/portal2/gameui/portal2/vleaderboard.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vloadingprogress.P
endif

$(OBJ_DIR)/vloadingprogress.o : $(PWD)/portal2/gameui/portal2/vloadingprogress.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vmainmenu.P
endif

$(OBJ_DIR)/vmainmenu.o : $(PWD)/portal2/gameui/portal2/vmainmenu.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vmenubackground.P
endif

$(OBJ_DIR)/vmenubackground.o : $(PWD)/portal2/gameui/portal2/vmenubackground.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vmovieplayer.P
endif

$(OBJ_DIR)/vmovieplayer.o : $(PWD)/portal2/gameui/portal2/vmovieplayer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vmultiplayer.P
endif

$(OBJ_DIR)/vmultiplayer.o : $(PWD)/portal2/gameui/portal2/vmultiplayer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vnewgamedialog.P
endif

$(OBJ_DIR)/vnewgamedialog.o : $(PWD)/portal2/gameui/portal2/vnewgamedialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/voptions.P
endif

$(OBJ_DIR)/voptions.o : $(PWD)/portal2/gameui/portal2/voptions.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/voptionscloud.P
endif

$(OBJ_DIR)/voptionscloud.o : $(PWD)/portal2/gameui/portal2/voptionscloud.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vpasswordentry.P
endif

$(OBJ_DIR)/vpasswordentry.o : $(PWD)/portal2/gameui/portal2/vpasswordentry.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vplaytestdemosdialog.P
endif

$(OBJ_DIR)/vplaytestdemosdialog.o : $(PWD)/portal2/gameui/portal2/vplaytestdemosdialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vplaytestuploadwait.P
endif

$(OBJ_DIR)/vplaytestuploadwait.o : $(PWD)/portal2/gameui/portal2/vplaytestuploadwait.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vportalchallengestatspanel.P
endif

$(OBJ_DIR)/vportalchallengestatspanel.o : $(PWD)/portal2/gameui/portal2/vportalchallengestatspanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vportalleaderboard.P
endif

$(OBJ_DIR)/vportalleaderboard.o : $(PWD)/portal2/gameui/portal2/vportalleaderboard.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vportalleaderboardhud.P
endif

$(OBJ_DIR)/vportalleaderboardhud.o : $(PWD)/portal2/gameui/portal2/vportalleaderboardhud.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vpuzzlemaker.P
endif

$(OBJ_DIR)/vpuzzlemaker.o : $(PWD)/portal2/gameui/portal2/vpuzzlemaker.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vpuzzlemakercompiledialog.P
endif

$(OBJ_DIR)/vpuzzlemakercompiledialog.o : $(PWD)/portal2/gameui/portal2/vpuzzlemakercompiledialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vpuzzlemakerexitconfirmation.P
endif

$(OBJ_DIR)/vpuzzlemakerexitconfirmation.o : $(PWD)/portal2/gameui/portal2/vpuzzlemakerexitconfirmation.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vpuzzlemakermenu.P
endif

$(OBJ_DIR)/vpuzzlemakermenu.o : $(PWD)/portal2/gameui/portal2/vpuzzlemakermenu.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vpuzzlemakermychambers.P
endif

$(OBJ_DIR)/vpuzzlemakermychambers.o : $(PWD)/portal2/gameui/portal2/vpuzzlemakermychambers.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vpuzzlemakerpublishprogress.P
endif

$(OBJ_DIR)/vpuzzlemakerpublishprogress.o : $(PWD)/portal2/gameui/portal2/vpuzzlemakerpublishprogress.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vpuzzlemakersavedialog.P
endif

$(OBJ_DIR)/vpuzzlemakersavedialog.o : $(PWD)/portal2/gameui/portal2/vpuzzlemakersavedialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vpuzzlemakeruilistitem.P
endif

$(OBJ_DIR)/vpuzzlemakeruilistitem.o : $(PWD)/portal2/gameui/portal2/vpuzzlemakeruilistitem.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vpvplobby.P
endif

$(OBJ_DIR)/vpvplobby.o : $(PWD)/portal2/gameui/portal2/vpvplobby.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vquickjoin.P
endif

$(OBJ_DIR)/vquickjoin.o : $(PWD)/portal2/gameui/portal2/vquickjoin.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vquickjoingroups.P
endif

$(OBJ_DIR)/vquickjoingroups.o : $(PWD)/portal2/gameui/portal2/vquickjoingroups.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vquickplay.P
endif

$(OBJ_DIR)/vquickplay.o : $(PWD)/portal2/gameui/portal2/vquickplay.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vratemapdialog.P
endif

$(OBJ_DIR)/vratemapdialog.o : $(PWD)/portal2/gameui/portal2/vratemapdialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vsaveloadgamedialog.P
endif

$(OBJ_DIR)/vsaveloadgamedialog.o : $(PWD)/portal2/gameui/portal2/vsaveloadgamedialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vsignindialog.P
endif

$(OBJ_DIR)/vsignindialog.o : $(PWD)/portal2/gameui/portal2/vsignindialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vsingleplayer.P
endif

$(OBJ_DIR)/vsingleplayer.o : $(PWD)/portal2/gameui/portal2/vsingleplayer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vslidercontrol.P
endif

$(OBJ_DIR)/vslidercontrol.o : $(PWD)/portal2/gameui/portal2/vslidercontrol.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vsoundtest.P
endif

$(OBJ_DIR)/vsoundtest.o : $(PWD)/portal2/gameui/portal2/vsoundtest.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vspinnercontrol.P
endif

$(OBJ_DIR)/vspinnercontrol.o : $(PWD)/portal2/gameui/portal2/vspinnercontrol.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vstartcoopgame.P
endif

$(OBJ_DIR)/vstartcoopgame.o : $(PWD)/portal2/gameui/portal2/vstartcoopgame.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vsteamcloudconfirmation.P
endif

$(OBJ_DIR)/vsteamcloudconfirmation.o : $(PWD)/portal2/gameui/portal2/vsteamcloudconfirmation.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vsteamlinkdialog.P
endif

$(OBJ_DIR)/vsteamlinkdialog.o : $(PWD)/portal2/gameui/portal2/vsteamlinkdialog.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vtransitionscreen.P
endif

$(OBJ_DIR)/vtransitionscreen.o : $(PWD)/portal2/gameui/portal2/vtransitionscreen.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vvideo.P
endif

$(OBJ_DIR)/vvideo.o : $(PWD)/portal2/gameui/portal2/vvideo.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vvoteoptions.P
endif

$(OBJ_DIR)/vvoteoptions.o : $(PWD)/portal2/gameui/portal2/vvoteoptions.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vxboxlive.P
endif

$(OBJ_DIR)/vxboxlive.o : $(PWD)/portal2/gameui/portal2/vxboxlive.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/rungameengine.P
endif

$(OBJ_DIR)/rungameengine.o : $(PWD)/portal2/gameui/rungameengine.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/scriptobject.P
endif

$(OBJ_DIR)/scriptobject.o : $(PWD)/portal2/gameui/scriptobject.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/sys_utils.P
endif

$(OBJ_DIR)/sys_utils.o : $(PWD)/portal2/gameui/sys_utils.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/textentrybox.P
endif

$(OBJ_DIR)/textentrybox.o : $(PWD)/portal2/gameui/textentrybox.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/urlbutton.P
endif

$(OBJ_DIR)/urlbutton.o : $(PWD)/portal2/gameui/urlbutton.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vcontrolslistpanel.P
endif

$(OBJ_DIR)/vcontrolslistpanel.o : $(PWD)/portal2/gameui/vcontrolslistpanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vguisystemmoduleloader.P
endif

$(OBJ_DIR)/vguisystemmoduleloader.o : $(PWD)/portal2/gameui/vguisystemmoduleloader.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_challenge_stats_panel.P
endif

$(OBJ_DIR)/hud_challenge_stats_panel.o : $(PWD)/portal2/hud_challenge_stats_panel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_coop_ping_indicator.P
endif

$(OBJ_DIR)/hud_coop_ping_indicator.o : $(PWD)/portal2/hud_coop_ping_indicator.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_indicator.P
endif

$(OBJ_DIR)/hud_indicator.o : $(PWD)/portal2/hud_indicator.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_multiplayerbasicinfo.P
endif

$(OBJ_DIR)/hud_multiplayerbasicinfo.o : $(PWD)/portal2/hud_multiplayerbasicinfo.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_puzzlemaker_map_out_of_date.P
endif

$(OBJ_DIR)/hud_puzzlemaker_map_out_of_date.o : $(PWD)/portal2/hud_puzzlemaker_map_out_of_date.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_puzzlemaker_saving.P
endif

$(OBJ_DIR)/hud_puzzlemaker_saving.o : $(PWD)/portal2/hud_puzzlemaker_saving.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_taunt_earned.P
endif

$(OBJ_DIR)/hud_taunt_earned.o : $(PWD)/portal2/hud_taunt_earned.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_viewfinder.P
endif

$(OBJ_DIR)/hud_viewfinder.o : $(PWD)/portal2/hud_viewfinder.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/hud_vs_score_panel.P
endif

$(OBJ_DIR)/hud_vs_score_panel.o : $(PWD)/portal2/hud_vs_score_panel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/paint_hud_paint_ammo.P
endif

$(OBJ_DIR)/paint_hud_paint_ammo.o : $(PWD)/portal2/paint_hud_paint_ammo.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/polygonbutton.P
endif

$(OBJ_DIR)/polygonbutton.o : $(PWD)/portal2/polygonbutton.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal2_econ_ui.P
endif

$(OBJ_DIR)/portal2_econ_ui.o : $(PWD)/portal2/portal2_econ_ui.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal2_item_selection_panel.P
endif

$(OBJ_DIR)/portal2_item_selection_panel.o : $(PWD)/portal2/portal2_item_selection_panel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal2_leaderboard.P
endif

$(OBJ_DIR)/portal2_leaderboard.o : $(PWD)/portal2/portal2_leaderboard.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal2_leaderboard_manager.P
endif

$(OBJ_DIR)/portal2_leaderboard_manager.o : $(PWD)/portal2/portal2_leaderboard_manager.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal2_playermodelpanel.P
endif

$(OBJ_DIR)/portal2_playermodelpanel.o : $(PWD)/portal2/portal2_playermodelpanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal2_store_preview_item.P
endif

$(OBJ_DIR)/portal2_store_preview_item.o : $(PWD)/portal2/portal2_store_preview_item.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/radialbutton.P
endif

$(OBJ_DIR)/radialbutton.o : $(PWD)/portal2/radialbutton.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/radialmenu.P
endif

$(OBJ_DIR)/radialmenu.o : $(PWD)/portal2/radialmenu.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/radialmenu_taunt.P
endif

$(OBJ_DIR)/radialmenu_taunt.o : $(PWD)/portal2/radialmenu_taunt.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portalclientscoreboard.P
endif

$(OBJ_DIR)/portalclientscoreboard.o : $(PWD)/portal2/vgui/portalclientscoreboard.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/portal_leaderboard_graph_panel.P
endif

$(OBJ_DIR)/portal_leaderboard_graph_panel.o : $(PWD)/portal2/vgui/portal_leaderboard_graph_panel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/splinegraphpanel.P
endif

$(OBJ_DIR)/splinegraphpanel.o : $(PWD)/portal2/vgui/splinegraphpanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/surveypanel.P
endif

$(OBJ_DIR)/surveypanel.o : $(PWD)/portal2/vgui/surveypanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_base_progress_screen.P
endif

$(OBJ_DIR)/vgui_base_progress_screen.o : $(PWD)/portal2/vgui/vgui_base_progress_screen.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_indicator_panel.P
endif

$(OBJ_DIR)/vgui_indicator_panel.o : $(PWD)/portal2/vgui/vgui_indicator_panel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_level_placard.P
endif

$(OBJ_DIR)/vgui_level_placard.o : $(PWD)/portal2/vgui/vgui_level_placard.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_mp_credits_screen.P
endif

$(OBJ_DIR)/vgui_mp_credits_screen.o : $(PWD)/portal2/vgui/vgui_mp_credits_screen.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_mp_lobby_screen.P
endif

$(OBJ_DIR)/vgui_mp_lobby_screen.o : $(PWD)/portal2/vgui/vgui_mp_lobby_screen.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_mp_progress_screen.P
endif

$(OBJ_DIR)/vgui_mp_progress_screen.o : $(PWD)/portal2/vgui/vgui_mp_progress_screen.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_sp_progress_screen.P
endif

$(OBJ_DIR)/vgui_sp_progress_screen.o : $(PWD)/portal2/vgui/vgui_sp_progress_screen.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/prediction.P
endif

$(OBJ_DIR)/prediction.o : $(PWD)/prediction.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/proxyentity.P
endif

$(OBJ_DIR)/proxyentity.o : $(PWD)/proxyentity.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/proxyhealth.P
endif

$(OBJ_DIR)/proxyhealth.o : $(PWD)/proxyhealth.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/proxyplayer.P
endif

$(OBJ_DIR)/proxyplayer.o : $(PWD)/proxyplayer.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/proxypupil.P
endif

$(OBJ_DIR)/proxypupil.o : $(PWD)/proxypupil.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/ragdoll.P
endif

$(OBJ_DIR)/ragdoll.o : $(PWD)/ragdoll.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/recvproxy.P
endif

$(OBJ_DIR)/recvproxy.o : $(PWD)/recvproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/rendertexture.P
endif

$(OBJ_DIR)/rendertexture.o : $(PWD)/rendertexture.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/replaycamera.P
endif

$(OBJ_DIR)/replaycamera.o : $(PWD)/replaycamera.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/screenspaceeffects.P
endif

$(OBJ_DIR)/screenspaceeffects.o : $(PWD)/screenspaceeffects.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/simple_keys.P
endif

$(OBJ_DIR)/simple_keys.o : $(PWD)/simple_keys.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/smoke_fog_overlay.P
endif

$(OBJ_DIR)/smoke_fog_overlay.o : $(PWD)/smoke_fog_overlay.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/spatialentitymgr.P
endif

$(OBJ_DIR)/spatialentitymgr.o : $(PWD)/spatialentitymgr.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/splinepatch.P
endif

$(OBJ_DIR)/splinepatch.o : $(PWD)/splinepatch.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/spritemodel.P
endif

$(OBJ_DIR)/spritemodel.o : $(PWD)/spritemodel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/stdafx.P
endif

$(OBJ_DIR)/stdafx.o : $(PWD)/stdafx.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/subtitlepanel.P
endif

$(OBJ_DIR)/subtitlepanel.o : $(PWD)/subtitlepanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/texturescrollmaterialproxy.P
endif

$(OBJ_DIR)/texturescrollmaterialproxy.o : $(PWD)/texturescrollmaterialproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/text_message.P
endif

$(OBJ_DIR)/text_message.o : $(PWD)/text_message.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/timematerialproxy.P
endif

$(OBJ_DIR)/timematerialproxy.o : $(PWD)/timematerialproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/toggletextureproxy.P
endif

$(OBJ_DIR)/toggletextureproxy.o : $(PWD)/toggletextureproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/toolframework_client.P
endif

$(OBJ_DIR)/toolframework_client.o : $(PWD)/toolframework_client.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/train.P
endif

$(OBJ_DIR)/train.o : $(PWD)/train.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_avatarimage.P
endif

$(OBJ_DIR)/vgui_avatarimage.o : $(PWD)/vgui_avatarimage.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_basepanel.P
endif

$(OBJ_DIR)/vgui_basepanel.o : $(PWD)/vgui_basepanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_bitmapbutton.P
endif

$(OBJ_DIR)/vgui_bitmapbutton.o : $(PWD)/vgui_bitmapbutton.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_bitmapimage.P
endif

$(OBJ_DIR)/vgui_bitmapimage.o : $(PWD)/vgui_bitmapimage.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_bitmappanel.P
endif

$(OBJ_DIR)/vgui_bitmappanel.o : $(PWD)/vgui_bitmappanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_centerstringpanel.P
endif

$(OBJ_DIR)/vgui_centerstringpanel.o : $(PWD)/vgui_centerstringpanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_consolepanel.P
endif

$(OBJ_DIR)/vgui_consolepanel.o : $(PWD)/vgui_consolepanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_debugoverlaypanel.P
endif

$(OBJ_DIR)/vgui_debugoverlaypanel.o : $(PWD)/vgui_debugoverlaypanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_fpspanel.P
endif

$(OBJ_DIR)/vgui_fpspanel.o : $(PWD)/vgui_fpspanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_game_viewport.P
endif

$(OBJ_DIR)/vgui_game_viewport.o : $(PWD)/vgui_game_viewport.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_grid.P
endif

$(OBJ_DIR)/vgui_grid.o : $(PWD)/vgui_grid.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_hudvideo.P
endif

$(OBJ_DIR)/vgui_hudvideo.o : $(PWD)/vgui_hudvideo.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_int.P
endif

$(OBJ_DIR)/vgui_int.o : $(PWD)/vgui_int.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_loadingdiscpanel.P
endif

$(OBJ_DIR)/vgui_loadingdiscpanel.o : $(PWD)/vgui_loadingdiscpanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_messagechars.P
endif

$(OBJ_DIR)/vgui_messagechars.o : $(PWD)/vgui_messagechars.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_movie_display.P
endif

$(OBJ_DIR)/vgui_movie_display.o : $(PWD)/vgui_movie_display.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_netgraphpanel.P
endif

$(OBJ_DIR)/vgui_netgraphpanel.o : $(PWD)/vgui_netgraphpanel.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_slideshow_display_screen.P
endif

$(OBJ_DIR)/vgui_slideshow_display_screen.o : $(PWD)/vgui_slideshow_display_screen.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vgui_video.P
endif

$(OBJ_DIR)/vgui_video.o : $(PWD)/vgui_video.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/view.P
endif

$(OBJ_DIR)/view.o : $(PWD)/view.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/viewangleanim.P
endif

$(OBJ_DIR)/viewangleanim.o : $(PWD)/viewangleanim.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/viewconeimage.P
endif

$(OBJ_DIR)/viewconeimage.o : $(PWD)/viewconeimage.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/viewdebug.P
endif

$(OBJ_DIR)/viewdebug.o : $(PWD)/viewdebug.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/viewpostprocess.P
endif

$(OBJ_DIR)/viewpostprocess.o : $(PWD)/viewpostprocess.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/viewrender.P
endif

$(OBJ_DIR)/viewrender.o : $(PWD)/viewrender.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/view_beams.P
endif

$(OBJ_DIR)/view_beams.o : $(PWD)/view_beams.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/view_effects.P
endif

$(OBJ_DIR)/view_effects.o : $(PWD)/view_effects.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/view_scene.P
endif

$(OBJ_DIR)/view_scene.o : $(PWD)/view_scene.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/vscript_client.P
endif

$(OBJ_DIR)/vscript_client.o : $(PWD)/vscript_client.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)
$(OBJ_DIR)/vscript_client_nut.h : $(SRCROOT)/game/client/vscript_client.nut
	 @echo "vscript_client.nut produces vscript_client_nut.h";mkdir -p $(OBJ_DIR) 2> /dev/null;perl ../../devtools/bin/texttoarray.pl $(SRCROOT)/game/client/vscript_client.nut g_Script_vscript_client> $(OBJ_DIR)/vscript_client_nut.h


ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/warp_overlay.P
endif

$(OBJ_DIR)/warp_overlay.o : $(PWD)/warp_overlay.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/waterlodmaterialproxy.P
endif

$(OBJ_DIR)/waterlodmaterialproxy.o : $(PWD)/waterlodmaterialproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/weapons_resource.P
endif

$(OBJ_DIR)/weapons_resource.o : $(PWD)/weapons_resource.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/weapon_selection.P
endif

$(OBJ_DIR)/weapon_selection.o : $(PWD)/weapon_selection.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)

ifneq (clean, $(findstring clean, $(MAKECMDGOALS)))
-include $(OBJ_DIR)/worlddimsproxy.P
endif

$(OBJ_DIR)/worlddimsproxy.o : $(PWD)/worlddimsproxy.cpp $(PWD)/client_linux32_portal2.mak $(SRCROOT)/devtools/makefile_base_posix.mak
	$(PRE_COMPILE_FILE)
	$(COMPILE_FILE) $(POST_COMPILE_FILE)
