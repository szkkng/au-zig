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
    abi.assertCompatible(c.AudioUnitRenderContext, au.AudioUnitRenderContext);
    abi.assertCompatible(c.AUEventSampleTime, au.AUEventSampleTime);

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
}
