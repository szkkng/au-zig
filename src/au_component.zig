const OSStatus = @import("mac_types.zig").OSStatus;
const Boolean = @import("mac_types.zig").Boolean;
const fourCharCode = @import("mac_types.zig").fourCharCode;
const AudioBufferList = @import("core_audio_base_types.zig").AudioBufferList;
const AudioStreamPacketDescription = @import("core_audio_base_types.zig").AudioStreamPacketDescription;
const AudioTimeStamp = @import("core_audio_base_types.zig").AudioTimeStamp;
const CFStringRef = @import("core_foundation.zig").CFStringRef;
const CFArrayRef = @import("core_foundation.zig").CFArrayRef;
const AudioComponentInstance = @import("audio_component.zig").AudioComponentInstance;

pub const AudioUnit = AudioComponentInstance;

pub const audio_unit_type = struct {
    pub const output = fourCharCode("auou");
    pub const music_device = fourCharCode("aumu");
    pub const music_effect = fourCharCode("aumf");
    pub const format_converter = fourCharCode("aufc");
    pub const effect = fourCharCode("aufx");
    pub const mixer = fourCharCode("aumx");
    pub const panner = fourCharCode("aupn");
    pub const generator = fourCharCode("augn");
    pub const offline_effect = fourCharCode("auol");
    pub const midi_processor = fourCharCode("aumi");
    pub const speech_synthesizer = fourCharCode("ausp");

    pub const remote_effect = fourCharCode("aurx");
    pub const remote_generator = fourCharCode("aurg");
    pub const remote_instrument = fourCharCode("auri");
    pub const remote_music_effect = fourCharCode("aurm");
};

pub const AudioUnitRenderActionFlags = bitpack struct(u32) {
    _0: u2 = 0,
    pre_render: bool = false,
    post_render: bool = false,
    output_is_silence: bool = false,
    offline_preflight: bool = false,
    offline_render: bool = false,
    offline_complete: bool = false,
    post_render_error: bool = false,
    do_not_check_render_args: bool = false,
    _: u22 = 0,
};

pub const AudioUnitPropertyID = enum(u32) {
    class_info = 0,
    make_connection = 1,
    sample_rate = 2,
    parameter_list = 3,
    parameter_info = 4,
    cpu_load = 6,
    stream_format = 8,
    element_count = 11,
    latency = 12,
    supported_num_channels = 13,
    maximum_frames_per_slice = 14,
    parameter_value_strings = 16,
    audio_channel_layout = 19,
    tail_time = 20,
    bypass_effect = 21,
    last_render_error = 22,
    set_render_callback = 23,
    factory_presets = 24,
    render_quality = 26,
    host_callbacks = 27,
    in_place_processing = 29,
    element_name = 30,
    supported_channel_layout_tags = 32,
    present_preset = 36,
    dependent_parameters = 45,
    input_samples_in_output = 49,
    should_allocate_buffer = 51,
    frequency_response = 52,
    parameter_history_info = 53,
    nick_name = 54,
    offline_render = 37,
    parameter_id_name = 34,
    parameter_string_from_value = 33,
    parameter_clump_name = 35,
    parameter_value_from_string = 38,
    context_name = 25,
    presentation_latency = 40,
    class_info_from_document = 50,
    request_view_controller = 56,
    parameters_for_overview = 57,
    supports_mpe = 58,
    render_context_observer = 60,
    last_render_sample_time = 61,
    loaded_out_of_process = 62,
    fast_dispatch = 5,
    set_external_buffer = 15,
    get_ui_component_list = 18,
    cocoa_ui = 31,
    icon_location = 39,
    au_host_identifier = 46,
    midi_output_callback_info = 47,
    midi_output_callback = 48,
    midi_output_event_list_callback = 63,
    audio_unit_midi_protocol = 64,
    host_midi_protocol = 65,
    midi_output_buffer_size_hint = 66,

    remote_control_event_listener = 100,
    is_inter_app_connected = 101,
    peer_url = 102,

    all_parameter_midi_mappings = 41,
    add_parameter_midi_mapping = 42,
    remove_parameter_midi_mapping = 43,
    hot_map_parameter_midi_mapping = 44,

    music_device_midixml_names = 1006,
    music_device_part_group = 1010,
    music_device_dual_scheduling_mode = 1013,
    music_device_supports_start_stop_note = 1014,

    offline_input_size = 3020,
    offline_output_size = 3021,
    offline_start_offset = 3022,
    offline_preflight_requirements = 3023,
    offline_preflight_name = 3024,

    distance_attenuation_data = 3600,

    migrate_from_plugin = 4000,
    migrate_old_automation = 4001,

    music_device_instrument_count = 1000,

    src_algorithm = 9,
    midi_control_mapping = 17,
    current_preset = 28,
    _,

    pub const parameter_value_name: @This() = .parameter_string_from_value;
    pub const bus_count: @This() = .element_count;
    pub const audio_offline_unit_input_size: @This() = .offline_input_size;
    pub const audio_offline_unit_output_size: @This() = .offline_output_size;
};

