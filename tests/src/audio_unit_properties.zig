const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertEqualStrings(c.kAUPresetVersionKey, au.au_preset_version_key);
    abi.assertEqualStrings(c.kAUPresetTypeKey, au.au_preset_type_key);
    abi.assertEqualStrings(c.kAUPresetSubtypeKey, au.au_preset_subtype_key);
    abi.assertEqualStrings(c.kAUPresetManufacturerKey, au.au_preset_manufacturer_key);
    abi.assertEqualStrings(c.kAUPresetDataKey, au.au_preset_data_key);
    abi.assertEqualStrings(c.kAUPresetNameKey, au.au_preset_name_key);
    abi.assertEqualStrings(c.kAUPresetNumberKey, au.au_preset_number_key);
    abi.assertEqualStrings(c.kAUPresetRenderQualityKey, au.au_preset_render_quality_key);
    abi.assertEqualStrings(c.kAUPresetCPULoadKey, au.au_preset_cpu_load_key);
    abi.assertEqualStrings(c.kAUPresetElementNameKey, au.au_preset_element_name_key);
    abi.assertEqualStrings(c.kAUPresetExternalFileRefs, au.au_preset_external_file_refs);
    abi.assertEqualStrings(c.kAUPresetVSTDataKey, au.au_preset_vst_data_key);
    abi.assertEqualStrings(c.kAUPresetVSTPresetKey, au.au_preset_vst_preset_key);
    abi.assertEqualStrings(c.kAUPresetMASDataKey, au.au_preset_mas_data_key);
    abi.assertEqualStrings(c.kAUPresetPartKey, au.au_preset_part_key);

    abi.assertCompatible(c.AudioUnitConnection, au.AudioUnitConnection);
    abi.assertCompatible(c.AUChannelInfo, au.AUChannelInfo);
    abi.assertCompatible(c.AudioUnitExternalBuffer, au.AudioUnitExternalBuffer);
    abi.assertCompatible(c.AURenderCallbackStruct, au.AURenderCallbackStruct);
    abi.assertCompatible(c.AUPreset, au.AUPreset);

    abi.assertEqual(c.kRenderQuality_Max, au.render_quality.max);
    abi.assertEqual(c.kRenderQuality_High, au.render_quality.high);
    abi.assertEqual(c.kRenderQuality_Medium, au.render_quality.medium);
    abi.assertEqual(c.kRenderQuality_Low, au.render_quality.low);
    abi.assertEqual(c.kRenderQuality_Min, au.render_quality.min);

    abi.assertEqual(c.kNumberOfResponseFrequencies, au.number_of_response_frequencies);

    abi.assertCompatible(c.AudioUnitFrequencyResponseBin, au.AudioUnitFrequencyResponseBin);
    abi.assertCompatible(c.HostCallbackInfo, au.HostCallbackInfo);
    abi.assertCompatible(c.AUDependentParameter, au.AUDependentParameter);
    abi.assertCompatible(c.AudioUnitCocoaViewInfo, au.AudioUnitCocoaViewInfo);
    abi.assertCompatible(c.AUHostVersionIdentifier, au.AUHostVersionIdentifier);
    abi.assertCompatible(c.AUMIDIOutputCallbackStruct, au.AUMIDIOutputCallbackStruct);
    abi.assertCompatible(c.AUInputSamplesInOutputCallbackStruct, au.AUInputSamplesInOutputCallbackStruct);
    abi.assertCompatible(c.AudioUnitParameterHistoryInfo, au.AudioUnitParameterHistoryInfo);
    abi.assertCompatible(c.AudioUnitRenderContext, au.AudioUnitRenderContext);
    abi.assertCompatible(c.AUEventSampleTime, au.AUEventSampleTime);

    abi.assertEnum(c.AudioUnitParameterUnit, au.AudioUnitParameterUnit, .{
        .generic = c.kAudioUnitParameterUnit_Generic,
        .indexed = c.kAudioUnitParameterUnit_Indexed,
        .boolean = c.kAudioUnitParameterUnit_Boolean,
        .percent = c.kAudioUnitParameterUnit_Percent,
        .seconds = c.kAudioUnitParameterUnit_Seconds,
        .sample_frames = c.kAudioUnitParameterUnit_SampleFrames,
        .phase = c.kAudioUnitParameterUnit_Phase,
        .rate = c.kAudioUnitParameterUnit_Rate,
        .hertz = c.kAudioUnitParameterUnit_Hertz,
        .cents = c.kAudioUnitParameterUnit_Cents,
        .relative_semi_tones = c.kAudioUnitParameterUnit_RelativeSemiTones,
        .midi_note_number = c.kAudioUnitParameterUnit_MIDINoteNumber,
        .midi_controller = c.kAudioUnitParameterUnit_MIDIController,
        .decibels = c.kAudioUnitParameterUnit_Decibels,
        .linear_gain = c.kAudioUnitParameterUnit_LinearGain,
        .degrees = c.kAudioUnitParameterUnit_Degrees,
        .equal_power_crossfade = c.kAudioUnitParameterUnit_EqualPowerCrossfade,
        .mixer_fader_curve1 = c.kAudioUnitParameterUnit_MixerFaderCurve1,
        .pan = c.kAudioUnitParameterUnit_Pan,
        .meters = c.kAudioUnitParameterUnit_Meters,
        .absolute_cents = c.kAudioUnitParameterUnit_AbsoluteCents,
        .octaves = c.kAudioUnitParameterUnit_Octaves,
        .bpm = c.kAudioUnitParameterUnit_BPM,
        .beats = c.kAudioUnitParameterUnit_Beats,
        .milliseconds = c.kAudioUnitParameterUnit_Milliseconds,
        .ratio = c.kAudioUnitParameterUnit_Ratio,
        .custom_unit = c.kAudioUnitParameterUnit_CustomUnit,
        .midi2_controller = c.kAudioUnitParameterUnit_MIDI2Controller,
    });

    abi.assertCompatible(c.AudioUnitParameterOptions, au.AudioUnitParameterOptions);
    abi.assertEqual(c.kAudioUnitParameterFlag_Global, @backingInt(au.AudioUnitParameterOptions{ .global = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_Input, @backingInt(au.AudioUnitParameterOptions{ .input = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_Output, @backingInt(au.AudioUnitParameterOptions{ .output = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_Group, @backingInt(au.AudioUnitParameterOptions{ .group = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_CFNameRelease, @backingInt(au.AudioUnitParameterOptions{ .cf_name_release = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_OmitFromPresets, @backingInt(au.AudioUnitParameterOptions{ .omit_from_presets = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_PlotHistory, @backingInt(au.AudioUnitParameterOptions{ .plot_history = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_MeterReadOnly, @backingInt(au.AudioUnitParameterOptions{ .meter_read_only = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_DisplayMask, @backingInt(au.AudioUnitParameterOptions{ .display = @fromBackingInt(7), .display_logarithmic = true }));
    const display_scale_mask = c.kAudioUnitParameterFlag_DisplayMask & ~c.kAudioUnitParameterFlag_DisplayLogarithmic;
    abi.assertEqual(@popCount(display_scale_mask), @bitSizeOf(@FieldType(au.AudioUnitParameterOptions, "display")));
    abi.assertEqual(c.kAudioUnitParameterFlag_DisplaySquareRoot, @backingInt(au.AudioUnitParameterOptions{ .display = .square_root }));
    abi.assertEqual(c.kAudioUnitParameterFlag_DisplaySquared, @backingInt(au.AudioUnitParameterOptions{ .display = .squared }));
    abi.assertEqual(c.kAudioUnitParameterFlag_DisplayCubed, @backingInt(au.AudioUnitParameterOptions{ .display = .cubed }));
    abi.assertEqual(c.kAudioUnitParameterFlag_DisplayCubeRoot, @backingInt(au.AudioUnitParameterOptions{ .display = .cube_root }));
    abi.assertEqual(c.kAudioUnitParameterFlag_DisplayExponential, @backingInt(au.AudioUnitParameterOptions{ .display = .exponential }));
    abi.assertEqual(c.kAudioUnitParameterFlag_HasClump, @backingInt(au.AudioUnitParameterOptions{ .has_clump = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_ValuesHaveStrings, @backingInt(au.AudioUnitParameterOptions{ .values_have_strings = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_DisplayLogarithmic, @backingInt(au.AudioUnitParameterOptions{ .display_logarithmic = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_IsHighResolution, @backingInt(au.AudioUnitParameterOptions{ .is_high_resolution = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_NonRealTime, @backingInt(au.AudioUnitParameterOptions{ .non_real_time = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_CanRamp, @backingInt(au.AudioUnitParameterOptions{ .can_ramp = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_ExpertMode, @backingInt(au.AudioUnitParameterOptions{ .expert_mode = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_HasCFNameString, @backingInt(au.AudioUnitParameterOptions{ .has_cf_name_string = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_IsGlobalMeta, @backingInt(au.AudioUnitParameterOptions{ .is_global_meta = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_IsElementMeta, @backingInt(au.AudioUnitParameterOptions{ .is_element_meta = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_IsReadable, @backingInt(au.AudioUnitParameterOptions{ .is_readable = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_IsWritable, @backingInt(au.AudioUnitParameterOptions{ .is_writable = true }));
    abi.assertEqual(c.kAudioUnitParameterFlag_HasName, @backingInt(au.AudioUnitParameterOptions.has_name));

    abi.assertCompatible(c.AudioUnitParameterInfo, au.AudioUnitParameterInfo);

    abi.assertEqual(c.kAudioUnitClumpID_System, au.audio_unit_clump_id.system);

    const display_types = [_]au.AudioUnitParameterOptions{
        .{},
        .{ .display = .square_root },
        .{ .display = .squared },
        .{ .display = .cubed },
        .{ .display = .cube_root },
        .{ .display = .exponential },
        .{ .display_logarithmic = true },
    };
    for (display_types) |display_type| {
        var flags = display_type;
        flags.has_clump = true;
        flags.is_writable = true;
        abi.assertEqual(c.GetAudioUnitParameterDisplayType(@backingInt(flags)), @backingInt(flags.getDisplayType()));
        for (display_types) |new_type| {
            abi.assertEqual(c.SetAudioUnitParameterDisplayType(@backingInt(flags), @backingInt(new_type)), @backingInt(flags.setDisplayType(new_type)));
        }
    }

    abi.assertEqual(c.kAudioUnitParameterName_Full, au.audio_unit_parameter_name.full);

    abi.assertCompatible(c.AudioUnitParameterNameInfo, au.AudioUnitParameterNameInfo);
    abi.assertCompatible(c.AudioUnitParameterIDName, au.AudioUnitParameterIDName);
    abi.assertCompatible(c.AudioUnitParameterStringFromValue, au.AudioUnitParameterStringFromValue);
    abi.assertCompatible(c.AudioUnitParameterValueFromString, au.AudioUnitParameterValueFromString);

    abi.assertEnum(c.AudioUnitRemoteControlEvent, au.AudioUnitRemoteControlEvent, .{
        .toggle_play_pause = c.kAudioUnitRemoteControlEvent_TogglePlayPause,
        .toggle_record = c.kAudioUnitRemoteControlEvent_ToggleRecord,
        .rewind = c.kAudioUnitRemoteControlEvent_Rewind,
    });

    abi.assertEqualStrings(c.kAudioUnitConfigurationInfo_HasCustomView, au.audio_unit_configuration_info.has_custom_view);
    abi.assertEqualStrings(c.kAudioUnitConfigurationInfo_ChannelConfigurations, au.audio_unit_configuration_info.channel_configurations);
    abi.assertEqualStrings(c.kAudioUnitConfigurationInfo_InitialInputs, au.audio_unit_configuration_info.initial_inputs);
    abi.assertEqualStrings(c.kAudioUnitConfigurationInfo_InitialOutputs, au.audio_unit_configuration_info.initial_outputs);
    abi.assertEqualStrings(c.kAudioUnitConfigurationInfo_IconURL, au.audio_unit_configuration_info.icon_url);
    abi.assertEqualStrings(c.kAudioUnitConfigurationInfo_BusCountWritable, au.audio_unit_configuration_info.bus_count_writable);
    abi.assertEqualStrings(c.kAudioUnitConfigurationInfo_SupportedChannelLayoutTags, au.audio_unit_configuration_info.supported_channel_layout_tags);
    abi.assertEqualStrings(c.kAudioUnitConfigurationInfo_MIDIProtocol, au.audio_unit_configuration_info.midi_protocol);
    abi.assertEqualStrings(c.kAudioUnitConfigurationInfo_MigrateFromPlugin, au.audio_unit_configuration_info.migrate_from_plugin);
    abi.assertEqualStrings(c.kAudioUnitConfigurationInfo_AvailableArchitectures, au.audio_unit_configuration_info.available_architectures);

    abi.assertCompatible(c.AUParameterMIDIMappingFlags, au.AUParameterMIDIMappingFlags);
    abi.assertEqual(c.kAUParameterMIDIMapping_AnyChannelFlag, @backingInt(au.AUParameterMIDIMappingFlags{ .any_channel_flag = true }));
    abi.assertEqual(c.kAUParameterMIDIMapping_AnyNoteFlag, @backingInt(au.AUParameterMIDIMappingFlags{ .any_note_flag = true }));
    abi.assertEqual(c.kAUParameterMIDIMapping_SubRange, @backingInt(au.AUParameterMIDIMappingFlags{ .sub_range = true }));
    abi.assertEqual(c.kAUParameterMIDIMapping_Toggle, @backingInt(au.AUParameterMIDIMappingFlags{ .toggle = true }));
    abi.assertEqual(c.kAUParameterMIDIMapping_Bipolar, @backingInt(au.AUParameterMIDIMappingFlags{ .bipolar = true }));
    abi.assertEqual(c.kAUParameterMIDIMapping_Bipolar_On, @backingInt(au.AUParameterMIDIMappingFlags{ .bipolar_on = true }));

    abi.assertCompatible(c.AUParameterMIDIMapping, au.AUParameterMIDIMapping);

    abi.assertEqual(c.kMusicDeviceSampleFrameMask_SampleOffset, au.music_device_sample_frame_mask.sample_offset);
    abi.assertEqual(c.kMusicDeviceSampleFrameMask_IsScheduled, au.music_device_sample_frame_mask.is_scheduled);

    abi.assertEnum(c.UInt32, au.OfflinePreflight, .{
        .not_required = c.kOfflinePreflight_NotRequired,
        .optional = c.kOfflinePreflight_Optional,
        .required = c.kOfflinePreflight_Required,
    });

    abi.assertCompatible(c.AUDistanceAttenuationData, au.AUDistanceAttenuationData);

    abi.assertEnum(c.UInt32, au.OtherPluginFormat, .{
        .undefined = c.kOtherPluginFormat_Undefined,
        .mas = c.kOtherPluginFormat_kMAS,
        .vst = c.kOtherPluginFormat_kVST,
        .au = c.kOtherPluginFormat_AU,
    });

    abi.assertCompatible(c.AudioUnitOtherPluginDesc, au.AudioUnitOtherPluginDesc);
    abi.assertCompatible(c.AudioUnitParameterValueTranslation, au.AudioUnitParameterValueTranslation);
    abi.assertCompatible(c.AudioUnitPresetMAS_SettingData, au.AudioUnitPresetMAS_SettingData);
    abi.assertCompatible(c.AudioUnitPresetMAS_Settings, au.AudioUnitPresetMAS_Settings);

    abi.assertCompatible(c.AUNumVersion, au.AUNumVersion);
    abi.assertEqual(@offsetOf(c.AUNumVersion, "nonRelRev"), @offsetOf(au.AUNumVersion, "non_rel_rev"));
    abi.assertEqual(@offsetOf(c.AUNumVersion, "stage"), @offsetOf(au.AUNumVersion, "stage"));
    abi.assertEqual(@offsetOf(c.AUNumVersion, "minorAndBugRev"), @offsetOf(au.AUNumVersion, "minor_and_bug_rev"));
    abi.assertEqual(@offsetOf(c.AUNumVersion, "majorRev"), @offsetOf(au.AUNumVersion, "major_rev"));
    abi.assertCompatible(c.AUHostIdentifier, au.AUHostIdentifier);

    abi.assertEqual(c.kAudioUnitSRCAlgorithm_Polyphase, au.audio_unit_src_algorithm.polyphase);
    abi.assertEqual(c.kAudioUnitSRCAlgorithm_MediumQuality, au.audio_unit_src_algorithm.medium_quality);

    abi.assertCompatible(c.AudioUnitMIDIControlMapping, au.AudioUnitMIDIControlMapping);
    abi.assertEqual(@offsetOf(c.AudioUnitMIDIControlMapping, "midiNRPN"), @offsetOf(au.AudioUnitMIDIControlMapping, "midi_nrpn"));
    abi.assertEqual(@offsetOf(c.AudioUnitMIDIControlMapping, "midiControl"), @offsetOf(au.AudioUnitMIDIControlMapping, "midi_control"));
    abi.assertEqual(@offsetOf(c.AudioUnitMIDIControlMapping, "scope"), @offsetOf(au.AudioUnitMIDIControlMapping, "scope"));
    abi.assertEqual(@offsetOf(c.AudioUnitMIDIControlMapping, "element"), @offsetOf(au.AudioUnitMIDIControlMapping, "element"));
    abi.assertEqual(@offsetOf(c.AudioUnitMIDIControlMapping, "parameter"), @offsetOf(au.AudioUnitMIDIControlMapping, "parameter"));

    abi.assertCompatible(c.AudioUnitParameterValueName, au.AudioUnitParameterValueName);
    abi.assertEqual(?*const f32, @FieldType(au.AudioUnitParameterValueName, "in_value"));
    abi.assertEqual(?au.CFStringRef, @FieldType(au.AudioUnitParameterValueName, "out_name"));
}
