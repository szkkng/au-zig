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

pub const spatial_mixer_param = struct {
    pub const azimuth: AudioUnitParameterID = 0;
    pub const elevation: AudioUnitParameterID = 1;
    pub const distance: AudioUnitParameterID = 2;
    pub const gain: AudioUnitParameterID = 3;
    pub const playback_rate: AudioUnitParameterID = 4;
    pub const enable: AudioUnitParameterID = 5;
    pub const min_gain: AudioUnitParameterID = 6;
    pub const max_gain: AudioUnitParameterID = 7;
    pub const reverb_blend: AudioUnitParameterID = 8;
    pub const global_reverb_gain: AudioUnitParameterID = 9;
    pub const occlusion_attenuation: AudioUnitParameterID = 10;
    pub const obstruction_attenuation: AudioUnitParameterID = 11;
    pub const head_yaw: AudioUnitParameterID = 19;
    pub const head_pitch: AudioUnitParameterID = 20;
    pub const head_roll: AudioUnitParameterID = 21;
};

pub const reverb_param = struct {
    pub const filter_frequency: AudioUnitParameterID = 14;
    pub const filter_bandwidth: AudioUnitParameterID = 15;
    pub const filter_gain: AudioUnitParameterID = 16;
    pub const filter_type: AudioUnitParameterID = 17;
    pub const filter_enable: AudioUnitParameterID = 18;

    pub const dry_wet_mix: AudioUnitParameterID = 0;
    pub const small_large_mix: AudioUnitParameterID = 1;
    pub const small_size: AudioUnitParameterID = 2;
    pub const large_size: AudioUnitParameterID = 3;
    pub const pre_delay: AudioUnitParameterID = 4;
    pub const large_delay: AudioUnitParameterID = 5;
    pub const small_density: AudioUnitParameterID = 6;
    pub const large_density: AudioUnitParameterID = 7;
    pub const large_delay_range: AudioUnitParameterID = 8;
    pub const small_brightness: AudioUnitParameterID = 9;
    pub const large_brightness: AudioUnitParameterID = 10;
    pub const small_delay_range: AudioUnitParameterID = 11;
    pub const modulation_rate: AudioUnitParameterID = 12;
    pub const modulation_depth: AudioUnitParameterID = 13;
};

pub const @"3d_mixer_param" = struct {
    pub const azimuth: AudioUnitParameterID = 0;
    pub const elevation: AudioUnitParameterID = 1;
    pub const distance: AudioUnitParameterID = 2;
    pub const gain: AudioUnitParameterID = 3;
    pub const playback_rate: AudioUnitParameterID = 4;
    pub const bus_enable: AudioUnitParameterID = 20;
    pub const min_gain_in_decibels: AudioUnitParameterID = 21;
    pub const max_gain_in_decibels: AudioUnitParameterID = 22;
    pub const dry_wet_reverb_blend: AudioUnitParameterID = 23;
    pub const global_reverb_gain_in_decibels: AudioUnitParameterID = 24;
    pub const occlusion_attenuation_in_decibels: AudioUnitParameterID = 25;
    pub const obstruction_attenuation_in_decibels: AudioUnitParameterID = 26;
    pub const reverb_blend: AudioUnitParameterID = 5;
    pub const global_reverb_gain: AudioUnitParameterID = 6;
    pub const occlusion_attenuation: AudioUnitParameterID = 7;
    pub const obstruction_attenuation: AudioUnitParameterID = 8;
    pub const min_gain: AudioUnitParameterID = 9;
    pub const max_gain: AudioUnitParameterID = 10;
    pub const pre_average_power: AudioUnitParameterID = 1000;
    pub const pre_peak_hold_level: AudioUnitParameterID = 2000;
    pub const post_average_power: AudioUnitParameterID = 3000;
    pub const post_peak_hold_level: AudioUnitParameterID = 4000;
};

pub const multi_channel_mixer_param = struct {
    pub const volume: AudioUnitParameterID = 0;
    pub const enable: AudioUnitParameterID = 1;
    pub const pan: AudioUnitParameterID = 2;
    pub const pre_average_power: AudioUnitParameterID = 1000;
    pub const pre_peak_hold_level: AudioUnitParameterID = 2000;
    pub const post_average_power: AudioUnitParameterID = 3000;
    pub const post_peak_hold_level: AudioUnitParameterID = 4000;
};

