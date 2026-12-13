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

    abi.assertCompatible(c.AudioUnitPropertyID, au.AudioUnitPropertyID);
    abi.assertCompatible(c.AudioUnitScope, au.AudioUnitScope);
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
    abi.assertCompatible(c.AUInputSamplesInOutputCallback, au.AUInputSamplesInOutputCallback);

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
