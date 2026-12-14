const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertCompatible(c.MusicDeviceInstrumentID, au.MusicDeviceInstrumentID);
    abi.assertCompatible(c.MusicDeviceStdNoteParams, au.MusicDeviceStdNoteParams);
    abi.assertCompatible(c.NoteParamsControlValue, au.NoteParamsControlValue);
    abi.assertCompatible(c.MusicDeviceNoteParams, au.MusicDeviceNoteParams);

    abi.assertEqual(c.kMusicNoteEvent_UseGroupInstrument, au.music_note_event.use_group_instrument);
    abi.assertEqual(c.kMusicNoteEvent_Unused, au.music_note_event.unused);

    abi.assertCompatible(c.MusicDeviceGroupID, au.MusicDeviceGroupID);
    abi.assertCompatible(c.NoteInstanceID, au.NoteInstanceID);
    abi.assertCompatible(c.MusicDeviceComponent, au.MusicDeviceComponent);

    abi.assertCompatible(@TypeOf(c.MusicDeviceMIDIEvent), @TypeOf(au.MusicDeviceMIDIEvent));
    abi.assertCompatible(@TypeOf(c.MusicDeviceSysEx), @TypeOf(au.MusicDeviceSysEx));
    abi.assertCompatible(@TypeOf(c.MusicDeviceMIDIEventList), @TypeOf(au.MusicDeviceMIDIEventList));
    abi.assertCompatible(@TypeOf(c.MusicDeviceStartNote), @TypeOf(au.MusicDeviceStartNote));
    abi.assertCompatible(@TypeOf(c.MusicDeviceStopNote), @TypeOf(au.MusicDeviceStopNote));

    abi.assertEqual(c.kMusicDeviceRange, au.music_device_range);
    abi.assertEqual(c.kMusicDeviceMIDIEventSelect, au.music_device_midi_event_select);
    abi.assertEqual(c.kMusicDeviceSysExSelect, au.music_device_sys_ex_select);
    abi.assertEqual(c.kMusicDevicePrepareInstrumentSelect, au.music_device_prepare_instrument_select);
    abi.assertEqual(c.kMusicDeviceReleaseInstrumentSelect, au.music_device_release_instrument_select);
    abi.assertEqual(c.kMusicDeviceStartNoteSelect, au.music_device_start_note_select);
    abi.assertEqual(c.kMusicDeviceStopNoteSelect, au.music_device_stop_note_select);
    abi.assertEqual(c.kMusicDeviceMIDIEventListSelect, au.music_device_midi_event_list_select);

    abi.assertCompatible(c.MusicDeviceMIDIEventProc, au.MusicDeviceMIDIEventProc);
    abi.assertCompatible(c.MusicDeviceSysExProc, au.MusicDeviceSysExProc);
    abi.assertCompatible(c.MusicDeviceStartNoteProc, au.MusicDeviceStartNoteProc);
    abi.assertCompatible(c.MusicDeviceStopNoteProc, au.MusicDeviceStopNoteProc);

    abi.assertCompatible(@TypeOf(c.MusicDevicePrepareInstrument), @TypeOf(au.MusicDevicePrepareInstrument));
    abi.assertCompatible(@TypeOf(c.MusicDeviceReleaseInstrument), @TypeOf(au.MusicDeviceReleaseInstrument));
}
