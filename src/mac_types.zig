const std = @import("std");

pub const OSStatus = enum(i32) {
    no_err = 0,

    audio_unimplemented_error = -4,
    audio_file_not_found_error = -43,
    audio_file_permission_error = -54,
    audio_too_many_files_open_error = -42,
    audio_bad_file_path_error = fourCharCode("!pth"),
    audio_param_error = -50,
    audio_mem_full_error = -108,

    audio_unit_err_invalid_property = -10879,
    audio_unit_err_invalid_parameter = -10878,
    audio_unit_err_invalid_element = -10877,
    audio_unit_err_no_connection = -10876,
    audio_unit_err_failed_initialization = -10875,
    audio_unit_err_too_many_frames_to_process = -10874,
    audio_unit_err_invalid_file = -10871,
    audio_unit_err_unknown_file_type = -10870,
    audio_unit_err_file_not_specified = -10869,
    audio_unit_err_format_not_supported = -10868,
    audio_unit_err_uninitialized = -10867,
    audio_unit_err_invalid_scope = -10866,
    audio_unit_err_property_not_writable = -10865,
    audio_unit_err_cannot_do_in_current_context = -10863,
    audio_unit_err_invalid_property_value = -10851,
    audio_unit_err_property_not_in_use = -10850,
    audio_unit_err_initialized = -10849,
    audio_unit_err_invalid_offline_render = -10848,
    audio_unit_err_unauthorized = -10847,
    audio_unit_err_midi_output_buffer_full = -66753,
    audio_component_err_instance_timed_out = -66754,
    audio_component_err_instance_invalidated = -66749,
    audio_unit_err_render_timeout = -66745,
    audio_unit_err_extension_not_found = -66744,
    audio_unit_err_invalid_parameter_value = -66743,
    audio_unit_err_invalid_file_path = -66742,
    audio_unit_err_missing_key = -66741,
    audio_unit_err_component_manager_not_supported = -66740,
    audio_unit_err_multiple_voice_processors = -66635,

    audio_component_err_duplicate_description = -66752,
    audio_component_err_unsupported_type = -66751,
    audio_component_err_too_many_instances = -66750,
    audio_component_err_not_permitted = -66748,
    audio_component_err_initialization_timed_out = -66747,
    audio_component_err_invalid_format = -66746,

    audio_unit_err_illegal_instrument = -10873,
    audio_unit_err_instrument_type_not_found = -10872,

    au_voice_io_err_unexpected_number_of_input_channels = -66784,

    _,

    pub const audio_no_error: @This() = .no_err;
};

pub const FourCharCode = u32;
pub const OSType = FourCharCode;

pub fn fourCharCode(code: *const [4]u8) FourCharCode {
    return std.mem.readInt(FourCharCode, code, .big);
}

pub const Boolean = u8;
