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
}
