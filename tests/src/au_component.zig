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

        .music_device_instrument_count = c.kMusicDeviceProperty_InstrumentCount,

        .src_algorithm = c.kAudioUnitProperty_SRCAlgorithm,
        .midi_control_mapping = c.kAudioUnitProperty_MIDIControlMapping,
        .current_preset = c.kAudioUnitProperty_CurrentPreset,
        .parameter_value_name = c.kAudioUnitProperty_ParameterValueName,
        .bus_count = c.kAudioUnitProperty_BusCount,
        .audio_offline_unit_input_size = c.kAudioOfflineUnitProperty_InputSize,
        .audio_offline_unit_output_size = c.kAudioOfflineUnitProperty_OutputSize,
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
