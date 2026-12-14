const OSStatus = @import("mac_types.zig").OSStatus;
const AudioUnit = @import("au_component.zig").AudioUnit;

pub extern fn AudioOutputUnitStart(ci: AudioUnit) OSStatus;

pub extern fn AudioOutputUnitStop(ci: AudioUnit) OSStatus;

pub const audio_output_unit_range: i16 = 0x0200;
pub const audio_output_unit_start_select: i16 = 0x0201;
pub const audio_output_unit_stop_select: i16 = 0x0202;

pub const AudioOutputUnitStartProc = *const fn (self: *anyopaque) callconv(.c) OSStatus;

pub const AudioOutputUnitStopProc = *const fn (self: *anyopaque) callconv(.c) OSStatus;