pub const matrix_mixer_param = struct {
    pub const volume: AudioUnitParameterID = 0;
    pub const enable: AudioUnitParameterID = 1;
    pub const pre_average_power: AudioUnitParameterID = 1000;
    pub const pre_peak_hold_level: AudioUnitParameterID = 2000;
    pub const post_average_power: AudioUnitParameterID = 3000;
    pub const post_peak_hold_level: AudioUnitParameterID = 4000;
    pub const pre_average_power_linear: AudioUnitParameterID = 5000;
    pub const pre_peak_hold_level_linear: AudioUnitParameterID = 6000;
    pub const post_average_power_linear: AudioUnitParameterID = 7000;
    pub const post_peak_hold_level_linear: AudioUnitParameterID = 8000;
};

pub const hal_output_param = struct {
    pub const volume: AudioUnitParameterID = 14;
};

pub const time_pitch_param = struct {
    pub const rate: AudioUnitParameterID = 0;
    pub const pitch: AudioUnitParameterID = 1;
    pub const effect_blend: AudioUnitParameterID = 2;
};

pub const new_time_pitch_param = struct {
    pub const rate: AudioUnitParameterID = 0;
    pub const pitch: AudioUnitParameterID = 1;
    pub const smoothness: AudioUnitParameterID = 4;
    pub const overlap: AudioUnitParameterID = smoothness;
    pub const enable_spectral_coherence: AudioUnitParameterID = 6;
    pub const enable_peak_locking: AudioUnitParameterID = enable_spectral_coherence;
    pub const enable_transient_preservation: AudioUnitParameterID = 7;
};

pub const au_sampler_param = struct {
    pub const gain: AudioUnitParameterID = 900;
    pub const coarse_tuning: AudioUnitParameterID = 901;
    pub const fine_tuning: AudioUnitParameterID = 902;
    pub const pan: AudioUnitParameterID = 903;
};

pub const bandpass_param = struct {
    pub const center_frequency: AudioUnitParameterID = 0;
    pub const bandwidth: AudioUnitParameterID = 1;
};

pub const hipass_param = struct {
    pub const cutoff_frequency: AudioUnitParameterID = 0;
    pub const resonance: AudioUnitParameterID = 1;
};

pub const low_pass_param = struct {
    pub const cutoff_frequency: AudioUnitParameterID = 0;
    pub const resonance: AudioUnitParameterID = 1;
};

pub const high_shelf_param = struct {
    pub const cut_off_frequency: AudioUnitParameterID = 0;
    pub const gain: AudioUnitParameterID = 1;
};

pub const au_low_shelf_param = struct {
    pub const cutoff_frequency: AudioUnitParameterID = 0;
    pub const gain: AudioUnitParameterID = 1;
};

pub const parametric_eq_param = struct {
    pub const center_freq: AudioUnitParameterID = 0;
    pub const q: AudioUnitParameterID = 1;
    pub const gain: AudioUnitParameterID = 2;
};

pub const limiter_param = struct {
    pub const attack_time: AudioUnitParameterID = 0;
    pub const decay_time: AudioUnitParameterID = 1;
    pub const pre_gain: AudioUnitParameterID = 2;
};

pub const dynamics_processor_param = struct {
    pub const threshold: AudioUnitParameterID = 0;
    pub const head_room: AudioUnitParameterID = 1;
    pub const expansion_ratio: AudioUnitParameterID = 2;
    pub const expansion_threshold: AudioUnitParameterID = 3;
    pub const attack_time: AudioUnitParameterID = 4;
    pub const release_time: AudioUnitParameterID = 5;
    pub const overall_gain: AudioUnitParameterID = 6;
    pub const master_gain: AudioUnitParameterID = overall_gain;
    pub const compression_amount: AudioUnitParameterID = 1000;
    pub const input_amplitude: AudioUnitParameterID = 2000;
    pub const output_amplitude: AudioUnitParameterID = 3000;
};

pub const varispeed_param = struct {
    pub const playback_rate: AudioUnitParameterID = 0;
    pub const playback_cents: AudioUnitParameterID = 1;
};

