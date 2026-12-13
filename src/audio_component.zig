const OSStatus = @import("mac_types.zig").OSStatus;
const OSType = @import("mac_types.zig").OSType;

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
