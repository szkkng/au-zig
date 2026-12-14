const OSStatus = @import("mac_types.zig").OSStatus;
const Boolean = @import("mac_types.zig").Boolean;
const CFStringRef = @import("core_foundation.zig").CFStringRef;
const CFURLRef = @import("core_foundation.zig").CFURLRef;
const AudioTimeStamp = @import("core_audio_base_types.zig").AudioTimeStamp;
const MIDIPacketList = @import("core_midi.zig").MIDIPacketList;
const os_workgroup_t = @import("os_workgroup.zig").os_workgroup_t;
const AudioUnit = @import("au_component.zig").AudioUnit;
const AudioUnitScope = @import("au_component.zig").AudioUnitScope;
const AudioUnitParameterID = @import("au_component.zig").AudioUnitParameterID;
const AURenderCallback = @import("au_component.zig").AURenderCallback;

pub const au_preset_version_key = "version";
pub const au_preset_type_key = "type";
pub const au_preset_subtype_key = "subtype";
pub const au_preset_manufacturer_key = "manufacturer";
pub const au_preset_data_key = "data";
pub const au_preset_name_key = "name";
pub const au_preset_number_key = "preset-number";
pub const au_preset_render_quality_key = "render-quality";
pub const au_preset_cpu_load_key = "cpu-load";
pub const au_preset_element_name_key = "element-name";
pub const au_preset_external_file_refs = "file-references";
pub const au_preset_vst_data_key = "vstdata";
pub const au_preset_vst_preset_key = "vstpreset";
pub const au_preset_mas_data_key = "masdata";
pub const au_preset_part_key = "part";

pub const AudioUnitConnection = extern struct {
    source_audio_unit: ?AudioUnit,
    source_output_number: u32,
    dest_input_number: u32,
};

pub const AUChannelInfo = extern struct {
    in_channels: i16,
    out_channels: i16,
};

pub const AudioUnitExternalBuffer = extern struct {
    buffer: [*]u8,
    size: u32,
};

pub const AURenderCallbackStruct = extern struct {
    input_proc: ?AURenderCallback,
    input_proc_ref_con: ?*anyopaque,
};

pub const AUPreset = extern struct {
    preset_number: i32,
    preset_name: ?CFStringRef,
};

pub const render_quality = struct {
    pub const max: u32 = 127;
    pub const high: u32 = 96;
    pub const medium: u32 = 64;
    pub const low: u32 = 32;
    pub const min: u32 = 0;
};

pub const number_of_response_frequencies = 1024;

pub const AudioUnitFrequencyResponseBin = extern struct {
    frequency: f64,
    magnitude: f64,
};

pub const HostCallbackInfo = extern struct {
    host_user_data: ?*anyopaque,

    beat_and_tempo_proc: ?*const fn (
        in_host_user_data: ?*anyopaque,
        out_current_beat: ?*f64,
        out_current_tempo: ?*f64,
    ) callconv(.c) OSStatus,

    musical_time_location_proc: ?*const fn (
        in_host_user_data: ?*anyopaque,
        out_delta_sample_offset_to_next_beat: ?*u32,
        out_time_sig_numerator: ?*f32,
        out_time_sig_denominator: ?*u32,
        out_current_measure_down_beat: ?*f64,
    ) callconv(.c) OSStatus,

    transport_state_proc: ?*const fn (
        in_host_user_data: ?*anyopaque,
        out_is_playing: ?*Boolean,
        out_transport_state_changed: ?*Boolean,
        out_current_sample_in_time_line: ?*f64,
        out_is_cycling: ?*Boolean,
        out_cycle_start_beat: ?*f64,
        out_cycle_end_beat: ?*f64,
    ) callconv(.c) OSStatus,

    transport_state_proc2: ?*const fn (
        in_host_user_data: ?*anyopaque,
        out_is_playing: ?*Boolean,
        out_is_recording: ?*Boolean,
        out_transport_state_changed: ?*Boolean,
        out_current_sample_in_time_line: ?*f64,
        out_is_cycling: ?*Boolean,
        out_cycle_start_beat: ?*f64,
        out_cycle_end_beat: ?*f64,
    ) callconv(.c) OSStatus,
};

pub const AUDependentParameter = extern struct {
    scope: AudioUnitScope,
    parameter_id: AudioUnitParameterID,
};

pub const AudioUnitCocoaViewInfo = extern struct {
    cocoa_au_view_bundle_location: CFURLRef,
    cocoa_au_view_class: [1]CFStringRef,
};

pub const AUHostVersionIdentifier = extern struct {
    host_name: CFStringRef,
    host_version: u32,
};

pub const AUMIDIOutputCallbackStruct = extern struct {
    midi_output_callback: ?*const fn (
        user_data: ?*anyopaque,
        time_stamp: *const AudioTimeStamp,
        midi_out_num: u32,
        pktlist: *const MIDIPacketList,
    ) callconv(.c) OSStatus,

    user_data: ?*anyopaque,
};

pub const AUInputSamplesInOutputCallbackStruct = extern struct {
    input_to_output_callback: ?*const fn (
        in_ref_con: ?*anyopaque,
        in_output_time_stamp: *const AudioTimeStamp,
        in_input_sample: f64,
        in_number_input_samples: f64,
    ) callconv(.c) void,

    user_data: ?*anyopaque,
};

pub const AudioUnitRenderContext = extern struct {
    workgroup: ?os_workgroup_t,
    reserved: [6]u32,
};

pub const AURenderContextObserver = *anyopaque;

pub const AUEventSampleTime = i64;

pub const AUMIDIEventListBlock = *anyopaque;

pub const audio_unit_configuration_info = struct {
    pub const has_custom_view = "HasCustomView";
    pub const channel_configurations = "ChannelConfigurations";
    pub const initial_inputs = "InitialInputs";
    pub const initial_outputs = "InitialOutputs";
    pub const icon_url = "IconURL";
    pub const bus_count_writable = "BusCountWritable";
    pub const supported_channel_layout_tags = "SupportedChannelLayoutTags";
    pub const midi_protocol = "MIDIProtocol";
    pub const migrate_from_plugin = "MigrateFromPlugin";
    pub const available_architectures = "AvailableArchitectures";
};