pub const distortion_param = struct {
    pub const delay: AudioUnitParameterID = 0;
    pub const decay: AudioUnitParameterID = 1;
    pub const delay_mix: AudioUnitParameterID = 2;
    pub const decimation: AudioUnitParameterID = 3;
    pub const rounding: AudioUnitParameterID = 4;
    pub const decimation_mix: AudioUnitParameterID = 5;
    pub const linear_term: AudioUnitParameterID = 6;
    pub const squared_term: AudioUnitParameterID = 7;
    pub const cubic_term: AudioUnitParameterID = 8;
    pub const polynomial_mix: AudioUnitParameterID = 9;
    pub const ring_mod_freq1: AudioUnitParameterID = 10;
    pub const ring_mod_freq2: AudioUnitParameterID = 11;
    pub const ring_mod_balance: AudioUnitParameterID = 12;
    pub const ring_mod_mix: AudioUnitParameterID = 13;
    pub const soft_clip_gain: AudioUnitParameterID = 14;
    pub const final_mix: AudioUnitParameterID = 15;
};

pub const delay_param = struct {
    pub const wet_dry_mix: AudioUnitParameterID = 0;
    pub const delay_time: AudioUnitParameterID = 1;
    pub const feedback: AudioUnitParameterID = 2;
    pub const lopass_cutoff: AudioUnitParameterID = 3;
};

pub const sample_delay_param = struct {
    pub const delay_frames: AudioUnitParameterID = 0;
};

pub const au_n_band_eq_param = struct {
    pub const global_gain: AudioUnitParameterID = 0;
    pub const bypass_band: AudioUnitParameterID = 1000;
    pub const filter_type: AudioUnitParameterID = 2000;
    pub const frequency: AudioUnitParameterID = 3000;
    pub const gain: AudioUnitParameterID = 4000;
    pub const bandwidth: AudioUnitParameterID = 5000;
};

pub const AUNBandEQFilterType = enum(c_long) {
    parametric = 0,
    @"2nd_order_butterworth_low_pass" = 1,
    @"2nd_order_butterworth_high_pass" = 2,
    resonant_low_pass = 3,
    resonant_high_pass = 4,
    band_pass = 5,
    band_stop = 6,
    low_shelf = 7,
    high_shelf = 8,
    resonant_low_shelf = 9,
    resonant_high_shelf = 10,
    _,
};

pub const num_au_n_band_eq_filter_types: c_long = 11;

pub const round_trip_aac_param = struct {
    pub const format: AudioUnitParameterID = 0;
    pub const encoding_strategy: AudioUnitParameterID = 1;
    pub const rate_or_quality: AudioUnitParameterID = 2;
    pub const bit_rate: AudioUnitParameterID = 1;
    pub const quality: AudioUnitParameterID = 2;
    pub const compressed_format_sample_rate: AudioUnitParameterID = 3;
};

pub const au_sound_isolation_param = struct {
    pub const wet_dry_mix_percent: AudioUnitParameterID = 0;
    pub const sound_to_isolate: AudioUnitParameterID = 1;
};

pub const AUSoundIsolationSoundType = enum(c_long) {
    high_quality_voice = 0,
    voice = 1,
    _,
};

pub const au_audio_mix_parameter = struct {
    pub const style: AudioUnitParameterID = 0;
    pub const remix_amount: AudioUnitParameterID = 1;
};

pub const AUAudioMixRenderingStyle = enum(u32) {
    cinematic = 0,
    studio = 1,
    in_frame = 2,
    cinematic_background_stem = 3,
    cinematic_foreground_stem = 4,
    studio_foreground_stem = 5,
    in_frame_foreground_stem = 6,
    standard = 7,
    studio_background_stem = 8,
    in_frame_background_stem = 9,
    _,
};

pub const graphic_eq_param = struct {
    pub const number_of_bands: AudioUnitParameterID = 10000;
};

