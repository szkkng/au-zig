const OSStatus = @import("mac_types.zig").OSStatus;
const Boolean = @import("mac_types.zig").Boolean;
const fourCharCode = @import("mac_types.zig").fourCharCode;
const CFStringRef = @import("core_foundation.zig").CFStringRef;
const CFURLRef = @import("core_foundation.zig").CFURLRef;
const AudioTimeStamp = @import("core_audio_base_types.zig").AudioTimeStamp;
const AudioClassDescription = @import("core_audio_base_types.zig").AudioClassDescription;
const MIDIPacketList = @import("core_midi.zig").MIDIPacketList;
const os_workgroup_t = @import("os_workgroup.zig").os_workgroup_t;
const AudioUnit = @import("au_component.zig").AudioUnit;
const AudioUnitScope = @import("au_component.zig").AudioUnitScope;
const AudioUnitElement = @import("au_component.zig").AudioUnitElement;
const AudioUnitParameterID = @import("au_component.zig").AudioUnitParameterID;
const AudioUnitParameterValue = @import("au_component.zig").AudioUnitParameterValue;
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

pub const AudioUnitParameterHistoryInfo = extern struct {
    updates_per_second: f32,
    history_duration_in_seconds: f32,
};

pub const AudioUnitRenderContext = extern struct {
    workgroup: ?os_workgroup_t,
    reserved: [6]u32,
};

pub const AURenderContextObserver = *anyopaque;

pub const AUEventSampleTime = i64;

pub const AUMIDIEventListBlock = *anyopaque;

pub const AudioUnitParameterUnit = enum(u32) {
    generic = 0,
    indexed = 1,
    boolean = 2,
    percent = 3,
    seconds = 4,
    sample_frames = 5,
    phase = 6,
    rate = 7,
    hertz = 8,
    cents = 9,
    relative_semi_tones = 10,
    midi_note_number = 11,
    midi_controller = 12,
    decibels = 13,
    linear_gain = 14,
    degrees = 15,
    equal_power_crossfade = 16,
    mixer_fader_curve1 = 17,
    pan = 18,
    meters = 19,
    absolute_cents = 20,
    octaves = 21,
    bpm = 22,
    beats = 23,
    milliseconds = 24,
    ratio = 25,
    custom_unit = 26,
    midi2_controller = 27,
    _,
};

pub const AudioUnitParameterOptions = bitpack struct(u32) {
    global: bool = false,
    input: bool = false,
    output: bool = false,
    group: bool = false,
    cf_name_release: bool = false,
    _5: u8 = 0,
    omit_from_presets: bool = false,
    plot_history: bool = false,
    meter_read_only: bool = false,
    display: Display = @fromBackingInt(0),
    _19: u1 = 0,
    has_clump: bool = false,
    values_have_strings: bool = false,
    display_logarithmic: bool = false,
    is_high_resolution: bool = false,
    non_real_time: bool = false,
    can_ramp: bool = false,
    expert_mode: bool = false,
    has_cf_name_string: bool = false,
    is_global_meta: bool = false,
    is_element_meta: bool = false,
    is_readable: bool = false,
    is_writable: bool = false,

    pub const Display = enum(u3) {
        square_root = 1,
        squared = 2,
        cubed = 3,
        cube_root = 4,
        exponential = 5,
        _,
    };

    pub const has_name: @This() = .{ .values_have_strings = true };

    const display_mask: u32 = (7 << 16) | (1 << 22);

    pub fn getDisplayType(self: AudioUnitParameterOptions) AudioUnitParameterOptions {
        return @fromBackingInt(@backingInt(self) & display_mask);
    }

    pub fn setDisplayType(self: AudioUnitParameterOptions, display_type: AudioUnitParameterOptions) AudioUnitParameterOptions {
        return @fromBackingInt((@backingInt(self) & ~display_mask) | @backingInt(display_type));
    }
};

pub const AudioUnitParameterInfo = extern struct {
    name: [52]u8,
    unit_name: ?CFStringRef,
    clump_id: u32,
    cf_name_string: ?CFStringRef,
    unit: AudioUnitParameterUnit,
    min_value: AudioUnitParameterValue,
    max_value: AudioUnitParameterValue,
    default_value: AudioUnitParameterValue,
    flags: AudioUnitParameterOptions,
};