pub const AudioUnitScope = enum(u32) {
    global = 0,
    input = 1,
    output = 2,
    group = 3,
    part = 4,
    note = 5,
    layer = 6,
    layer_item = 7,
    _,
};

pub const AudioUnitElement = u32;
pub const AudioUnitParameterID = u32;
pub const AudioUnitParameterValue = f32;

pub const AUParameterEventType = enum(u32) {
    immediate = 1,
    ramped = 2,
    _,
};

pub const AudioUnitParameterEvent = extern struct {
    scope: AudioUnitScope,
    element: AudioUnitElement,
    parameter: AudioUnitParameterID,
    event_type: AUParameterEventType,
    event_values: extern union {
        ramp: extern struct {
            start_buffer_offset: i32,
            duration_in_frames: u32,
            start_value: AudioUnitParameterValue,
            end_value: AudioUnitParameterValue,
        },
        immediate: extern struct {
            buffer_offset: u32,
            value: AudioUnitParameterValue,
        },
    },
};

pub const AudioUnitParameter = extern struct {
    audio_unit: AudioUnit,
    parameter_id: AudioUnitParameterID,
    scope: AudioUnitScope,
    element: AudioUnitElement,
};

pub const AudioUnitProperty = extern struct {
    audio_unit: AudioUnit,
    property_id: AudioUnitPropertyID,
    scope: AudioUnitScope,
    element: AudioUnitElement,
};

pub const AURenderCallback = *const fn (
    in_ref_con: ?*anyopaque,
    io_action_flags: *AudioUnitRenderActionFlags,
    in_time_stamp: *const AudioTimeStamp,
    in_bus_number: u32,
    in_number_frames: u32,
    io_data: ?*AudioBufferList,
) callconv(.c) OSStatus;

pub const AudioUnitPropertyListenerProc = *const fn (
    in_ref_con: ?*anyopaque,
    in_unit: AudioUnit,
    in_id: AudioUnitPropertyID,
    in_scope: AudioUnitScope,
    in_element: AudioUnitElement,
) callconv(.c) void;

pub extern fn AudioUnitInitialize(in_unit: AudioUnit) OSStatus;

pub extern fn AudioUnitUninitialize(in_unit: AudioUnit) OSStatus;

pub extern fn AudioUnitGetPropertyInfo(
    in_unit: AudioUnit,
    in_id: AudioUnitPropertyID,
    in_scope: AudioUnitScope,
    in_element: AudioUnitElement,
    out_data_size: ?*u32,
    out_writable: ?*Boolean,
) OSStatus;

pub extern fn AudioUnitGetProperty(
    in_unit: AudioUnit,
    in_id: AudioUnitPropertyID,
    in_scope: AudioUnitScope,
    in_element: AudioUnitElement,
    out_data: *anyopaque,
    io_data_size: *u32,
) OSStatus;

pub extern fn AudioUnitSetProperty(
    in_unit: AudioUnit,
    in_id: AudioUnitPropertyID,
    in_scope: AudioUnitScope,
    in_element: AudioUnitElement,
    in_data: ?*const anyopaque,
    in_data_size: u32,
) OSStatus;

pub extern fn AudioUnitAddPropertyListener(
    in_unit: AudioUnit,
    in_id: AudioUnitPropertyID,
    in_proc: AudioUnitPropertyListenerProc,
    in_proc_user_data: ?*anyopaque,
) OSStatus;

pub extern fn AudioUnitRemovePropertyListenerWithUserData(
    in_unit: AudioUnit,
    in_id: AudioUnitPropertyID,
    in_proc: AudioUnitPropertyListenerProc,
    in_proc_user_data: ?*anyopaque,
) OSStatus;

pub extern fn AudioUnitAddRenderNotify(
    in_unit: AudioUnit,
    in_proc: AURenderCallback,
    in_proc_user_data: ?*anyopaque,
) OSStatus;

