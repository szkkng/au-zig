const OSStatus = @import("mac_types.zig").OSStatus;
const CFStringRef = @import("core_foundation.zig").CFStringRef;
const CFRunLoopRef = @import("core_foundation.zig").CFRunLoopRef;
const dispatch_queue_t = @import("dispatch.zig").dispatch_queue_t;
const AudioUnitParameterID = @import("au_component.zig").AudioUnitParameterID;
const AudioUnitParameterValue = @import("au_component.zig").AudioUnitParameterValue;
const AudioUnitParameter = @import("au_component.zig").AudioUnitParameter;
const AudioUnitProperty = @import("au_component.zig").AudioUnitProperty;

pub const au_parameter_listener = struct {
    pub const any_parameter: AudioUnitParameterID = 0xFFFFFFFF;
};

pub const AudioUnitEventType = enum(u32) {
    parameter_value_change = 0,
    begin_parameter_change_gesture = 1,
    end_parameter_change_gesture = 2,
    property_change = 3,
    _,
};

pub const AUParameterListenerRef = *opaque {};

pub const AUEventListenerRef = AUParameterListenerRef;

pub const AudioUnitEvent = extern struct {
    event_type: AudioUnitEventType,
    argument: extern union {
        parameter: AudioUnitParameter,
        property: AudioUnitProperty,
    },
};

pub const AUParameterListenerBlock = *anyopaque;

pub const AUEventListenerBlock = *anyopaque;

pub const AUParameterListenerProc = *const fn (
    in_user_data: ?*anyopaque,
    in_object: ?*anyopaque,
    in_parameter: *const AudioUnitParameter,
    in_value: AudioUnitParameterValue,
) callconv(.c) void;

pub const AUEventListenerProc = *const fn (
    in_user_data: ?*anyopaque,
    in_object: ?*anyopaque,
    in_event: *const AudioUnitEvent,
    in_event_host_time: u64,
    in_parameter_value: AudioUnitParameterValue,
) callconv(.c) void;

pub extern fn AUListenerCreateWithDispatchQueue(
    out_listener: *?AUParameterListenerRef,
    in_notification_interval: f32,
    in_dispatch_queue: dispatch_queue_t,
    in_block: AUParameterListenerBlock,
) OSStatus;

pub extern fn AUListenerCreate(
    in_proc: AUParameterListenerProc,
    in_user_data: ?*anyopaque,
    in_run_loop: ?CFRunLoopRef,
    in_run_loop_mode: ?CFStringRef,
    in_notification_interval: f32,
    out_listener: *?AUParameterListenerRef,
) OSStatus;

pub extern fn AUListenerDispose(in_listener: AUParameterListenerRef) OSStatus;

pub extern fn AUListenerAddParameter(
    in_listener: AUParameterListenerRef,
    in_object: ?*anyopaque,
    in_parameter: *const AudioUnitParameter,
) OSStatus;

pub extern fn AUListenerRemoveParameter(
    in_listener: AUParameterListenerRef,
    in_object: ?*anyopaque,
    in_parameter: *const AudioUnitParameter,
) OSStatus;

pub extern fn AUParameterSet(
    in_sending_listener: ?AUParameterListenerRef,
    in_sending_object: ?*anyopaque,
    in_parameter: *const AudioUnitParameter,
    in_value: AudioUnitParameterValue,
    in_buffer_offset_in_frames: u32,
) OSStatus;

pub extern fn AUParameterListenerNotify(
    in_sending_listener: ?AUParameterListenerRef,
    in_sending_object: ?*anyopaque,
    in_parameter: *const AudioUnitParameter,
) OSStatus;

pub extern fn AUEventListenerCreateWithDispatchQueue(
    out_listener: *?AUEventListenerRef,
    in_notification_interval: f32,
    in_value_change_granularity: f32,
    in_dispatch_queue: dispatch_queue_t,
    in_block: AUEventListenerBlock,
) OSStatus;

pub extern fn AUEventListenerCreate(
    in_proc: AUEventListenerProc,
    in_user_data: ?*anyopaque,
    in_run_loop: ?CFRunLoopRef,
    in_run_loop_mode: ?CFStringRef,
    in_notification_interval: f32,
    in_value_change_granularity: f32,
    out_listener: *?AUEventListenerRef,
) OSStatus;

pub extern fn AUEventListenerAddEventType(
    in_listener: AUEventListenerRef,
    in_object: ?*anyopaque,
    in_event: *const AudioUnitEvent,
) OSStatus;

pub extern fn AUEventListenerRemoveEventType(
    in_listener: AUEventListenerRef,
    in_object: ?*anyopaque,
    in_event: *const AudioUnitEvent,
) OSStatus;

pub extern fn AUEventListenerNotify(
    in_sending_listener: ?AUEventListenerRef,
    in_sending_object: ?*anyopaque,
    in_event: *const AudioUnitEvent,
) OSStatus;

pub extern fn AUParameterValueFromLinear(in_linear_value: f32, in_parameter: *const AudioUnitParameter) AudioUnitParameterValue;

pub extern fn AUParameterValueToLinear(in_parameter_value: AudioUnitParameterValue, in_parameter: *const AudioUnitParameter) f32;

pub extern fn AUParameterFormatValue(
    in_parameter_value: f64,
    in_parameter: *const AudioUnitParameter,
    in_text_buffer: [*]u8,
    in_digits: u32,
) [*]u8;
