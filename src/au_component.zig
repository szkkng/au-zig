const fourCharCode = @import("mac_types.zig").fourCharCode;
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

pub const AudioUnitPropertyID = enum(u32) { _ };
pub const AudioUnitScope = enum(u32) { _ };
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