pub const multiband_compressor_param = struct {
    pub const pregain: AudioUnitParameterID = 0;
    pub const postgain: AudioUnitParameterID = 1;
    pub const crossover1: AudioUnitParameterID = 2;
    pub const crossover2: AudioUnitParameterID = 3;
    pub const crossover3: AudioUnitParameterID = 4;
    pub const threshold1: AudioUnitParameterID = 5;
    pub const threshold2: AudioUnitParameterID = 6;
    pub const threshold3: AudioUnitParameterID = 7;
    pub const threshold4: AudioUnitParameterID = 8;
    pub const headroom1: AudioUnitParameterID = 9;
    pub const headroom2: AudioUnitParameterID = 10;
    pub const headroom3: AudioUnitParameterID = 11;
    pub const headroom4: AudioUnitParameterID = 12;
    pub const attack_time: AudioUnitParameterID = 13;
    pub const release_time: AudioUnitParameterID = 14;
    pub const eq1: AudioUnitParameterID = 15;
    pub const eq2: AudioUnitParameterID = 16;
    pub const eq3: AudioUnitParameterID = 17;
    pub const eq4: AudioUnitParameterID = 18;
    pub const compression_amount1: AudioUnitParameterID = 1000;
    pub const compression_amount2: AudioUnitParameterID = 2000;
    pub const compression_amount3: AudioUnitParameterID = 3000;
    pub const compression_amount4: AudioUnitParameterID = 4000;
    pub const input_amplitude1: AudioUnitParameterID = 5000;
    pub const input_amplitude2: AudioUnitParameterID = 6000;
    pub const input_amplitude3: AudioUnitParameterID = 7000;
    pub const input_amplitude4: AudioUnitParameterID = 8000;
    pub const output_amplitude1: AudioUnitParameterID = 9000;
    pub const output_amplitude2: AudioUnitParameterID = 10000;
    pub const output_amplitude3: AudioUnitParameterID = 11000;
    pub const output_amplitude4: AudioUnitParameterID = 12000;
};

pub const multiband_filter = struct {
    pub const low_filter_type: AudioUnitParameterID = 0;
    pub const low_frequency: AudioUnitParameterID = 1;
    pub const low_gain: AudioUnitParameterID = 2;
    pub const center_freq1: AudioUnitParameterID = 3;
    pub const center_gain1: AudioUnitParameterID = 4;
    pub const bandwidth1: AudioUnitParameterID = 5;
    pub const center_freq2: AudioUnitParameterID = 6;
    pub const center_gain2: AudioUnitParameterID = 7;
    pub const bandwidth2: AudioUnitParameterID = 8;
    pub const center_freq3: AudioUnitParameterID = 9;
    pub const center_gain3: AudioUnitParameterID = 10;
    pub const bandwidth3: AudioUnitParameterID = 11;
    pub const high_filter_type: AudioUnitParameterID = 12;
    pub const high_frequency: AudioUnitParameterID = 13;
    pub const high_gain: AudioUnitParameterID = 14;
};

pub const roger_beep_param = struct {
    pub const in_gate_threshold: AudioUnitParameterID = 0;
    pub const in_gate_threshold_time: AudioUnitParameterID = 1;
    pub const out_gate_threshold: AudioUnitParameterID = 2;
    pub const out_gate_threshold_time: AudioUnitParameterID = 3;
    pub const sensitivity: AudioUnitParameterID = 4;
    pub const roger_type: AudioUnitParameterID = 5;
    pub const roger_gain: AudioUnitParameterID = 6;
};

pub const stereo_mixer_param = struct {
    pub const volume: AudioUnitParameterID = 0;
    pub const pan: AudioUnitParameterID = 1;
    pub const pre_average_power: AudioUnitParameterID = 1000;
    pub const pre_peak_hold_level: AudioUnitParameterID = 2000;
    pub const post_average_power: AudioUnitParameterID = 3000;
    pub const post_peak_hold_level: AudioUnitParameterID = 4000;
};

pub const au_net_receive_param = struct {
    pub const status: AudioUnitParameterID = 0;
    pub const num_parameters: AudioUnitParameterID = 1;
};

pub const au_net_send_param = struct {
    pub const status: AudioUnitParameterID = 0;
    pub const num_parameters: AudioUnitParameterID = 1;
};

pub const AUNetStatus = enum(u32) {
    not_connected = 0,
    connected = 1,
    overflow = 2,
    underflow = 3,
    connecting = 4,
    listening = 5,
    _,
};

pub const music_device_param = struct {
    pub const tuning: AudioUnitParameterID = 0;
    pub const volume: AudioUnitParameterID = 1;
    pub const reverb_volume: AudioUnitParameterID = 2;
};

pub const random_param = struct {
    pub const bound_a: AudioUnitParameterID = 0;
    pub const bound_b: AudioUnitParameterID = 1;
    pub const curve: AudioUnitParameterID = 2;
};

pub const reverb2_param = struct {
    pub const dry_wet_mix: AudioUnitParameterID = 0;
    pub const gain: AudioUnitParameterID = 1;
    pub const min_delay_time: AudioUnitParameterID = 2;
    pub const max_delay_time: AudioUnitParameterID = 3;
    pub const decay_time_at0_hz: AudioUnitParameterID = 4;
    pub const decay_time_at_nyquist: AudioUnitParameterID = 5;
    pub const randomize_reflections: AudioUnitParameterID = 6;
};
