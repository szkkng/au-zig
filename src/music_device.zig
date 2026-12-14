const OSStatus = @import("mac_types.zig").OSStatus;
const MIDIEventList = @import("core_midi.zig").MIDIEventList;
const AudioComponentInstance = @import("audio_component.zig").AudioComponentInstance;
const AudioUnitParameterID = @import("au_component.zig").AudioUnitParameterID;
const AudioUnitParameterValue = @import("au_component.zig").AudioUnitParameterValue;

pub const MusicDeviceInstrumentID = u32;

pub const MusicDeviceStdNoteParams = extern struct {
    arg_count: u32,
    pitch: f32,
    velocity: f32,
};

pub const NoteParamsControlValue = extern struct {
    id: AudioUnitParameterID,
    value: AudioUnitParameterValue,
};

pub const MusicDeviceNoteParams = extern struct {
    arg_count: u32,
    pitch: f32,
    velocity: f32,
    controls: [1]NoteParamsControlValue,
};

pub const music_note_event = struct {
    pub const use_group_instrument: MusicDeviceInstrumentID = 0xFFFFFFFF;
    pub const unused: MusicDeviceInstrumentID = 0xFFFFFFFF;
};

pub const MusicDeviceGroupID = u32;

pub const NoteInstanceID = u32;

pub const MusicDeviceComponent = AudioComponentInstance;

pub extern fn MusicDeviceMIDIEvent(
    in_unit: MusicDeviceComponent,
    in_status: u32,
    in_data1: u32,
    in_data2: u32,
    in_offset_sample_frame: u32,
) OSStatus;

pub extern fn MusicDeviceSysEx(
    in_unit: MusicDeviceComponent,
    in_data: [*]const u8,
    in_length: u32,
) OSStatus;

pub extern fn MusicDeviceMIDIEventList(
    in_unit: MusicDeviceComponent,
    in_offset_sample_frame: u32,
    evt_list: *const MIDIEventList,
) OSStatus;

pub extern fn MusicDeviceStartNote(
    in_unit: MusicDeviceComponent,
    in_instrument: MusicDeviceInstrumentID,
    in_group_id: MusicDeviceGroupID,
    out_note_instance_id: *NoteInstanceID,
    in_offset_sample_frame: u32,
    in_params: *const MusicDeviceNoteParams,
) OSStatus;

pub extern fn MusicDeviceStopNote(
    in_unit: MusicDeviceComponent,
    in_group_id: MusicDeviceGroupID,
    in_note_instance_id: NoteInstanceID,
    in_offset_sample_frame: u32,
) OSStatus;

pub const music_device_range: i16 = 0x0100;
pub const music_device_midi_event_select: i16 = 0x0101;
pub const music_device_sys_ex_select: i16 = 0x0102;
pub const music_device_prepare_instrument_select: i16 = 0x0103;
pub const music_device_release_instrument_select: i16 = 0x0104;
pub const music_device_start_note_select: i16 = 0x0105;
pub const music_device_stop_note_select: i16 = 0x0106;
pub const music_device_midi_event_list_select: i16 = 0x0107;

pub const MusicDeviceMIDIEventProc = *const fn (
    self: *anyopaque,
    in_status: u32,
    in_data1: u32,
    in_data2: u32,
    in_offset_sample_frame: u32,
) callconv(.c) OSStatus;

pub const MusicDeviceSysExProc = *const fn (
    self: *anyopaque,
    in_data: [*]const u8,
    in_length: u32,
) callconv(.c) OSStatus;

pub const MusicDeviceStartNoteProc = *const fn (
    self: *anyopaque,
    in_instrument: MusicDeviceInstrumentID,
    in_group_id: MusicDeviceGroupID,
    out_note_instance_id: *NoteInstanceID,
    in_offset_sample_frame: u32,
    in_params: ?*const MusicDeviceNoteParams,
) callconv(.c) OSStatus;

pub const MusicDeviceStopNoteProc = *const fn (
    self: *anyopaque,
    in_group_id: MusicDeviceGroupID,
    in_note_instance_id: NoteInstanceID,
    in_offset_sample_frame: u32,
) callconv(.c) OSStatus;

pub extern fn MusicDevicePrepareInstrument(in_unit: MusicDeviceComponent, in_instrument: MusicDeviceInstrumentID) OSStatus;

pub extern fn MusicDeviceReleaseInstrument(in_unit: MusicDeviceComponent, in_instrument: MusicDeviceInstrumentID) OSStatus;
