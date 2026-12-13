const CFStringRef = @import("core_foundation.zig").CFStringRef;
const CFURLRef = @import("core_foundation.zig").CFURLRef;
const AudioUnit = @import("au_component.zig").AudioUnit;
const AudioUnitScope = @import("au_component.zig").AudioUnitScope;
const AudioUnitParameterID = @import("au_component.zig").AudioUnitParameterID;
const AURenderCallback = @import("au_component.zig").AURenderCallback;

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
