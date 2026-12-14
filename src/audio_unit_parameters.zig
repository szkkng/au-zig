const AudioUnitParameterID = @import("au_component.zig").AudioUnitParameterID;

pub const au_group_parameter_id = struct {
    pub const volume: AudioUnitParameterID = 7;
    pub const sustain: AudioUnitParameterID = 64;
    pub const sostenuto: AudioUnitParameterID = 66;
    pub const all_notes_off: AudioUnitParameterID = 123;
    pub const mod_wheel: AudioUnitParameterID = 1;
    pub const pitch_bend: AudioUnitParameterID = 0xE0;
    pub const all_sound_off: AudioUnitParameterID = 120;
    pub const reset_all_controllers: AudioUnitParameterID = 121;
    pub const pan: AudioUnitParameterID = 10;
    pub const foot: AudioUnitParameterID = 4;
    pub const channel_pressure: AudioUnitParameterID = 0xD0;
    pub const key_pressure: AudioUnitParameterID = 0xA0;
    pub const expression: AudioUnitParameterID = 11;
    pub const data_entry: AudioUnitParameterID = 6;
    pub const volume_lsb: AudioUnitParameterID = volume + 32;
    pub const mod_wheel_lsb: AudioUnitParameterID = mod_wheel + 32;
    pub const pan_lsb: AudioUnitParameterID = pan + 32;
    pub const foot_lsb: AudioUnitParameterID = foot + 32;
    pub const expression_lsb: AudioUnitParameterID = expression + 32;
    pub const data_entry_lsb: AudioUnitParameterID = data_entry + 32;
    pub const key_pressure_first_key: AudioUnitParameterID = 256;
    pub const key_pressure_last_key: AudioUnitParameterID = 383;
};

pub const panner_param = struct {
    pub const gain: AudioUnitParameterID = 0;
    pub const azimuth: AudioUnitParameterID = 1;
    pub const elevation: AudioUnitParameterID = 2;
    pub const distance: AudioUnitParameterID = 3;
    pub const coord_scale: AudioUnitParameterID = 4;
    pub const ref_distance: AudioUnitParameterID = 5;
};