pub extern fn AudioUnitRemoveRenderNotify(
    in_unit: AudioUnit,
    in_proc: AURenderCallback,
    in_proc_user_data: ?*anyopaque,
) OSStatus;

pub extern fn AudioUnitGetParameter(
    in_unit: AudioUnit,
    in_id: AudioUnitParameterID,
    in_scope: AudioUnitScope,
    in_element: AudioUnitElement,
    out_value: *AudioUnitParameterValue,
) OSStatus;

pub extern fn AudioUnitSetParameter(
    in_unit: AudioUnit,
    in_id: AudioUnitParameterID,
    in_scope: AudioUnitScope,
    in_element: AudioUnitElement,
    in_value: AudioUnitParameterValue,
    in_buffer_offset_in_frames: u32,
) OSStatus;

pub extern fn AudioUnitScheduleParameters(
    in_unit: AudioUnit,
    in_parameter_event: [*]const AudioUnitParameterEvent,
    in_num_param_events: u32,
) OSStatus;

pub extern fn AudioUnitRender(
    in_unit: AudioUnit,
    io_action_flags: ?*AudioUnitRenderActionFlags,
    in_time_stamp: *const AudioTimeStamp,
    in_output_bus_number: u32,
    in_number_frames: u32,
    io_data: *AudioBufferList,
) OSStatus;

pub extern fn AudioUnitProcess(
    in_unit: AudioUnit,
    io_action_flags: ?*AudioUnitRenderActionFlags,
    in_time_stamp: *const AudioTimeStamp,
    in_number_frames: u32,
    io_data: *AudioBufferList,
) OSStatus;

pub extern fn AudioUnitProcessMultiple(
    in_unit: AudioUnit,
    io_action_flags: ?*AudioUnitRenderActionFlags,
    in_time_stamp: *const AudioTimeStamp,
    in_number_frames: u32,
    in_number_input_buffer_lists: u32,
    in_input_buffer_lists: [*]*const AudioBufferList,
    in_number_output_buffer_lists: u32,
    io_output_buffer_lists: [*]*AudioBufferList,
) OSStatus;

pub extern fn AudioUnitReset(
    in_unit: AudioUnit,
    in_scope: AudioUnitScope,
    in_element: AudioUnitElement,
) OSStatus;

pub extern fn AudioUnitExtensionSetComponentList(extension_identifier: CFStringRef, audio_component_info: ?CFArrayRef) OSStatus;

pub extern fn AudioUnitExtensionCopyComponentList(extension_identifier: CFStringRef) ?CFArrayRef;

pub const audio_unit_range: i16 = 0x0000;
pub const audio_unit_initialize_select: i16 = 0x0001;
pub const audio_unit_uninitialize_select: i16 = 0x0002;
pub const audio_unit_get_property_info_select: i16 = 0x0003;
pub const audio_unit_get_property_select: i16 = 0x0004;
pub const audio_unit_set_property_select: i16 = 0x0005;
pub const audio_unit_add_property_listener_select: i16 = 0x000A;
pub const audio_unit_remove_property_listener_select: i16 = 0x000B;
pub const audio_unit_remove_property_listener_with_user_data_select: i16 = 0x0012;
pub const audio_unit_add_render_notify_select: i16 = 0x000F;
pub const audio_unit_remove_render_notify_select: i16 = 0x0010;
pub const audio_unit_get_parameter_select: i16 = 0x0006;
pub const audio_unit_set_parameter_select: i16 = 0x0007;
pub const audio_unit_schedule_parameters_select: i16 = 0x0011;
pub const audio_unit_render_select: i16 = 0x000E;
pub const audio_unit_reset_select: i16 = 0x0009;
pub const audio_unit_complex_render_select: i16 = 0x0013;
pub const audio_unit_process_select: i16 = 0x0014;
pub const audio_unit_process_multiple_select: i16 = 0x0015;

pub const AudioUnitInitializeProc = *const fn (self: *anyopaque) callconv(.c) OSStatus;

pub const AudioUnitUninitializeProc = *const fn (self: *anyopaque) callconv(.c) OSStatus;

pub const AudioUnitGetPropertyInfoProc = *const fn (
    self: *anyopaque,
    prop: AudioUnitPropertyID,
    scope: AudioUnitScope,
    elem: AudioUnitElement,
    out_data_size: ?*u32,
    out_writable: ?*Boolean,
) callconv(.c) OSStatus;

