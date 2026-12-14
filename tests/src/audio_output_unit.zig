const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertCompatible(@TypeOf(c.AudioOutputUnitStart), @TypeOf(au.AudioOutputUnitStart));
    abi.assertCompatible(@TypeOf(c.AudioOutputUnitStop), @TypeOf(au.AudioOutputUnitStop));

    abi.assertEqual(c.kAudioOutputUnitRange, au.audio_output_unit_range);
    abi.assertEqual(c.kAudioOutputUnitStartSelect, au.audio_output_unit_start_select);
    abi.assertEqual(c.kAudioOutputUnitStopSelect, au.audio_output_unit_stop_select);

    abi.assertCompatible(c.AudioOutputUnitStartProc, au.AudioOutputUnitStartProc);
    abi.assertCompatible(c.AudioOutputUnitStopProc, au.AudioOutputUnitStopProc);
}