pub const audio_unit_clump_id = struct {
    pub const system: u32 = 0;
};

pub const audio_unit_parameter_name = struct {
    pub const full: i32 = -1;
};

pub const AudioUnitParameterNameInfo = extern struct {
    in_id: AudioUnitParameterID,
    in_desired_length: i32,
    out_name: ?CFStringRef,
};

pub const AudioUnitParameterIDName = AudioUnitParameterNameInfo;

pub const AudioUnitParameterStringFromValue = extern struct {
    in_param_id: AudioUnitParameterID,
    in_value: ?*const AudioUnitParameterValue,
    out_string: ?CFStringRef,
};

pub const AudioUnitParameterValueFromString = extern struct {
    in_param_id: AudioUnitParameterID,
    in_string: CFStringRef,
    out_value: AudioUnitParameterValue,
};

pub const AudioUnitRemoteControlEvent = enum(u32) {
    toggle_play_pause = 1,
    toggle_record = 2,
    rewind = 3,
    _,
};

pub const AudioUnitRemoteControlEventListener = *anyopaque;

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

pub const AUParameterMIDIMappingFlags = bitpack struct(u32) {
    any_channel_flag: bool = false,
    any_note_flag: bool = false,
    sub_range: bool = false,
    toggle: bool = false,
    bipolar: bool = false,
    bipolar_on: bool = false,
    _: u26 = 0,
};

pub const AUParameterMIDIMapping = extern struct {
    scope: AudioUnitScope,
    element: AudioUnitElement,
    parameter_id: AudioUnitParameterID,
    flags: AUParameterMIDIMappingFlags,
    sub_range_min: AudioUnitParameterValue,
    sub_range_max: AudioUnitParameterValue,
    status: u8,
    data1: u8,
    reserved1: u8,
    reserved2: u8,
    reserved3: u32,
};

pub const music_device_sample_frame_mask = struct {
    pub const sample_offset: u32 = 0xFFFFFF;
    pub const is_scheduled: u32 = 0x01000000;
};

pub const OfflinePreflight = enum(u32) {
    not_required = 0,
    optional = 1,
    required = 2,
    _,
};

pub const AUDistanceAttenuationData = extern struct {
    in_number_of_pairs: u32,
    pairs: [1]extern struct {
        in_distance: f32,
        out_gain: f32,
    },
};

pub const OtherPluginFormat = enum(u32) {
    undefined = 0,
    mas = 1,
    vst = 2,
    au = 3,
    _,
};

pub const AudioUnitOtherPluginDesc = extern struct {
    format: OtherPluginFormat,
    plugin: AudioClassDescription,
};

pub const AudioUnitParameterValueTranslation = extern struct {
    other_desc: AudioUnitOtherPluginDesc,
    other_param_id: u32,
    other_value: f32,
    au_param_id: AudioUnitParameterID,
    au_value: AudioUnitParameterValue,
};

pub const AudioUnitPresetMAS_SettingData = extern struct {
    is_stock_setting: u32,
    setting_id: u32,
    data_len: u32,
    data: [1]u8,
};

pub const AudioUnitPresetMAS_Settings = extern struct {
    manufacturer_id: u32,
    effect_id: u32,
    variant_id: u32,
    settings_version: u32,
    number_of_settings: u32,
    settings: [1]AudioUnitPresetMAS_SettingData,
};

pub const AUNumVersion = extern struct {
    non_rel_rev: u8,
    stage: u8,
    minor_and_bug_rev: u8,
    major_rev: u8,
};

pub const AUHostIdentifier = extern struct {
    host_name: CFStringRef,
    host_version: AUNumVersion,
};

pub const audio_unit_src_algorithm = struct {
    pub const polyphase = fourCharCode("poly");
    pub const medium_quality = fourCharCode("csrc");
};

pub const AudioUnitMIDIControlMapping = extern struct {
    midi_nrpn: u16,
    midi_control: u8,
    scope: u8,
    element: AudioUnitElement,
    parameter: AudioUnitParameterID,
};

pub const AudioUnitParameterValueName = extern struct {
    in_param_id: AudioUnitParameterID,
    in_value: ?*const f32,
    out_name: ?CFStringRef,
};
