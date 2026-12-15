const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertEqual(c.kAUGroupParameterID_Volume, au.au_group_parameter_id.volume);
    abi.assertEqual(c.kAUGroupParameterID_Sustain, au.au_group_parameter_id.sustain);
    abi.assertEqual(c.kAUGroupParameterID_Sostenuto, au.au_group_parameter_id.sostenuto);
    abi.assertEqual(c.kAUGroupParameterID_AllNotesOff, au.au_group_parameter_id.all_notes_off);
    abi.assertEqual(c.kAUGroupParameterID_ModWheel, au.au_group_parameter_id.mod_wheel);
    abi.assertEqual(c.kAUGroupParameterID_PitchBend, au.au_group_parameter_id.pitch_bend);
    abi.assertEqual(c.kAUGroupParameterID_AllSoundOff, au.au_group_parameter_id.all_sound_off);
    abi.assertEqual(c.kAUGroupParameterID_ResetAllControllers, au.au_group_parameter_id.reset_all_controllers);
    abi.assertEqual(c.kAUGroupParameterID_Pan, au.au_group_parameter_id.pan);
    abi.assertEqual(c.kAUGroupParameterID_Foot, au.au_group_parameter_id.foot);
    abi.assertEqual(c.kAUGroupParameterID_ChannelPressure, au.au_group_parameter_id.channel_pressure);
    abi.assertEqual(c.kAUGroupParameterID_KeyPressure, au.au_group_parameter_id.key_pressure);
    abi.assertEqual(c.kAUGroupParameterID_Expression, au.au_group_parameter_id.expression);
    abi.assertEqual(c.kAUGroupParameterID_DataEntry, au.au_group_parameter_id.data_entry);
    abi.assertEqual(c.kAUGroupParameterID_Volume_LSB, au.au_group_parameter_id.volume_lsb);
    abi.assertEqual(c.kAUGroupParameterID_ModWheel_LSB, au.au_group_parameter_id.mod_wheel_lsb);
    abi.assertEqual(c.kAUGroupParameterID_Pan_LSB, au.au_group_parameter_id.pan_lsb);
    abi.assertEqual(c.kAUGroupParameterID_Foot_LSB, au.au_group_parameter_id.foot_lsb);
    abi.assertEqual(c.kAUGroupParameterID_Expression_LSB, au.au_group_parameter_id.expression_lsb);
    abi.assertEqual(c.kAUGroupParameterID_DataEntry_LSB, au.au_group_parameter_id.data_entry_lsb);
    abi.assertEqual(c.kAUGroupParameterID_KeyPressure_FirstKey, au.au_group_parameter_id.key_pressure_first_key);
    abi.assertEqual(c.kAUGroupParameterID_KeyPressure_LastKey, au.au_group_parameter_id.key_pressure_last_key);

    abi.assertEqual(c.kPannerParam_Gain, au.panner_param.gain);
    abi.assertEqual(c.kPannerParam_Azimuth, au.panner_param.azimuth);
    abi.assertEqual(c.kPannerParam_Elevation, au.panner_param.elevation);
    abi.assertEqual(c.kPannerParam_Distance, au.panner_param.distance);
    abi.assertEqual(c.kPannerParam_CoordScale, au.panner_param.coord_scale);
    abi.assertEqual(c.kPannerParam_RefDistance, au.panner_param.ref_distance);

    abi.assertEqual(c.kSpatialMixerParam_Azimuth, au.spatial_mixer_param.azimuth);
    abi.assertEqual(c.kSpatialMixerParam_Elevation, au.spatial_mixer_param.elevation);
    abi.assertEqual(c.kSpatialMixerParam_Distance, au.spatial_mixer_param.distance);
    abi.assertEqual(c.kSpatialMixerParam_Gain, au.spatial_mixer_param.gain);
    abi.assertEqual(c.kSpatialMixerParam_PlaybackRate, au.spatial_mixer_param.playback_rate);
    abi.assertEqual(c.kSpatialMixerParam_Enable, au.spatial_mixer_param.enable);
    abi.assertEqual(c.kSpatialMixerParam_MinGain, au.spatial_mixer_param.min_gain);
    abi.assertEqual(c.kSpatialMixerParam_MaxGain, au.spatial_mixer_param.max_gain);
    abi.assertEqual(c.kSpatialMixerParam_ReverbBlend, au.spatial_mixer_param.reverb_blend);
    abi.assertEqual(c.kSpatialMixerParam_GlobalReverbGain, au.spatial_mixer_param.global_reverb_gain);
    abi.assertEqual(c.kSpatialMixerParam_OcclusionAttenuation, au.spatial_mixer_param.occlusion_attenuation);
    abi.assertEqual(c.kSpatialMixerParam_ObstructionAttenuation, au.spatial_mixer_param.obstruction_attenuation);
    abi.assertEqual(c.kSpatialMixerParam_HeadYaw, au.spatial_mixer_param.head_yaw);
    abi.assertEqual(c.kSpatialMixerParam_HeadPitch, au.spatial_mixer_param.head_pitch);
    abi.assertEqual(c.kSpatialMixerParam_HeadRoll, au.spatial_mixer_param.head_roll);

    abi.assertEqual(c.kReverbParam_FilterFrequency, au.reverb_param.filter_frequency);
    abi.assertEqual(c.kReverbParam_FilterBandwidth, au.reverb_param.filter_bandwidth);
    abi.assertEqual(c.kReverbParam_FilterGain, au.reverb_param.filter_gain);
    abi.assertEqual(c.kReverbParam_FilterType, au.reverb_param.filter_type);
    abi.assertEqual(c.kReverbParam_FilterEnable, au.reverb_param.filter_enable);

    abi.assertEqual(c.kReverbParam_DryWetMix, au.reverb_param.dry_wet_mix);
    abi.assertEqual(c.kReverbParam_SmallLargeMix, au.reverb_param.small_large_mix);
    abi.assertEqual(c.kReverbParam_SmallSize, au.reverb_param.small_size);
    abi.assertEqual(c.kReverbParam_LargeSize, au.reverb_param.large_size);
    abi.assertEqual(c.kReverbParam_PreDelay, au.reverb_param.pre_delay);
    abi.assertEqual(c.kReverbParam_LargeDelay, au.reverb_param.large_delay);
    abi.assertEqual(c.kReverbParam_SmallDensity, au.reverb_param.small_density);
    abi.assertEqual(c.kReverbParam_LargeDensity, au.reverb_param.large_density);
    abi.assertEqual(c.kReverbParam_LargeDelayRange, au.reverb_param.large_delay_range);
    abi.assertEqual(c.kReverbParam_SmallBrightness, au.reverb_param.small_brightness);
    abi.assertEqual(c.kReverbParam_LargeBrightness, au.reverb_param.large_brightness);
    abi.assertEqual(c.kReverbParam_SmallDelayRange, au.reverb_param.small_delay_range);
    abi.assertEqual(c.kReverbParam_ModulationRate, au.reverb_param.modulation_rate);
    abi.assertEqual(c.kReverbParam_ModulationDepth, au.reverb_param.modulation_depth);

    abi.assertEqual(c.k3DMixerParam_Azimuth, au.@"3d_mixer_param".azimuth);
    abi.assertEqual(c.k3DMixerParam_Elevation, au.@"3d_mixer_param".elevation);
    abi.assertEqual(c.k3DMixerParam_Distance, au.@"3d_mixer_param".distance);
    abi.assertEqual(c.k3DMixerParam_Gain, au.@"3d_mixer_param".gain);
    abi.assertEqual(c.k3DMixerParam_PlaybackRate, au.@"3d_mixer_param".playback_rate);
    abi.assertEqual(c.k3DMixerParam_BusEnable, au.@"3d_mixer_param".bus_enable);
    abi.assertEqual(c.k3DMixerParam_MinGainInDecibels, au.@"3d_mixer_param".min_gain_in_decibels);
    abi.assertEqual(c.k3DMixerParam_MaxGainInDecibels, au.@"3d_mixer_param".max_gain_in_decibels);
    abi.assertEqual(c.k3DMixerParam_DryWetReverbBlend, au.@"3d_mixer_param".dry_wet_reverb_blend);
    abi.assertEqual(c.k3DMixerParam_GlobalReverbGainInDecibels, au.@"3d_mixer_param".global_reverb_gain_in_decibels);
    abi.assertEqual(c.k3DMixerParam_OcclusionAttenuationInDecibels, au.@"3d_mixer_param".occlusion_attenuation_in_decibels);
    abi.assertEqual(c.k3DMixerParam_ObstructionAttenuationInDecibels, au.@"3d_mixer_param".obstruction_attenuation_in_decibels);
    abi.assertEqual(c.k3DMixerParam_ReverbBlend, au.@"3d_mixer_param".reverb_blend);
    abi.assertEqual(c.k3DMixerParam_GlobalReverbGain, au.@"3d_mixer_param".global_reverb_gain);
    abi.assertEqual(c.k3DMixerParam_OcclusionAttenuation, au.@"3d_mixer_param".occlusion_attenuation);
    abi.assertEqual(c.k3DMixerParam_ObstructionAttenuation, au.@"3d_mixer_param".obstruction_attenuation);
    abi.assertEqual(c.k3DMixerParam_MinGain, au.@"3d_mixer_param".min_gain);
    abi.assertEqual(c.k3DMixerParam_MaxGain, au.@"3d_mixer_param".max_gain);
    abi.assertEqual(c.k3DMixerParam_PreAveragePower, au.@"3d_mixer_param".pre_average_power);
    abi.assertEqual(c.k3DMixerParam_PrePeakHoldLevel, au.@"3d_mixer_param".pre_peak_hold_level);
    abi.assertEqual(c.k3DMixerParam_PostAveragePower, au.@"3d_mixer_param".post_average_power);
    abi.assertEqual(c.k3DMixerParam_PostPeakHoldLevel, au.@"3d_mixer_param".post_peak_hold_level);

    abi.assertEqual(c.kMultiChannelMixerParam_Volume, au.multi_channel_mixer_param.volume);
    abi.assertEqual(c.kMultiChannelMixerParam_Enable, au.multi_channel_mixer_param.enable);
    abi.assertEqual(c.kMultiChannelMixerParam_Pan, au.multi_channel_mixer_param.pan);
    abi.assertEqual(c.kMultiChannelMixerParam_PreAveragePower, au.multi_channel_mixer_param.pre_average_power);
    abi.assertEqual(c.kMultiChannelMixerParam_PrePeakHoldLevel, au.multi_channel_mixer_param.pre_peak_hold_level);
    abi.assertEqual(c.kMultiChannelMixerParam_PostAveragePower, au.multi_channel_mixer_param.post_average_power);
    abi.assertEqual(c.kMultiChannelMixerParam_PostPeakHoldLevel, au.multi_channel_mixer_param.post_peak_hold_level);

    abi.assertEqual(c.kMatrixMixerParam_Volume, au.matrix_mixer_param.volume);
    abi.assertEqual(c.kMatrixMixerParam_Enable, au.matrix_mixer_param.enable);
    abi.assertEqual(c.kMatrixMixerParam_PreAveragePower, au.matrix_mixer_param.pre_average_power);
    abi.assertEqual(c.kMatrixMixerParam_PrePeakHoldLevel, au.matrix_mixer_param.pre_peak_hold_level);
    abi.assertEqual(c.kMatrixMixerParam_PostAveragePower, au.matrix_mixer_param.post_average_power);
    abi.assertEqual(c.kMatrixMixerParam_PostPeakHoldLevel, au.matrix_mixer_param.post_peak_hold_level);
    abi.assertEqual(c.kMatrixMixerParam_PreAveragePowerLinear, au.matrix_mixer_param.pre_average_power_linear);
    abi.assertEqual(c.kMatrixMixerParam_PrePeakHoldLevelLinear, au.matrix_mixer_param.pre_peak_hold_level_linear);
    abi.assertEqual(c.kMatrixMixerParam_PostAveragePowerLinear, au.matrix_mixer_param.post_average_power_linear);
    abi.assertEqual(c.kMatrixMixerParam_PostPeakHoldLevelLinear, au.matrix_mixer_param.post_peak_hold_level_linear);

    abi.assertEqual(c.kHALOutputParam_Volume, au.hal_output_param.volume);

    abi.assertEqual(c.kTimePitchParam_Rate, au.time_pitch_param.rate);
    abi.assertEqual(c.kTimePitchParam_Pitch, au.time_pitch_param.pitch);
    abi.assertEqual(c.kTimePitchParam_EffectBlend, au.time_pitch_param.effect_blend);

    abi.assertEqual(c.kNewTimePitchParam_Rate, au.new_time_pitch_param.rate);
    abi.assertEqual(c.kNewTimePitchParam_Pitch, au.new_time_pitch_param.pitch);
    abi.assertEqual(c.kNewTimePitchParam_Smoothness, au.new_time_pitch_param.smoothness);
    abi.assertEqual(c.kNewTimePitchParam_Overlap, au.new_time_pitch_param.overlap);
    abi.assertEqual(c.kNewTimePitchParam_EnableSpectralCoherence, au.new_time_pitch_param.enable_spectral_coherence);
    abi.assertEqual(c.kNewTimePitchParam_EnablePeakLocking, au.new_time_pitch_param.enable_peak_locking);
    abi.assertEqual(c.kNewTimePitchParam_EnableTransientPreservation, au.new_time_pitch_param.enable_transient_preservation);

    abi.assertEqual(c.kAUSamplerParam_Gain, au.au_sampler_param.gain);
    abi.assertEqual(c.kAUSamplerParam_CoarseTuning, au.au_sampler_param.coarse_tuning);
    abi.assertEqual(c.kAUSamplerParam_FineTuning, au.au_sampler_param.fine_tuning);
    abi.assertEqual(c.kAUSamplerParam_Pan, au.au_sampler_param.pan);

    abi.assertEqual(c.kBandpassParam_CenterFrequency, au.bandpass_param.center_frequency);
    abi.assertEqual(c.kBandpassParam_Bandwidth, au.bandpass_param.bandwidth);

    abi.assertEqual(c.kHipassParam_CutoffFrequency, au.hipass_param.cutoff_frequency);
    abi.assertEqual(c.kHipassParam_Resonance, au.hipass_param.resonance);

    abi.assertEqual(c.kLowPassParam_CutoffFrequency, au.low_pass_param.cutoff_frequency);
    abi.assertEqual(c.kLowPassParam_Resonance, au.low_pass_param.resonance);

    abi.assertEqual(c.kHighShelfParam_CutOffFrequency, au.high_shelf_param.cut_off_frequency);
    abi.assertEqual(c.kHighShelfParam_Gain, au.high_shelf_param.gain);

    abi.assertEqual(c.kAULowShelfParam_CutoffFrequency, au.au_low_shelf_param.cutoff_frequency);
    abi.assertEqual(c.kAULowShelfParam_Gain, au.au_low_shelf_param.gain);

    abi.assertEqual(c.kParametricEQParam_CenterFreq, au.parametric_eq_param.center_freq);
    abi.assertEqual(c.kParametricEQParam_Q, au.parametric_eq_param.q);
    abi.assertEqual(c.kParametricEQParam_Gain, au.parametric_eq_param.gain);

    abi.assertEqual(c.kLimiterParam_AttackTime, au.limiter_param.attack_time);
    abi.assertEqual(c.kLimiterParam_DecayTime, au.limiter_param.decay_time);
    abi.assertEqual(c.kLimiterParam_PreGain, au.limiter_param.pre_gain);

    abi.assertEqual(c.kDynamicsProcessorParam_Threshold, au.dynamics_processor_param.threshold);
    abi.assertEqual(c.kDynamicsProcessorParam_HeadRoom, au.dynamics_processor_param.head_room);
    abi.assertEqual(c.kDynamicsProcessorParam_ExpansionRatio, au.dynamics_processor_param.expansion_ratio);
    abi.assertEqual(c.kDynamicsProcessorParam_ExpansionThreshold, au.dynamics_processor_param.expansion_threshold);
    abi.assertEqual(c.kDynamicsProcessorParam_AttackTime, au.dynamics_processor_param.attack_time);
    abi.assertEqual(c.kDynamicsProcessorParam_ReleaseTime, au.dynamics_processor_param.release_time);
    abi.assertEqual(c.kDynamicsProcessorParam_OverallGain, au.dynamics_processor_param.overall_gain);
    abi.assertEqual(c.kDynamicsProcessorParam_MasterGain, au.dynamics_processor_param.master_gain);
    abi.assertEqual(c.kDynamicsProcessorParam_CompressionAmount, au.dynamics_processor_param.compression_amount);
    abi.assertEqual(c.kDynamicsProcessorParam_InputAmplitude, au.dynamics_processor_param.input_amplitude);
    abi.assertEqual(c.kDynamicsProcessorParam_OutputAmplitude, au.dynamics_processor_param.output_amplitude);

    abi.assertEqual(c.kVarispeedParam_PlaybackRate, au.varispeed_param.playback_rate);
    abi.assertEqual(c.kVarispeedParam_PlaybackCents, au.varispeed_param.playback_cents);

    abi.assertEqual(c.kDistortionParam_Delay, au.distortion_param.delay);
    abi.assertEqual(c.kDistortionParam_Decay, au.distortion_param.decay);
    abi.assertEqual(c.kDistortionParam_DelayMix, au.distortion_param.delay_mix);
    abi.assertEqual(c.kDistortionParam_Decimation, au.distortion_param.decimation);
    abi.assertEqual(c.kDistortionParam_Rounding, au.distortion_param.rounding);
    abi.assertEqual(c.kDistortionParam_DecimationMix, au.distortion_param.decimation_mix);
    abi.assertEqual(c.kDistortionParam_LinearTerm, au.distortion_param.linear_term);
    abi.assertEqual(c.kDistortionParam_SquaredTerm, au.distortion_param.squared_term);
    abi.assertEqual(c.kDistortionParam_CubicTerm, au.distortion_param.cubic_term);
    abi.assertEqual(c.kDistortionParam_PolynomialMix, au.distortion_param.polynomial_mix);
    abi.assertEqual(c.kDistortionParam_RingModFreq1, au.distortion_param.ring_mod_freq1);
    abi.assertEqual(c.kDistortionParam_RingModFreq2, au.distortion_param.ring_mod_freq2);
    abi.assertEqual(c.kDistortionParam_RingModBalance, au.distortion_param.ring_mod_balance);
    abi.assertEqual(c.kDistortionParam_RingModMix, au.distortion_param.ring_mod_mix);
    abi.assertEqual(c.kDistortionParam_SoftClipGain, au.distortion_param.soft_clip_gain);
    abi.assertEqual(c.kDistortionParam_FinalMix, au.distortion_param.final_mix);

    abi.assertEqual(c.kDelayParam_WetDryMix, au.delay_param.wet_dry_mix);
    abi.assertEqual(c.kDelayParam_DelayTime, au.delay_param.delay_time);
    abi.assertEqual(c.kDelayParam_Feedback, au.delay_param.feedback);
    abi.assertEqual(c.kDelayParam_LopassCutoff, au.delay_param.lopass_cutoff);

    abi.assertEqual(c.kSampleDelayParam_DelayFrames, au.sample_delay_param.delay_frames);

    abi.assertEqual(c.kAUNBandEQParam_GlobalGain, au.au_n_band_eq_param.global_gain);
    abi.assertEqual(c.kAUNBandEQParam_BypassBand, au.au_n_band_eq_param.bypass_band);
    abi.assertEqual(c.kAUNBandEQParam_FilterType, au.au_n_band_eq_param.filter_type);
    abi.assertEqual(c.kAUNBandEQParam_Frequency, au.au_n_band_eq_param.frequency);
    abi.assertEqual(c.kAUNBandEQParam_Gain, au.au_n_band_eq_param.gain);
    abi.assertEqual(c.kAUNBandEQParam_Bandwidth, au.au_n_band_eq_param.bandwidth);

    abi.assertEnum(c_long, au.AUNBandEQFilterType, .{
        .parametric = c.kAUNBandEQFilterType_Parametric,
        .@"2nd_order_butterworth_low_pass" = c.kAUNBandEQFilterType_2ndOrderButterworthLowPass,
        .@"2nd_order_butterworth_high_pass" = c.kAUNBandEQFilterType_2ndOrderButterworthHighPass,
        .resonant_low_pass = c.kAUNBandEQFilterType_ResonantLowPass,
        .resonant_high_pass = c.kAUNBandEQFilterType_ResonantHighPass,
        .band_pass = c.kAUNBandEQFilterType_BandPass,
        .band_stop = c.kAUNBandEQFilterType_BandStop,
        .low_shelf = c.kAUNBandEQFilterType_LowShelf,
        .high_shelf = c.kAUNBandEQFilterType_HighShelf,
        .resonant_low_shelf = c.kAUNBandEQFilterType_ResonantLowShelf,
        .resonant_high_shelf = c.kAUNBandEQFilterType_ResonantHighShelf,
    });

    abi.assertEqual(c.kNumAUNBandEQFilterTypes, au.num_au_n_band_eq_filter_types);

    abi.assertEqual(c.kRoundTripAACParam_Format, au.round_trip_aac_param.format);
    abi.assertEqual(c.kRoundTripAACParam_EncodingStrategy, au.round_trip_aac_param.encoding_strategy);
    abi.assertEqual(c.kRoundTripAACParam_RateOrQuality, au.round_trip_aac_param.rate_or_quality);
    abi.assertEqual(c.kRoundTripAACParam_BitRate, au.round_trip_aac_param.bit_rate);
    abi.assertEqual(c.kRoundTripAACParam_Quality, au.round_trip_aac_param.quality);
    abi.assertEqual(c.kRoundTripAACParam_CompressedFormatSampleRate, au.round_trip_aac_param.compressed_format_sample_rate);

    abi.assertEqual(c.kAUSoundIsolationParam_WetDryMixPercent, au.au_sound_isolation_param.wet_dry_mix_percent);
    abi.assertEqual(c.kAUSoundIsolationParam_SoundToIsolate, au.au_sound_isolation_param.sound_to_isolate);

    abi.assertEnum(c_long, au.AUSoundIsolationSoundType, .{
        .high_quality_voice = c.kAUSoundIsolationSoundType_HighQualityVoice,
        .voice = c.kAUSoundIsolationSoundType_Voice,
    });

    abi.assertEqual(c.kAUAudioMixParameter_Style, au.au_audio_mix_parameter.style);
    abi.assertEqual(c.kAUAudioMixParameter_RemixAmount, au.au_audio_mix_parameter.remix_amount);

    abi.assertEnum(c.AUAudioMixRenderingStyle, au.AUAudioMixRenderingStyle, .{
        .cinematic = c.kAudioMixRenderingStyle_Cinematic,
        .studio = c.kAudioMixRenderingStyle_Studio,
        .in_frame = c.kAudioMixRenderingStyle_InFrame,
        .cinematic_background_stem = c.kAudioMixRenderingStyle_CinematicBackgroundStem,
        .cinematic_foreground_stem = c.kAudioMixRenderingStyle_CinematicForegroundStem,
        .studio_foreground_stem = c.kAudioMixRenderingStyle_StudioForegroundStem,
        .in_frame_foreground_stem = c.kAudioMixRenderingStyle_InFrameForegroundStem,
        .standard = c.kAudioMixRenderingStyle_Standard,
        .studio_background_stem = c.kAudioMixRenderingStyle_StudioBackgroundStem,
        .in_frame_background_stem = c.kAudioMixRenderingStyle_InFrameBackgroundStem,
    });

    abi.assertEqual(c.kGraphicEQParam_NumberOfBands, au.graphic_eq_param.number_of_bands);

    abi.assertEqual(c.kMultibandCompressorParam_Pregain, au.multiband_compressor_param.pregain);
    abi.assertEqual(c.kMultibandCompressorParam_Postgain, au.multiband_compressor_param.postgain);
    abi.assertEqual(c.kMultibandCompressorParam_Crossover1, au.multiband_compressor_param.crossover1);
    abi.assertEqual(c.kMultibandCompressorParam_Crossover2, au.multiband_compressor_param.crossover2);
    abi.assertEqual(c.kMultibandCompressorParam_Crossover3, au.multiband_compressor_param.crossover3);
    abi.assertEqual(c.kMultibandCompressorParam_Threshold1, au.multiband_compressor_param.threshold1);
    abi.assertEqual(c.kMultibandCompressorParam_Threshold2, au.multiband_compressor_param.threshold2);
    abi.assertEqual(c.kMultibandCompressorParam_Threshold3, au.multiband_compressor_param.threshold3);
    abi.assertEqual(c.kMultibandCompressorParam_Threshold4, au.multiband_compressor_param.threshold4);
    abi.assertEqual(c.kMultibandCompressorParam_Headroom1, au.multiband_compressor_param.headroom1);
    abi.assertEqual(c.kMultibandCompressorParam_Headroom2, au.multiband_compressor_param.headroom2);
    abi.assertEqual(c.kMultibandCompressorParam_Headroom3, au.multiband_compressor_param.headroom3);
    abi.assertEqual(c.kMultibandCompressorParam_Headroom4, au.multiband_compressor_param.headroom4);
    abi.assertEqual(c.kMultibandCompressorParam_AttackTime, au.multiband_compressor_param.attack_time);
    abi.assertEqual(c.kMultibandCompressorParam_ReleaseTime, au.multiband_compressor_param.release_time);
    abi.assertEqual(c.kMultibandCompressorParam_EQ1, au.multiband_compressor_param.eq1);
    abi.assertEqual(c.kMultibandCompressorParam_EQ2, au.multiband_compressor_param.eq2);
    abi.assertEqual(c.kMultibandCompressorParam_EQ3, au.multiband_compressor_param.eq3);
    abi.assertEqual(c.kMultibandCompressorParam_EQ4, au.multiband_compressor_param.eq4);
    abi.assertEqual(c.kMultibandCompressorParam_CompressionAmount1, au.multiband_compressor_param.compression_amount1);
    abi.assertEqual(c.kMultibandCompressorParam_CompressionAmount2, au.multiband_compressor_param.compression_amount2);
    abi.assertEqual(c.kMultibandCompressorParam_CompressionAmount3, au.multiband_compressor_param.compression_amount3);
    abi.assertEqual(c.kMultibandCompressorParam_CompressionAmount4, au.multiband_compressor_param.compression_amount4);
    abi.assertEqual(c.kMultibandCompressorParam_InputAmplitude1, au.multiband_compressor_param.input_amplitude1);
    abi.assertEqual(c.kMultibandCompressorParam_InputAmplitude2, au.multiband_compressor_param.input_amplitude2);
    abi.assertEqual(c.kMultibandCompressorParam_InputAmplitude3, au.multiband_compressor_param.input_amplitude3);
    abi.assertEqual(c.kMultibandCompressorParam_InputAmplitude4, au.multiband_compressor_param.input_amplitude4);
    abi.assertEqual(c.kMultibandCompressorParam_OutputAmplitude1, au.multiband_compressor_param.output_amplitude1);
    abi.assertEqual(c.kMultibandCompressorParam_OutputAmplitude2, au.multiband_compressor_param.output_amplitude2);
    abi.assertEqual(c.kMultibandCompressorParam_OutputAmplitude3, au.multiband_compressor_param.output_amplitude3);
    abi.assertEqual(c.kMultibandCompressorParam_OutputAmplitude4, au.multiband_compressor_param.output_amplitude4);

    abi.assertEqual(c.kMultibandFilter_LowFilterType, au.multiband_filter.low_filter_type);
    abi.assertEqual(c.kMultibandFilter_LowFrequency, au.multiband_filter.low_frequency);
    abi.assertEqual(c.kMultibandFilter_LowGain, au.multiband_filter.low_gain);
    abi.assertEqual(c.kMultibandFilter_CenterFreq1, au.multiband_filter.center_freq1);
    abi.assertEqual(c.kMultibandFilter_CenterGain1, au.multiband_filter.center_gain1);
    abi.assertEqual(c.kMultibandFilter_Bandwidth1, au.multiband_filter.bandwidth1);
    abi.assertEqual(c.kMultibandFilter_CenterFreq2, au.multiband_filter.center_freq2);
    abi.assertEqual(c.kMultibandFilter_CenterGain2, au.multiband_filter.center_gain2);
    abi.assertEqual(c.kMultibandFilter_Bandwidth2, au.multiband_filter.bandwidth2);
    abi.assertEqual(c.kMultibandFilter_CenterFreq3, au.multiband_filter.center_freq3);
    abi.assertEqual(c.kMultibandFilter_CenterGain3, au.multiband_filter.center_gain3);
    abi.assertEqual(c.kMultibandFilter_Bandwidth3, au.multiband_filter.bandwidth3);
    abi.assertEqual(c.kMultibandFilter_HighFilterType, au.multiband_filter.high_filter_type);
    abi.assertEqual(c.kMultibandFilter_HighFrequency, au.multiband_filter.high_frequency);
    abi.assertEqual(c.kMultibandFilter_HighGain, au.multiband_filter.high_gain);

    abi.assertEqual(c.kRogerBeepParam_InGateThreshold, au.roger_beep_param.in_gate_threshold);
    abi.assertEqual(c.kRogerBeepParam_InGateThresholdTime, au.roger_beep_param.in_gate_threshold_time);
    abi.assertEqual(c.kRogerBeepParam_OutGateThreshold, au.roger_beep_param.out_gate_threshold);
    abi.assertEqual(c.kRogerBeepParam_OutGateThresholdTime, au.roger_beep_param.out_gate_threshold_time);
    abi.assertEqual(c.kRogerBeepParam_Sensitivity, au.roger_beep_param.sensitivity);
    abi.assertEqual(c.kRogerBeepParam_RogerType, au.roger_beep_param.roger_type);
    abi.assertEqual(c.kRogerBeepParam_RogerGain, au.roger_beep_param.roger_gain);

    abi.assertEqual(c.kStereoMixerParam_Volume, au.stereo_mixer_param.volume);
    abi.assertEqual(c.kStereoMixerParam_Pan, au.stereo_mixer_param.pan);
    abi.assertEqual(c.kStereoMixerParam_PreAveragePower, au.stereo_mixer_param.pre_average_power);
    abi.assertEqual(c.kStereoMixerParam_PrePeakHoldLevel, au.stereo_mixer_param.pre_peak_hold_level);
    abi.assertEqual(c.kStereoMixerParam_PostAveragePower, au.stereo_mixer_param.post_average_power);
    abi.assertEqual(c.kStereoMixerParam_PostPeakHoldLevel, au.stereo_mixer_param.post_peak_hold_level);

    abi.assertEqual(c.kAUNetReceiveParam_Status, au.au_net_receive_param.status);
    abi.assertEqual(c.kAUNetReceiveParam_NumParameters, au.au_net_receive_param.num_parameters);

    abi.assertEqual(c.kAUNetSendParam_Status, au.au_net_send_param.status);
    abi.assertEqual(c.kAUNetSendParam_NumParameters, au.au_net_send_param.num_parameters);

    abi.assertEnum(c.UInt32, au.AUNetStatus, .{
        .not_connected = c.kAUNetStatus_NotConnected,
        .connected = c.kAUNetStatus_Connected,
        .overflow = c.kAUNetStatus_Overflow,
        .underflow = c.kAUNetStatus_Underflow,
        .connecting = c.kAUNetStatus_Connecting,
        .listening = c.kAUNetStatus_Listening,
    });

    abi.assertEqual(c.kMusicDeviceParam_Tuning, au.music_device_param.tuning);
    abi.assertEqual(c.kMusicDeviceParam_Volume, au.music_device_param.volume);
    abi.assertEqual(c.kMusicDeviceParam_ReverbVolume, au.music_device_param.reverb_volume);

    abi.assertEqual(c.kRandomParam_BoundA, au.random_param.bound_a);
    abi.assertEqual(c.kRandomParam_BoundB, au.random_param.bound_b);
    abi.assertEqual(c.kRandomParam_Curve, au.random_param.curve);

    abi.assertEqual(c.kReverb2Param_DryWetMix, au.reverb2_param.dry_wet_mix);
    abi.assertEqual(c.kReverb2Param_Gain, au.reverb2_param.gain);
    abi.assertEqual(c.kReverb2Param_MinDelayTime, au.reverb2_param.min_delay_time);
    abi.assertEqual(c.kReverb2Param_MaxDelayTime, au.reverb2_param.max_delay_time);
    abi.assertEqual(c.kReverb2Param_DecayTimeAt0Hz, au.reverb2_param.decay_time_at0_hz);
    abi.assertEqual(c.kReverb2Param_DecayTimeAtNyquist, au.reverb2_param.decay_time_at_nyquist);
    abi.assertEqual(c.kReverb2Param_RandomizeReflections, au.reverb2_param.randomize_reflections);
}
