const OSStatus = @import("mac_types.zig").OSStatus;
const OSType = @import("mac_types.zig").OSType;
const Boolean = @import("mac_types.zig").Boolean;
const CFStringRef = @import("core_foundation.zig").CFStringRef;
const CFDictionaryRef = @import("core_foundation.zig").CFDictionaryRef;

pub const AudioComponentFlags = bitpack struct(u32) {
    unsearchable: bool = false,
    sandbox_safe: bool = false,
    is_v3_audio_unit: bool = false,
    requires_async_instantiation: bool = false,
    can_load_in_process: bool = false,
    _: u27 = 0,
};

pub const AudioComponentInstantiationOptions = bitpack struct(u32) {
    load_out_of_process: bool = false,
    load_in_process: bool = false,
    _: u30 = 0,
};

pub const AudioComponentDescription = extern struct {
    component_type: OSType,
    component_sub_type: OSType,
    component_manufacturer: OSType,
    component_flags: AudioComponentFlags,
    component_flags_mask: AudioComponentFlags,
};

pub const AudioComponent = *opaque {};
pub const AudioComponentInstance = *opaque {};

pub const AudioComponentMethod = *const fn (self: *anyopaque, ...) callconv(.c) OSStatus;

pub const AudioComponentPlugInInterface = extern struct {
    open: *const fn (self: *anyopaque, instance: AudioComponentInstance) callconv(.c) OSStatus,
    close: *const fn (self: *anyopaque) callconv(.c) OSStatus,
    lookup: *const fn (selector: i16) callconv(.c) ?AudioComponentMethod,
    reserved: ?*anyopaque,
};

pub const AudioComponentFactoryFunction = *const fn (in_desc: *const AudioComponentDescription) callconv(.c) ?*AudioComponentPlugInInterface;

pub extern fn AudioComponentFindNext(in_component: ?AudioComponent, in_desc: *const AudioComponentDescription) ?AudioComponent;

pub extern fn AudioComponentCount(in_desc: *const AudioComponentDescription) u32;

pub extern fn AudioComponentCopyName(in_component: AudioComponent, out_name: *?CFStringRef) OSStatus;

pub extern fn AudioComponentGetDescription(in_component: AudioComponent, out_desc: *AudioComponentDescription) OSStatus;

pub extern fn AudioComponentGetVersion(in_component: AudioComponent, out_version: *u32) OSStatus;

pub extern fn AudioComponentInstanceNew(in_component: AudioComponent, out_instance: *?AudioComponentInstance) OSStatus;

pub extern fn AudioComponentInstantiate(
    in_component: AudioComponent,
    in_options: AudioComponentInstantiationOptions,
    in_completion_handler: *anyopaque,
) void;

pub extern fn AudioComponentInstanceDispose(in_instance: AudioComponentInstance) OSStatus;

pub extern fn AudioComponentInstanceGetComponent(in_instance: AudioComponentInstance) ?AudioComponent;

pub extern fn AudioComponentInstanceCanDo(in_instance: AudioComponentInstance, in_selector_id: i16) Boolean;

pub extern fn AudioComponentRegister(
    in_desc: *const AudioComponentDescription,
    in_name: CFStringRef,
    in_version: u32,
    in_factory: AudioComponentFactoryFunction,
) ?AudioComponent;

pub extern fn AudioComponentCopyConfigurationInfo(in_component: AudioComponent, out_configuration_info: *?CFDictionaryRef) OSStatus;

pub const AudioComponentValidationResult = enum(u32) {
    unknown = 0,
    passed,
    failed,
    timed_out,
    unauthorized_error_open,
    unauthorized_error_init,
    _,
};

pub const audio_component_configuration_info = struct {
    pub const validation_result = "ValidationResult";
};

pub extern fn AudioComponentValidate(
    in_component: AudioComponent,
    in_validation_parameters: ?CFDictionaryRef,
    out_validation_result: *AudioComponentValidationResult,
) OSStatus;

pub extern fn AudioComponentValidateWithResults(
    in_component: AudioComponent,
    in_validation_parameters: ?CFDictionaryRef,
    in_completion_handler: *anyopaque,
) OSStatus;

pub const audio_component_validation_parameter = struct {
    pub const time_out = "TimeOut";
    pub const force_validation = "ForceValidation";
    pub const load_out_of_process = "LoadOutOfProcess";
};