pub const AudioUnitGetPropertyProc = *const fn (
    self: *anyopaque,
    in_id: AudioUnitPropertyID,
    in_scope: AudioUnitScope,
    in_element: AudioUnitElement,
    out_data: ?*anyopaque,
    io_data_size: ?*u32,
) callconv(.c) OSStatus;

pub const AudioUnitSetPropertyProc = *const fn (
    self: *anyopaque,
    in_id: AudioUnitPropertyID,
    in_scope: AudioUnitScope,
    in_element: AudioUnitElement,
    in_data: ?*const anyopaque,
    in_data_size: u32,
) callconv(.c) OSStatus;

pub const AudioUnitAddPropertyListenerProc = *const fn (
    self: *anyopaque,
    prop: AudioUnitPropertyID,
    proc: AudioUnitPropertyListenerProc,
    user_data: ?*anyopaque,
) callconv(.c) OSStatus;

pub const AudioUnitRemovePropertyListenerProc = *const fn (
    self: *anyopaque,
    prop: AudioUnitPropertyID,
    proc: AudioUnitPropertyListenerProc,
) callconv(.c) OSStatus;

pub const AudioUnitRemovePropertyListenerWithUserDataProc = *const fn (
    self: *anyopaque,
    prop: AudioUnitPropertyID,
    proc: AudioUnitPropertyListenerProc,
    user_data: ?*anyopaque,
) callconv(.c) OSStatus;

pub const AudioUnitAddRenderNotifyProc = *const fn (
    self: *anyopaque,
    proc: ?AURenderCallback,
    user_data: ?*anyopaque,
) callconv(.c) OSStatus;

pub const AudioUnitRemoveRenderNotifyProc = *const fn (
    self: *anyopaque,
    proc: AURenderCallback,
    user_data: ?*anyopaque,
) callconv(.c) OSStatus;

pub const AudioUnitScheduleParametersProc = *const fn (
    self: *anyopaque,
    events: ?[*]const AudioUnitParameterEvent,
    num_events: u32,
) callconv(.c) OSStatus;

pub const AudioUnitResetProc = *const fn (
    self: *anyopaque,
    in_scope: AudioUnitScope,
    in_element: AudioUnitElement,
) callconv(.c) OSStatus;

pub const AudioUnitComplexRenderProc = *const fn (
    self: *anyopaque,
    io_action_flags: ?*AudioUnitRenderActionFlags,
    in_time_stamp: ?*const AudioTimeStamp,
    in_output_bus_number: u32,
    in_number_of_packets: u32,
    out_number_of_packets: *u32,
    out_packet_descriptions: [*]AudioStreamPacketDescription,
    io_data: ?*AudioBufferList,
    out_metadata: *anyopaque,
    out_metadata_byte_size: *u32,
) callconv(.c) OSStatus;

pub const AudioUnitProcessProc = *const fn (
    self: *anyopaque,
    io_action_flags: ?*AudioUnitRenderActionFlags,
    in_time_stamp: ?*const AudioTimeStamp,
    in_number_frames: u32,
    io_data: ?*AudioBufferList,
) callconv(.c) OSStatus;

pub const AudioUnitProcessMultipleProc = *const fn (
    self: *anyopaque,
    io_action_flags: ?*AudioUnitRenderActionFlags,
    in_time_stamp: ?*const AudioTimeStamp,
    in_number_frames: u32,
    in_number_input_buffer_lists: u32,
    in_input_buffer_lists: ?[*]*const AudioBufferList,
    in_number_output_buffer_lists: u32,
    io_output_buffer_lists: ?[*]*AudioBufferList,
) callconv(.c) OSStatus;

pub const AudioUnitGetParameterProc = *const fn (
    in_component_storage: *anyopaque,
    in_id: AudioUnitParameterID,
    in_scope: AudioUnitScope,
    in_element: AudioUnitElement,
    out_value: ?*AudioUnitParameterValue,
) callconv(.c) OSStatus;

pub const AudioUnitSetParameterProc = *const fn (
    in_component_storage: *anyopaque,
    in_id: AudioUnitParameterID,
    in_scope: AudioUnitScope,
    in_element: AudioUnitElement,
    in_value: AudioUnitParameterValue,
    in_buffer_offset_in_frames: u32,
) callconv(.c) OSStatus;

pub const AudioUnitRenderProc = *const fn (
    in_component_storage: *anyopaque,
    io_action_flags: ?*AudioUnitRenderActionFlags,
    in_time_stamp: ?*const AudioTimeStamp,
    in_output_bus_number: u32,
    in_number_frames: u32,
    io_data: ?*AudioBufferList,
) callconv(.c) OSStatus;
