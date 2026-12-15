const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertEnum(c.OSStatus, au.OSStatus, .{
        .no_err = c.noErr,

        .audio_no_error = c.kAudio_NoError,
        .audio_unimplemented_error = c.kAudio_UnimplementedError,
        .audio_file_not_found_error = c.kAudio_FileNotFoundError,
        .audio_file_permission_error = c.kAudio_FilePermissionError,
        .audio_too_many_files_open_error = c.kAudio_TooManyFilesOpenError,
        .audio_bad_file_path_error = c.kAudio_BadFilePathError,
        .audio_param_error = c.kAudio_ParamError,
        .audio_mem_full_error = c.kAudio_MemFullError,

        .audio_unit_err_invalid_property = c.kAudioUnitErr_InvalidProperty,
        .audio_unit_err_invalid_parameter = c.kAudioUnitErr_InvalidParameter,
        .audio_unit_err_invalid_element = c.kAudioUnitErr_InvalidElement,
        .audio_unit_err_no_connection = c.kAudioUnitErr_NoConnection,
        .audio_unit_err_failed_initialization = c.kAudioUnitErr_FailedInitialization,
        .audio_unit_err_too_many_frames_to_process = c.kAudioUnitErr_TooManyFramesToProcess,
        .audio_unit_err_invalid_file = c.kAudioUnitErr_InvalidFile,
        .audio_unit_err_unknown_file_type = c.kAudioUnitErr_UnknownFileType,
        .audio_unit_err_file_not_specified = c.kAudioUnitErr_FileNotSpecified,
        .audio_unit_err_format_not_supported = c.kAudioUnitErr_FormatNotSupported,
        .audio_unit_err_uninitialized = c.kAudioUnitErr_Uninitialized,
        .audio_unit_err_invalid_scope = c.kAudioUnitErr_InvalidScope,
        .audio_unit_err_property_not_writable = c.kAudioUnitErr_PropertyNotWritable,
        .audio_unit_err_cannot_do_in_current_context = c.kAudioUnitErr_CannotDoInCurrentContext,
        .audio_unit_err_invalid_property_value = c.kAudioUnitErr_InvalidPropertyValue,
        .audio_unit_err_property_not_in_use = c.kAudioUnitErr_PropertyNotInUse,
        .audio_unit_err_initialized = c.kAudioUnitErr_Initialized,
        .audio_unit_err_invalid_offline_render = c.kAudioUnitErr_InvalidOfflineRender,
        .audio_unit_err_unauthorized = c.kAudioUnitErr_Unauthorized,
        .audio_unit_err_midi_output_buffer_full = c.kAudioUnitErr_MIDIOutputBufferFull,
        .audio_component_err_instance_timed_out = c.kAudioComponentErr_InstanceTimedOut,
        .audio_component_err_instance_invalidated = c.kAudioComponentErr_InstanceInvalidated,
        .audio_unit_err_render_timeout = c.kAudioUnitErr_RenderTimeout,
        .audio_unit_err_extension_not_found = c.kAudioUnitErr_ExtensionNotFound,
        .audio_unit_err_invalid_parameter_value = c.kAudioUnitErr_InvalidParameterValue,
        .audio_unit_err_invalid_file_path = c.kAudioUnitErr_InvalidFilePath,
        .audio_unit_err_missing_key = c.kAudioUnitErr_MissingKey,
        .audio_unit_err_component_manager_not_supported = c.kAudioUnitErr_ComponentManagerNotSupported,
        .audio_unit_err_multiple_voice_processors = c.kAudioUnitErr_MultipleVoiceProcessors,

        .audio_component_err_duplicate_description = c.kAudioComponentErr_DuplicateDescription,
        .audio_component_err_unsupported_type = c.kAudioComponentErr_UnsupportedType,
        .audio_component_err_too_many_instances = c.kAudioComponentErr_TooManyInstances,
        .audio_component_err_not_permitted = c.kAudioComponentErr_NotPermitted,
        .audio_component_err_initialization_timed_out = c.kAudioComponentErr_InitializationTimedOut,
        .audio_component_err_invalid_format = c.kAudioComponentErr_InvalidFormat,

        .audio_unit_err_illegal_instrument = c.kAudioUnitErr_IllegalInstrument,
        .audio_unit_err_instrument_type_not_found = c.kAudioUnitErr_InstrumentTypeNotFound,

        .au_voice_io_err_unexpected_number_of_input_channels = c.kAUVoiceIOErr_UnexpectedNumberOfInputChannels,
    });
    abi.assertCompatible(c.FourCharCode, au.FourCharCode);
    abi.assertCompatible(c.OSType, au.OSType);
    abi.assertEqual(c.kAudioUnitType_Effect, au.fourCharCode("aufx"));
    abi.assertCompatible(c.Boolean, au.Boolean);
}
