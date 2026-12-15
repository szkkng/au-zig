const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertCompatible(c.AudioUnit, au.AudioUnit);

    abi.assertEqual(c.kAudioUnitType_Output, au.audio_unit_type.output);
    abi.assertEqual(c.kAudioUnitType_MusicDevice, au.audio_unit_type.music_device);
    abi.assertEqual(c.kAudioUnitType_MusicEffect, au.audio_unit_type.music_effect);
    abi.assertEqual(c.kAudioUnitType_FormatConverter, au.audio_unit_type.format_converter);
    abi.assertEqual(c.kAudioUnitType_Effect, au.audio_unit_type.effect);
    abi.assertEqual(c.kAudioUnitType_Mixer, au.audio_unit_type.mixer);
    abi.assertEqual(c.kAudioUnitType_Panner, au.audio_unit_type.panner);
    abi.assertEqual(c.kAudioUnitType_Generator, au.audio_unit_type.generator);
    abi.assertEqual(c.kAudioUnitType_OfflineEffect, au.audio_unit_type.offline_effect);
    abi.assertEqual(c.kAudioUnitType_MIDIProcessor, au.audio_unit_type.midi_processor);
    abi.assertEqual(c.kAudioUnitType_SpeechSynthesizer, au.audio_unit_type.speech_synthesizer);

    abi.assertEqual(c.kAudioUnitType_RemoteEffect, au.audio_unit_type.remote_effect);
    abi.assertEqual(c.kAudioUnitType_RemoteGenerator, au.audio_unit_type.remote_generator);
    abi.assertEqual(c.kAudioUnitType_RemoteInstrument, au.audio_unit_type.remote_instrument);
    abi.assertEqual(c.kAudioUnitType_RemoteMusicEffect, au.audio_unit_type.remote_music_effect);

    abi.assertEqual(c.kAudioUnitManufacturer_Apple, au.audio_unit_manufacturer.apple);

    abi.assertEqual(c.kAudioUnitSubType_GenericOutput, au.audio_unit_sub_type.generic_output);
    abi.assertEqual(c.kAudioUnitSubType_VoiceProcessingIO, au.audio_unit_sub_type.voice_processing_io);
    abi.assertEqual(c.kAudioUnitSubType_HALOutput, au.audio_unit_sub_type.hal_output);
    abi.assertEqual(c.kAudioUnitSubType_DefaultOutput, au.audio_unit_sub_type.default_output);
    abi.assertEqual(c.kAudioUnitSubType_SystemOutput, au.audio_unit_sub_type.system_output);

    abi.assertEqual(c.kAudioUnitSubType_DLSSynth, au.audio_unit_sub_type.dls_synth);
    abi.assertEqual(c.kAudioUnitSubType_Sampler, au.audio_unit_sub_type.sampler);
    abi.assertEqual(c.kAudioUnitSubType_MIDISynth, au.audio_unit_sub_type.midi_synth);

    abi.assertEqual(c.kAudioUnitSubType_AUConverter, au.audio_unit_sub_type.au_converter);
    abi.assertEqual(c.kAudioUnitSubType_Varispeed, au.audio_unit_sub_type.varispeed);
    abi.assertEqual(c.kAudioUnitSubType_DeferredRenderer, au.audio_unit_sub_type.deferred_renderer);
    abi.assertEqual(c.kAudioUnitSubType_Splitter, au.audio_unit_sub_type.splitter);
    abi.assertEqual(c.kAudioUnitSubType_MultiSplitter, au.audio_unit_sub_type.multi_splitter);
    abi.assertEqual(c.kAudioUnitSubType_Merger, au.audio_unit_sub_type.merger);
    abi.assertEqual(c.kAudioUnitSubType_NewTimePitch, au.audio_unit_sub_type.new_time_pitch);
    abi.assertEqual(c.kAudioUnitSubType_AUiPodTimeOther, au.audio_unit_sub_type.au_ipod_time_other);
    abi.assertEqual(c.kAudioUnitSubType_RoundTripAAC, au.audio_unit_sub_type.round_trip_aac);
    abi.assertEqual(c.kAudioUnitSubType_AUAudioMix, au.audio_unit_sub_type.au_audio_mix);
    abi.assertEqual(c.kAudioUnitSubType_TimePitch, au.audio_unit_sub_type.time_pitch);

    abi.assertEqual(c.kAudioUnitSubType_PeakLimiter, au.audio_unit_sub_type.peak_limiter);
    abi.assertEqual(c.kAudioUnitSubType_DynamicsProcessor, au.audio_unit_sub_type.dynamics_processor);
    abi.assertEqual(c.kAudioUnitSubType_LowPassFilter, au.audio_unit_sub_type.low_pass_filter);
    abi.assertEqual(c.kAudioUnitSubType_HighPassFilter, au.audio_unit_sub_type.high_pass_filter);
    abi.assertEqual(c.kAudioUnitSubType_BandPassFilter, au.audio_unit_sub_type.band_pass_filter);
    abi.assertEqual(c.kAudioUnitSubType_HighShelfFilter, au.audio_unit_sub_type.high_shelf_filter);
    abi.assertEqual(c.kAudioUnitSubType_LowShelfFilter, au.audio_unit_sub_type.low_shelf_filter);
    abi.assertEqual(c.kAudioUnitSubType_ParametricEQ, au.audio_unit_sub_type.parametric_eq);
    abi.assertEqual(c.kAudioUnitSubType_Distortion, au.audio_unit_sub_type.distortion);
    abi.assertEqual(c.kAudioUnitSubType_Delay, au.audio_unit_sub_type.delay);
    abi.assertEqual(c.kAudioUnitSubType_SampleDelay, au.audio_unit_sub_type.sample_delay);
    abi.assertEqual(c.kAudioUnitSubType_NBandEQ, au.audio_unit_sub_type.n_band_eq);
    abi.assertEqual(c.kAudioUnitSubType_Reverb2, au.audio_unit_sub_type.reverb2);
    abi.assertEqual(c.kAudioUnitSubType_AUSoundIsolation, au.audio_unit_sub_type.au_sound_isolation);
    abi.assertEqual(c.kAudioUnitSubType_GraphicEQ, au.audio_unit_sub_type.graphic_eq);
    abi.assertEqual(c.kAudioUnitSubType_MultiBandCompressor, au.audio_unit_sub_type.multi_band_compressor);
    abi.assertEqual(c.kAudioUnitSubType_MatrixReverb, au.audio_unit_sub_type.matrix_reverb);
    abi.assertEqual(c.kAudioUnitSubType_Pitch, au.audio_unit_sub_type.pitch);
    abi.assertEqual(c.kAudioUnitSubType_AUFilter, au.audio_unit_sub_type.au_filter);
    abi.assertEqual(c.kAudioUnitSubType_NetSend, au.audio_unit_sub_type.net_send);
    abi.assertEqual(c.kAudioUnitSubType_RogerBeep, au.audio_unit_sub_type.roger_beep);

    abi.assertEqual(c.kAudioUnitSubType_MultiChannelMixer, au.audio_unit_sub_type.multi_channel_mixer);
    abi.assertEqual(c.kAudioUnitSubType_MatrixMixer, au.audio_unit_sub_type.matrix_mixer);
    abi.assertEqual(c.kAudioUnitSubType_SpatialMixer, au.audio_unit_sub_type.spatial_mixer);
    abi.assertEqual(c.kAudioUnitSubType_StereoMixer, au.audio_unit_sub_type.stereo_mixer);
    abi.assertEqual(c.kAudioUnitSubType_3DMixer, au.audio_unit_sub_type.@"3d_mixer");

    abi.assertEqual(c.kAudioUnitSubType_SphericalHeadPanner, au.audio_unit_sub_type.spherical_head_panner);
    abi.assertEqual(c.kAudioUnitSubType_VectorPanner, au.audio_unit_sub_type.vector_panner);
    abi.assertEqual(c.kAudioUnitSubType_SoundFieldPanner, au.audio_unit_sub_type.sound_field_panner);
    abi.assertEqual(c.kAudioUnitSubType_HRTFPanner, au.audio_unit_sub_type.hrtf_panner);

    abi.assertEqual(c.kAudioUnitSubType_NetReceive, au.audio_unit_sub_type.net_receive);
    abi.assertEqual(c.kAudioUnitSubType_ScheduledSoundPlayer, au.audio_unit_sub_type.scheduled_sound_player);
    abi.assertEqual(c.kAudioUnitSubType_AudioFilePlayer, au.audio_unit_sub_type.audio_file_player);

    abi.assertCompatible(c.AudioUnitRenderActionFlags, au.AudioUnitRenderActionFlags);
    abi.assertEqual(c.kAudioUnitRenderAction_PreRender, @backingInt(au.AudioUnitRenderActionFlags{ .pre_render = true }));
    abi.assertEqual(c.kAudioUnitRenderAction_PostRender, @backingInt(au.AudioUnitRenderActionFlags{ .post_render = true }));
    abi.assertEqual(c.kAudioUnitRenderAction_OutputIsSilence, @backingInt(au.AudioUnitRenderActionFlags{ .output_is_silence = true }));
    abi.assertEqual(c.kAudioOfflineUnitRenderAction_Preflight, @backingInt(au.AudioUnitRenderActionFlags{ .offline_preflight = true }));
    abi.assertEqual(c.kAudioOfflineUnitRenderAction_Render, @backingInt(au.AudioUnitRenderActionFlags{ .offline_render = true }));
    abi.assertEqual(c.kAudioOfflineUnitRenderAction_Complete, @backingInt(au.AudioUnitRenderActionFlags{ .offline_complete = true }));
    abi.assertEqual(c.kAudioUnitRenderAction_PostRenderError, @backingInt(au.AudioUnitRenderActionFlags{ .post_render_error = true }));
    abi.assertEqual(c.kAudioUnitRenderAction_DoNotCheckRenderArgs, @backingInt(au.AudioUnitRenderActionFlags{ .do_not_check_render_args = true }));

    abi.assertEnum(c.AudioUnitPropertyID, au.AudioUnitPropertyID, .{
        .class_info = c.kAudioUnitProperty_ClassInfo,
        .make_connection = c.kAudioUnitProperty_MakeConnection,
        .sample_rate = c.kAudioUnitProperty_SampleRate,
        .parameter_list = c.kAudioUnitProperty_ParameterList,
        .parameter_info = c.kAudioUnitProperty_ParameterInfo,
        .cpu_load = c.kAudioUnitProperty_CPULoad,
        .stream_format = c.kAudioUnitProperty_StreamFormat,
        .element_count = c.kAudioUnitProperty_ElementCount,
        .latency = c.kAudioUnitProperty_Latency,
        .supported_num_channels = c.kAudioUnitProperty_SupportedNumChannels,
        .maximum_frames_per_slice = c.kAudioUnitProperty_MaximumFramesPerSlice,
        .parameter_value_strings = c.kAudioUnitProperty_ParameterValueStrings,
        .audio_channel_layout = c.kAudioUnitProperty_AudioChannelLayout,
        .tail_time = c.kAudioUnitProperty_TailTime,
        .bypass_effect = c.kAudioUnitProperty_BypassEffect,
        .last_render_error = c.kAudioUnitProperty_LastRenderError,
        .set_render_callback = c.kAudioUnitProperty_SetRenderCallback,
        .factory_presets = c.kAudioUnitProperty_FactoryPresets,
        .render_quality = c.kAudioUnitProperty_RenderQuality,
        .host_callbacks = c.kAudioUnitProperty_HostCallbacks,
        .in_place_processing = c.kAudioUnitProperty_InPlaceProcessing,
        .element_name = c.kAudioUnitProperty_ElementName,
        .supported_channel_layout_tags = c.kAudioUnitProperty_SupportedChannelLayoutTags,
        .present_preset = c.kAudioUnitProperty_PresentPreset,
        .dependent_parameters = c.kAudioUnitProperty_DependentParameters,
        .input_samples_in_output = c.kAudioUnitProperty_InputSamplesInOutput,
        .should_allocate_buffer = c.kAudioUnitProperty_ShouldAllocateBuffer,
        .frequency_response = c.kAudioUnitProperty_FrequencyResponse,
        .parameter_history_info = c.kAudioUnitProperty_ParameterHistoryInfo,
        .nick_name = c.kAudioUnitProperty_NickName,
        .offline_render = c.kAudioUnitProperty_OfflineRender,
        .parameter_id_name = c.kAudioUnitProperty_ParameterIDName,
        .parameter_string_from_value = c.kAudioUnitProperty_ParameterStringFromValue,
        .parameter_clump_name = c.kAudioUnitProperty_ParameterClumpName,
        .parameter_value_from_string = c.kAudioUnitProperty_ParameterValueFromString,
        .context_name = c.kAudioUnitProperty_ContextName,
        .presentation_latency = c.kAudioUnitProperty_PresentationLatency,
        .class_info_from_document = c.kAudioUnitProperty_ClassInfoFromDocument,
        .request_view_controller = c.kAudioUnitProperty_RequestViewController,
        .parameters_for_overview = c.kAudioUnitProperty_ParametersForOverview,
        .supports_mpe = c.kAudioUnitProperty_SupportsMPE,
        .render_context_observer = c.kAudioUnitProperty_RenderContextObserver,
        .last_render_sample_time = c.kAudioUnitProperty_LastRenderSampleTime,
        .loaded_out_of_process = c.kAudioUnitProperty_LoadedOutOfProcess,
        .fast_dispatch = c.kAudioUnitProperty_FastDispatch,
        .set_external_buffer = c.kAudioUnitProperty_SetExternalBuffer,
        .get_ui_component_list = c.kAudioUnitProperty_GetUIComponentList,
        .cocoa_ui = c.kAudioUnitProperty_CocoaUI,
        .icon_location = c.kAudioUnitProperty_IconLocation,
        .au_host_identifier = c.kAudioUnitProperty_AUHostIdentifier,
        .midi_output_callback_info = c.kAudioUnitProperty_MIDIOutputCallbackInfo,
        .midi_output_callback = c.kAudioUnitProperty_MIDIOutputCallback,
        .midi_output_event_list_callback = c.kAudioUnitProperty_MIDIOutputEventListCallback,
        .audio_unit_midi_protocol = c.kAudioUnitProperty_AudioUnitMIDIProtocol,
        .host_midi_protocol = c.kAudioUnitProperty_HostMIDIProtocol,
        .midi_output_buffer_size_hint = c.kAudioUnitProperty_MIDIOutputBufferSizeHint,

        .remote_control_event_listener = c.kAudioUnitProperty_RemoteControlEventListener,
        .is_inter_app_connected = c.kAudioUnitProperty_IsInterAppConnected,
        .peer_url = c.kAudioUnitProperty_PeerURL,

        .all_parameter_midi_mappings = c.kAudioUnitProperty_AllParameterMIDIMappings,
        .add_parameter_midi_mapping = c.kAudioUnitProperty_AddParameterMIDIMapping,
        .remove_parameter_midi_mapping = c.kAudioUnitProperty_RemoveParameterMIDIMapping,
        .hot_map_parameter_midi_mapping = c.kAudioUnitProperty_HotMapParameterMIDIMapping,

        .music_device_midixml_names = c.kMusicDeviceProperty_MIDIXMLNames,
        .music_device_part_group = c.kMusicDeviceProperty_PartGroup,
        .music_device_dual_scheduling_mode = c.kMusicDeviceProperty_DualSchedulingMode,
        .music_device_supports_start_stop_note = c.kMusicDeviceProperty_SupportsStartStopNote,

        .offline_input_size = c.kAudioUnitOfflineProperty_InputSize,
        .offline_output_size = c.kAudioUnitOfflineProperty_OutputSize,
        .offline_start_offset = c.kAudioUnitOfflineProperty_StartOffset,
        .offline_preflight_requirements = c.kAudioUnitOfflineProperty_PreflightRequirements,
        .offline_preflight_name = c.kAudioUnitOfflineProperty_PreflightName,

        .distance_attenuation_data = c.kAudioUnitProperty_DistanceAttenuationData,

        .migrate_from_plugin = c.kAudioUnitMigrateProperty_FromPlugin,
        .migrate_old_automation = c.kAudioUnitMigrateProperty_OldAutomation,

        .sample_rate_converter_complexity = c.kAudioUnitProperty_SampleRateConverterComplexity,

        .output_current_device = c.kAudioOutputUnitProperty_CurrentDevice,
        .output_is_running = c.kAudioOutputUnitProperty_IsRunning,
        .output_channel_map = c.kAudioOutputUnitProperty_ChannelMap,
        .output_enable_io = c.kAudioOutputUnitProperty_EnableIO,
        .output_start_time = c.kAudioOutputUnitProperty_StartTime,
        .output_set_input_callback = c.kAudioOutputUnitProperty_SetInputCallback,
        .output_has_io = c.kAudioOutputUnitProperty_HasIO,
        .output_start_timestamps_at_zero = c.kAudioOutputUnitProperty_StartTimestampsAtZero,
        .output_os_workgroup = c.kAudioOutputUnitProperty_OSWorkgroup,

        .output_midi_callbacks = c.kAudioOutputUnitProperty_MIDICallbacks,
        .output_host_receives_remote_control_events = c.kAudioOutputUnitProperty_HostReceivesRemoteControlEvents,
        .output_remote_control_to_host = c.kAudioOutputUnitProperty_RemoteControlToHost,
        .output_host_transport_state = c.kAudioOutputUnitProperty_HostTransportState,
        .output_node_component_description = c.kAudioOutputUnitProperty_NodeComponentDescription,

        .au_voice_io_bypass_voice_processing = c.kAUVoiceIOProperty_BypassVoiceProcessing,
        .au_voice_io_voice_processing_enable_agc = c.kAUVoiceIOProperty_VoiceProcessingEnableAGC,
        .au_voice_io_mute_output = c.kAUVoiceIOProperty_MuteOutput,
        .au_voice_io_muted_speech_activity_event_listener = c.kAUVoiceIOProperty_MutedSpeechActivityEventListener,
        .au_voice_io_other_audio_ducking_configuration = c.kAUVoiceIOProperty_OtherAudioDuckingConfiguration,
        .au_voice_io_voice_processing_quality = c.kAUVoiceIOProperty_VoiceProcessingQuality,

        .au_n_band_eq_number_of_bands = c.kAUNBandEQProperty_NumberOfBands,
        .au_n_band_eq_max_number_of_bands = c.kAUNBandEQProperty_MaxNumberOfBands,
        .au_n_band_eq_biquad_coefficients = c.kAUNBandEQProperty_BiquadCoefficients,

        .metering_mode = c.kAudioUnitProperty_MeteringMode,
        .matrix_levels = c.kAudioUnitProperty_MatrixLevels,
        .matrix_dimensions = c.kAudioUnitProperty_MatrixDimensions,
        .meter_clipping = c.kAudioUnitProperty_MeterClipping,
        .input_anchor_time_stamp = c.kAudioUnitProperty_InputAnchorTimeStamp,

        .reverb_room_type = c.kAudioUnitProperty_ReverbRoomType,
        .uses_internal_reverb = c.kAudioUnitProperty_UsesInternalReverb,
        .spatialization_algorithm = c.kAudioUnitProperty_SpatializationAlgorithm,
        .spatial_mixer_rendering_flags = c.kAudioUnitProperty_SpatialMixerRenderingFlags,
        .spatial_mixer_source_mode = c.kAudioUnitProperty_SpatialMixerSourceMode,
        .spatial_mixer_distance_params = c.kAudioUnitProperty_SpatialMixerDistanceParams,
        .spatial_mixer_attenuation_curve = c.kAudioUnitProperty_SpatialMixerAttenuationCurve,
        .spatial_mixer_output_type = c.kAudioUnitProperty_SpatialMixerOutputType,
        .spatial_mixer_point_source_in_head_mode = c.kAudioUnitProperty_SpatialMixerPointSourceInHeadMode,
        .spatial_mixer_enable_head_tracking = c.kAudioUnitProperty_SpatialMixerEnableHeadTracking,
        .spatial_mixer_personalized_hrtf_mode = c.kAudioUnitProperty_SpatialMixerPersonalizedHRTFMode,
        .spatial_mixer_any_input_is_using_personalized_hrtf = c.kAudioUnitProperty_SpatialMixerAnyInputIsUsingPersonalizedHRTF,

        .au_audio_mix_spatial_audio_mix_metadata = c.kAUAudioMixProperty_SpatialAudioMixMetadata,
        .au_audio_mix_enable_spatialization = c.kAUAudioMixProperty_EnableSpatialization,

        .@"3d_mixer_distance_params" = c.kAudioUnitProperty_3DMixerDistanceParams,
        .@"3d_mixer_attenuation_curve" = c.kAudioUnitProperty_3DMixerAttenuationCurve,
        .doppler_shift = c.kAudioUnitProperty_DopplerShift,
        .@"3d_mixer_rendering_flags" = c.kAudioUnitProperty_3DMixerRenderingFlags,
        .@"3d_mixer_distance_atten" = c.kAudioUnitProperty_3DMixerDistanceAtten,
        .reverb_preset = c.kAudioUnitProperty_ReverbPreset,

        .schedule_audio_slice = c.kAudioUnitProperty_ScheduleAudioSlice,
        .schedule_start_time_stamp = c.kAudioUnitProperty_ScheduleStartTimeStamp,
        .current_play_time = c.kAudioUnitProperty_CurrentPlayTime,

        .scheduled_file_ids = c.kAudioUnitProperty_ScheduledFileIDs,
        .scheduled_file_region = c.kAudioUnitProperty_ScheduledFileRegion,
        .scheduled_file_prime = c.kAudioUnitProperty_ScheduledFilePrime,
        .scheduled_file_buffer_size_frames = c.kAudioUnitProperty_ScheduledFileBufferSizeFrames,
        .scheduled_file_number_buffers = c.kAudioUnitProperty_ScheduledFileNumberBuffers,

        .music_device_uses_internal_reverb = c.kMusicDeviceProperty_UsesInternalReverb,
        .music_device_sound_bank_data = c.kMusicDeviceProperty_SoundBankData,
        .music_device_stream_from_disk = c.kMusicDeviceProperty_StreamFromDisk,
        .music_device_sound_bank_fs_ref = c.kMusicDeviceProperty_SoundBankFSRef,
        .music_device_instrument_name = c.kMusicDeviceProperty_InstrumentName,
        .music_device_instrument_number = c.kMusicDeviceProperty_InstrumentNumber,
        .music_device_instrument_count = c.kMusicDeviceProperty_InstrumentCount,
        .music_device_bank_name = c.kMusicDeviceProperty_BankName,
        .music_device_sound_bank_url = c.kMusicDeviceProperty_SoundBankURL,

        .au_midi_synth_enable_preload = c.kAUMIDISynthProperty_EnablePreload,

        .au_sampler_load_instrument = c.kAUSamplerProperty_LoadInstrument,
        .au_sampler_load_audio_files = c.kAUSamplerProperty_LoadAudioFiles,

        .deferred_renderer_pull_size = c.kAudioUnitProperty_DeferredRendererPullSize,
        .deferred_renderer_extra_latency = c.kAudioUnitProperty_DeferredRendererExtraLatency,
        .deferred_renderer_wait_frames = c.kAudioUnitProperty_DeferredRendererWaitFrames,

        .au_net_receive_hostname = c.kAUNetReceiveProperty_Hostname,
        .au_net_receive_password = c.kAUNetReceiveProperty_Password,

        .au_net_send_port_num = c.kAUNetSendProperty_PortNum,
        .au_net_send_transmission_format = c.kAUNetSendProperty_TransmissionFormat,
        .au_net_send_transmission_format_index = c.kAUNetSendProperty_TransmissionFormatIndex,
        .au_net_send_service_name = c.kAUNetSendProperty_ServiceName,
        .au_net_send_disconnect = c.kAUNetSendProperty_Disconnect,
        .au_net_send_password = c.kAUNetSendProperty_Password,

        .src_algorithm = c.kAudioUnitProperty_SRCAlgorithm,
        .midi_control_mapping = c.kAudioUnitProperty_MIDIControlMapping,
        .current_preset = c.kAudioUnitProperty_CurrentPreset,
        .parameter_value_name = c.kAudioUnitProperty_ParameterValueName,
        .bus_count = c.kAudioUnitProperty_BusCount,
        .audio_offline_unit_input_size = c.kAudioOfflineUnitProperty_InputSize,
        .audio_offline_unit_output_size = c.kAudioOfflineUnitProperty_OutputSize,

        .music_device_group_output_bus = c.kMusicDeviceProperty_GroupOutputBus,
        .music_device_sound_bank_fs_spec = c.kMusicDeviceProperty_SoundBankFSSpec,
        .panner_mode = c.kAudioUnitProperty_PannerMode,
        .speaker_configuration = c.kAudioUnitProperty_SpeakerConfiguration,

        .au_sampler_load_preset_from_bank = c.kAUSamplerProperty_LoadPresetFromBank,
        .au_sampler_bank_and_preset = c.kAUSamplerProperty_BankAndPreset,
    });

    abi.assertEnum(c.AudioUnitScope, au.AudioUnitScope, .{
        .global = c.kAudioUnitScope_Global,
        .input = c.kAudioUnitScope_Input,
        .output = c.kAudioUnitScope_Output,
        .group = c.kAudioUnitScope_Group,
        .part = c.kAudioUnitScope_Part,
        .note = c.kAudioUnitScope_Note,
        .layer = c.kAudioUnitScope_Layer,
        .layer_item = c.kAudioUnitScope_LayerItem,
    });

    abi.assertCompatible(c.AudioUnitElement, au.AudioUnitElement);
    abi.assertCompatible(c.AudioUnitParameterID, au.AudioUnitParameterID);
    abi.assertCompatible(c.AudioUnitParameterValue, au.AudioUnitParameterValue);

    abi.assertEnum(c.AUParameterEventType, au.AUParameterEventType, .{
        .immediate = c.kParameterEvent_Immediate,
        .ramped = c.kParameterEvent_Ramped,
    });

    abi.assertCompatible(c.AudioUnitParameterEvent, au.AudioUnitParameterEvent);
    abi.assertCompatible(c.AudioUnitParameter, au.AudioUnitParameter);
    abi.assertCompatible(c.AudioUnitProperty, au.AudioUnitProperty);

    abi.assertCompatible(c.AURenderCallback, au.AURenderCallback);
    abi.assertCompatible(c.AudioUnitPropertyListenerProc, au.AudioUnitPropertyListenerProc);

    abi.assertCompatible(@TypeOf(c.kAudioComponentRegistrationsChangedNotification), @TypeOf(au.kAudioComponentRegistrationsChangedNotification));
    abi.assertCompatible(@TypeOf(c.kAudioComponentInstanceInvalidationNotification), @TypeOf(au.kAudioComponentInstanceInvalidationNotification));

    abi.assertCompatible(@TypeOf(c.AudioUnitInitialize), @TypeOf(au.AudioUnitInitialize));
    abi.assertCompatible(@TypeOf(c.AudioUnitUninitialize), @TypeOf(au.AudioUnitUninitialize));
    abi.assertCompatible(@TypeOf(c.AudioUnitGetPropertyInfo), @TypeOf(au.AudioUnitGetPropertyInfo));
    abi.assertCompatible(@TypeOf(c.AudioUnitGetProperty), @TypeOf(au.AudioUnitGetProperty));
    abi.assertCompatible(@TypeOf(c.AudioUnitSetProperty), @TypeOf(au.AudioUnitSetProperty));
    abi.assertCompatible(@TypeOf(c.AudioUnitAddPropertyListener), @TypeOf(au.AudioUnitAddPropertyListener));
    abi.assertCompatible(@TypeOf(c.AudioUnitRemovePropertyListenerWithUserData), @TypeOf(au.AudioUnitRemovePropertyListenerWithUserData));
    abi.assertCompatible(@TypeOf(c.AudioUnitAddRenderNotify), @TypeOf(au.AudioUnitAddRenderNotify));
    abi.assertCompatible(@TypeOf(c.AudioUnitRemoveRenderNotify), @TypeOf(au.AudioUnitRemoveRenderNotify));
    abi.assertCompatible(@TypeOf(c.AudioUnitGetParameter), @TypeOf(au.AudioUnitGetParameter));
    abi.assertCompatible(@TypeOf(c.AudioUnitSetParameter), @TypeOf(au.AudioUnitSetParameter));
    abi.assertCompatible(@TypeOf(c.AudioUnitScheduleParameters), @TypeOf(au.AudioUnitScheduleParameters));
    abi.assertCompatible(@TypeOf(c.AudioUnitRender), @TypeOf(au.AudioUnitRender));
    abi.assertCompatible(@TypeOf(c.AudioUnitProcess), @TypeOf(au.AudioUnitProcess));
    abi.assertCompatible(@TypeOf(c.AudioUnitProcessMultiple), @TypeOf(au.AudioUnitProcessMultiple));
    abi.assertCompatible(@TypeOf(c.AudioUnitReset), @TypeOf(au.AudioUnitReset));
    abi.assertCompatible(@TypeOf(c.AudioUnitExtensionSetComponentList), @TypeOf(au.AudioUnitExtensionSetComponentList));
    abi.assertCompatible(@TypeOf(c.AudioUnitExtensionCopyComponentList), @TypeOf(au.AudioUnitExtensionCopyComponentList));

    abi.assertEqual(c.kAudioUnitRange, au.audio_unit_range);
    abi.assertEqual(c.kAudioUnitInitializeSelect, au.audio_unit_initialize_select);
    abi.assertEqual(c.kAudioUnitUninitializeSelect, au.audio_unit_uninitialize_select);
    abi.assertEqual(c.kAudioUnitGetPropertyInfoSelect, au.audio_unit_get_property_info_select);
    abi.assertEqual(c.kAudioUnitGetPropertySelect, au.audio_unit_get_property_select);
    abi.assertEqual(c.kAudioUnitSetPropertySelect, au.audio_unit_set_property_select);
    abi.assertEqual(c.kAudioUnitAddPropertyListenerSelect, au.audio_unit_add_property_listener_select);
    abi.assertEqual(c.kAudioUnitRemovePropertyListenerSelect, au.audio_unit_remove_property_listener_select);
    abi.assertEqual(c.kAudioUnitRemovePropertyListenerWithUserDataSelect, au.audio_unit_remove_property_listener_with_user_data_select);
    abi.assertEqual(c.kAudioUnitAddRenderNotifySelect, au.audio_unit_add_render_notify_select);
    abi.assertEqual(c.kAudioUnitRemoveRenderNotifySelect, au.audio_unit_remove_render_notify_select);
    abi.assertEqual(c.kAudioUnitGetParameterSelect, au.audio_unit_get_parameter_select);
    abi.assertEqual(c.kAudioUnitSetParameterSelect, au.audio_unit_set_parameter_select);
    abi.assertEqual(c.kAudioUnitScheduleParametersSelect, au.audio_unit_schedule_parameters_select);
    abi.assertEqual(c.kAudioUnitRenderSelect, au.audio_unit_render_select);
    abi.assertEqual(c.kAudioUnitResetSelect, au.audio_unit_reset_select);
    abi.assertEqual(c.kAudioUnitComplexRenderSelect, au.audio_unit_complex_render_select);
    abi.assertEqual(c.kAudioUnitProcessSelect, au.audio_unit_process_select);
    abi.assertEqual(c.kAudioUnitProcessMultipleSelect, au.audio_unit_process_multiple_select);

    abi.assertCompatible(c.AudioUnitInitializeProc, au.AudioUnitInitializeProc);
    abi.assertCompatible(c.AudioUnitUninitializeProc, au.AudioUnitUninitializeProc);
    abi.assertCompatible(c.AudioUnitGetPropertyInfoProc, au.AudioUnitGetPropertyInfoProc);
    abi.assertCompatible(c.AudioUnitGetPropertyProc, au.AudioUnitGetPropertyProc);
    abi.assertCompatible(c.AudioUnitSetPropertyProc, au.AudioUnitSetPropertyProc);
    abi.assertCompatible(c.AudioUnitAddPropertyListenerProc, au.AudioUnitAddPropertyListenerProc);
    abi.assertCompatible(c.AudioUnitRemovePropertyListenerProc, au.AudioUnitRemovePropertyListenerProc);
    abi.assertCompatible(c.AudioUnitRemovePropertyListenerWithUserDataProc, au.AudioUnitRemovePropertyListenerWithUserDataProc);
    abi.assertCompatible(c.AudioUnitAddRenderNotifyProc, au.AudioUnitAddRenderNotifyProc);
    abi.assertCompatible(c.AudioUnitRemoveRenderNotifyProc, au.AudioUnitRemoveRenderNotifyProc);
    abi.assertCompatible(c.AudioUnitScheduleParametersProc, au.AudioUnitScheduleParametersProc);
    abi.assertCompatible(c.AudioUnitResetProc, au.AudioUnitResetProc);
    abi.assertCompatible(c.AudioUnitComplexRenderProc, au.AudioUnitComplexRenderProc);
    abi.assertCompatible(c.AudioUnitProcessProc, au.AudioUnitProcessProc);
    abi.assertCompatible(c.AudioUnitProcessMultipleProc, au.AudioUnitProcessMultipleProc);
    abi.assertCompatible(c.AudioUnitGetParameterProc, au.AudioUnitGetParameterProc);
    abi.assertCompatible(c.AudioUnitSetParameterProc, au.AudioUnitSetParameterProc);
    abi.assertCompatible(c.AudioUnitRenderProc, au.AudioUnitRenderProc);
}
