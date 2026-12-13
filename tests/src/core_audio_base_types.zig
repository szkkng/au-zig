const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertCompatible(c.AudioBuffer, au.AudioBuffer);
    abi.assertCompatible(c.AudioBufferList, au.AudioBufferList);

    abi.assertEnum(c.AudioFormatID, au.AudioFormatID, .{
        .linear_pcm = c.kAudioFormatLinearPCM,
        .ac3 = c.kAudioFormatAC3,
        .@"60958_ac3" = c.kAudioFormat60958AC3,
        .apple_ima4 = c.kAudioFormatAppleIMA4,
        .mpeg4_aac = c.kAudioFormatMPEG4AAC,
        .mpeg4_celp = c.kAudioFormatMPEG4CELP,
        .mpeg4_hvxc = c.kAudioFormatMPEG4HVXC,
        .mpeg4_twin_vq = c.kAudioFormatMPEG4TwinVQ,
        .mace3 = c.kAudioFormatMACE3,
        .mace6 = c.kAudioFormatMACE6,
        .u_law = c.kAudioFormatULaw,
        .a_law = c.kAudioFormatALaw,
        .q_design = c.kAudioFormatQDesign,
        .q_design2 = c.kAudioFormatQDesign2,
        .qualcomm = c.kAudioFormatQUALCOMM,
        .mpeg_layer1 = c.kAudioFormatMPEGLayer1,
        .mpeg_layer2 = c.kAudioFormatMPEGLayer2,
        .mpeg_layer3 = c.kAudioFormatMPEGLayer3,
        .time_code = c.kAudioFormatTimeCode,
        .midi_stream = c.kAudioFormatMIDIStream,
        .parameter_value_stream = c.kAudioFormatParameterValueStream,
        .apple_lossless = c.kAudioFormatAppleLossless,
        .mpeg4_aac_he = c.kAudioFormatMPEG4AAC_HE,
        .mpeg4_aac_ld = c.kAudioFormatMPEG4AAC_LD,
        .mpeg4_aac_eld = c.kAudioFormatMPEG4AAC_ELD,
        .mpeg4_aac_eld_sbr = c.kAudioFormatMPEG4AAC_ELD_SBR,
        .mpeg4_aac_eld_v2 = c.kAudioFormatMPEG4AAC_ELD_V2,
        .mpeg4_aac_he_v2 = c.kAudioFormatMPEG4AAC_HE_V2,
        .mpeg4_aac_spatial = c.kAudioFormatMPEG4AAC_Spatial,
        .mpegd_usac = c.kAudioFormatMPEGD_USAC,
        .amr = c.kAudioFormatAMR,
        .amr_wb = c.kAudioFormatAMR_WB,
        .audible = c.kAudioFormatAudible,
        .i_lbc = c.kAudioFormatiLBC,
        .dvi_intel_ima = c.kAudioFormatDVIIntelIMA,
        .microsoft_gsm = c.kAudioFormatMicrosoftGSM,
        .aes3 = c.kAudioFormatAES3,
        .enhanced_ac3 = c.kAudioFormatEnhancedAC3,
        .flac = c.kAudioFormatFLAC,
        .opus = c.kAudioFormatOpus,
        .apac = c.kAudioFormatAPAC,
    });

    abi.assertCompatible(c.AudioFormatFlags, au.AudioFormatFlags);
    abi.assertEqual(c.kAudioFormatFlagIsFloat, @backingInt(au.AudioFormatFlags{ .is_float = true }));
    abi.assertEqual(c.kAudioFormatFlagIsBigEndian, @backingInt(au.AudioFormatFlags{ .is_big_endian = true }));
    abi.assertEqual(c.kAudioFormatFlagIsSignedInteger, @backingInt(au.AudioFormatFlags{ .is_signed_integer = true }));
    abi.assertEqual(c.kAudioFormatFlagIsPacked, @backingInt(au.AudioFormatFlags{ .is_packed = true }));
    abi.assertEqual(c.kAudioFormatFlagIsAlignedHigh, @backingInt(au.AudioFormatFlags{ .is_aligned_high = true }));
    abi.assertEqual(c.kAudioFormatFlagIsNonInterleaved, @backingInt(au.AudioFormatFlags{ .is_non_interleaved = true }));
    abi.assertEqual(c.kAudioFormatFlagIsNonMixable, @backingInt(au.AudioFormatFlags{ .is_non_mixable = true }));
    abi.assertEqual(c.kAudioFormatFlagsAreAllClear, @backingInt(au.AudioFormatFlags{ .are_all_clear = true }));
    abi.assertEqual(c.kLinearPCMFormatFlagIsFloat, @backingInt(au.AudioFormatFlags{ .is_float = true }));
    abi.assertEqual(c.kLinearPCMFormatFlagIsBigEndian, @backingInt(au.AudioFormatFlags{ .is_big_endian = true }));
    abi.assertEqual(c.kLinearPCMFormatFlagIsSignedInteger, @backingInt(au.AudioFormatFlags{ .is_signed_integer = true }));
    abi.assertEqual(c.kLinearPCMFormatFlagIsPacked, @backingInt(au.AudioFormatFlags{ .is_packed = true }));
    abi.assertEqual(c.kLinearPCMFormatFlagIsAlignedHigh, @backingInt(au.AudioFormatFlags{ .is_aligned_high = true }));
    abi.assertEqual(c.kLinearPCMFormatFlagIsNonInterleaved, @backingInt(au.AudioFormatFlags{ .is_non_interleaved = true }));
    abi.assertEqual(c.kLinearPCMFormatFlagIsNonMixable, @backingInt(au.AudioFormatFlags{ .is_non_mixable = true }));
    abi.assertEqual(c.kLinearPCMFormatFlagsSampleFractionShift, @bitOffsetOf(au.AudioFormatFlags, "sample_fraction"));
    abi.assertEqual(c.kLinearPCMFormatFlagsSampleFractionMask, @backingInt(au.AudioFormatFlags{ .sample_fraction = 0x3F }));
    abi.assertEqual(c.kLinearPCMFormatFlagsAreAllClear, @backingInt(au.AudioFormatFlags{ .are_all_clear = true }));
    abi.assertEqual(c.kAppleLosslessFormatFlag_16BitSourceData, @backingInt(au.AudioFormatFlags.apple_lossless_16_bit_source_data));
    abi.assertEqual(c.kAppleLosslessFormatFlag_20BitSourceData, @backingInt(au.AudioFormatFlags.apple_lossless_20_bit_source_data));
    abi.assertEqual(c.kAppleLosslessFormatFlag_24BitSourceData, @backingInt(au.AudioFormatFlags.apple_lossless_24_bit_source_data));
    abi.assertEqual(c.kAppleLosslessFormatFlag_32BitSourceData, @backingInt(au.AudioFormatFlags.apple_lossless_32_bit_source_data));
    abi.assertEqual(c.kAudioFormatFlagsNativeEndian, @backingInt(au.AudioFormatFlags.native_endian));
    abi.assertEqual(c.kAudioFormatFlagsCanonical, @backingInt(au.AudioFormatFlags.canonical));
    abi.assertEqual(c.kAudioFormatFlagsAudioUnitCanonical, @backingInt(au.AudioFormatFlags.audio_unit_canonical));
    abi.assertEqual(c.kAudioFormatFlagsNativeFloatPacked, @backingInt(au.AudioFormatFlags.native_float_packed));

    abi.assertCompatible(c.AudioStreamBasicDescription, au.AudioStreamBasicDescription);
    abi.assertCompatible(c.AudioStreamPacketDescription, au.AudioStreamPacketDescription);

    abi.assertEnum(c.SMPTETimeType, au.SMPTETimeType, .{
        .@"24" = c.kSMPTETimeType24,
        .@"25" = c.kSMPTETimeType25,
        .@"30_drop" = c.kSMPTETimeType30Drop,
        .@"30" = c.kSMPTETimeType30,
        .@"2997" = c.kSMPTETimeType2997,
        .@"2997_drop" = c.kSMPTETimeType2997Drop,
        .@"60" = c.kSMPTETimeType60,
        .@"5994" = c.kSMPTETimeType5994,
        .@"60_drop" = c.kSMPTETimeType60Drop,
        .@"5994_drop" = c.kSMPTETimeType5994Drop,
        .@"50" = c.kSMPTETimeType50,
        .@"2398" = c.kSMPTETimeType2398,
    });

    abi.assertCompatible(c.SMPTETimeFlags, au.SMPTETimeFlags);
    abi.assertEqual(c.kSMPTETimeUnknown, @backingInt(au.SMPTETimeFlags.unknown));
    abi.assertEqual(c.kSMPTETimeValid, @backingInt(au.SMPTETimeFlags{ .valid = true }));
    abi.assertEqual(c.kSMPTETimeRunning, @backingInt(au.SMPTETimeFlags{ .running = true }));

    abi.assertCompatible(c.SMPTETime, au.SMPTETime);

    abi.assertCompatible(c.AudioTimeStampFlags, au.AudioTimeStampFlags);
    abi.assertEqual(c.kAudioTimeStampNothingValid, @backingInt(au.AudioTimeStampFlags.nothing_valid));
    abi.assertEqual(c.kAudioTimeStampSampleTimeValid, @backingInt(au.AudioTimeStampFlags{ .sample_time_valid = true }));
    abi.assertEqual(c.kAudioTimeStampHostTimeValid, @backingInt(au.AudioTimeStampFlags{ .host_time_valid = true }));
    abi.assertEqual(c.kAudioTimeStampRateScalarValid, @backingInt(au.AudioTimeStampFlags{ .rate_scalar_valid = true }));
    abi.assertEqual(c.kAudioTimeStampWordClockTimeValid, @backingInt(au.AudioTimeStampFlags{ .word_clock_time_valid = true }));
    abi.assertEqual(c.kAudioTimeStampSMPTETimeValid, @backingInt(au.AudioTimeStampFlags{ .smpte_time_valid = true }));
    abi.assertEqual(c.kAudioTimeStampSampleHostTimeValid, @backingInt(au.AudioTimeStampFlags.sample_host_time_valid));

    abi.assertCompatible(c.AudioTimeStamp, au.AudioTimeStamp);

    abi.assertEnum(c.AudioChannelLabel, au.AudioChannelLabel, .{
        .unknown = c.kAudioChannelLabel_Unknown,
        .unused = c.kAudioChannelLabel_Unused,
        .use_coordinates = c.kAudioChannelLabel_UseCoordinates,
        .left = c.kAudioChannelLabel_Left,
        .right = c.kAudioChannelLabel_Right,
        .center = c.kAudioChannelLabel_Center,
        .lfe_screen = c.kAudioChannelLabel_LFEScreen,
        .left_surround = c.kAudioChannelLabel_LeftSurround,
        .right_surround = c.kAudioChannelLabel_RightSurround,
        .left_center = c.kAudioChannelLabel_LeftCenter,
        .right_center = c.kAudioChannelLabel_RightCenter,
        .center_surround = c.kAudioChannelLabel_CenterSurround,
        .left_surround_direct = c.kAudioChannelLabel_LeftSurroundDirect,
        .right_surround_direct = c.kAudioChannelLabel_RightSurroundDirect,
        .top_center_surround = c.kAudioChannelLabel_TopCenterSurround,
        .vertical_height_left = c.kAudioChannelLabel_VerticalHeightLeft,
        .vertical_height_center = c.kAudioChannelLabel_VerticalHeightCenter,
        .vertical_height_right = c.kAudioChannelLabel_VerticalHeightRight,
        .top_back_left = c.kAudioChannelLabel_TopBackLeft,
        .top_back_center = c.kAudioChannelLabel_TopBackCenter,
        .top_back_right = c.kAudioChannelLabel_TopBackRight,
        .rear_surround_left = c.kAudioChannelLabel_RearSurroundLeft,
        .rear_surround_right = c.kAudioChannelLabel_RearSurroundRight,
        .left_wide = c.kAudioChannelLabel_LeftWide,
        .right_wide = c.kAudioChannelLabel_RightWide,
        .lfe2 = c.kAudioChannelLabel_LFE2,
        .left_total = c.kAudioChannelLabel_LeftTotal,
        .right_total = c.kAudioChannelLabel_RightTotal,
        .hearing_impaired = c.kAudioChannelLabel_HearingImpaired,
        .narration = c.kAudioChannelLabel_Narration,
        .mono = c.kAudioChannelLabel_Mono,
        .dialog_centric_mix = c.kAudioChannelLabel_DialogCentricMix,
        .center_surround_direct = c.kAudioChannelLabel_CenterSurroundDirect,
        .haptic = c.kAudioChannelLabel_Haptic,
        .left_top_front = c.kAudioChannelLabel_LeftTopFront,
        .center_top_front = c.kAudioChannelLabel_CenterTopFront,
        .right_top_front = c.kAudioChannelLabel_RightTopFront,
        .left_top_middle = c.kAudioChannelLabel_LeftTopMiddle,
        .center_top_middle = c.kAudioChannelLabel_CenterTopMiddle,
        .right_top_middle = c.kAudioChannelLabel_RightTopMiddle,
        .left_top_rear = c.kAudioChannelLabel_LeftTopRear,
        .center_top_rear = c.kAudioChannelLabel_CenterTopRear,
        .right_top_rear = c.kAudioChannelLabel_RightTopRear,
        .left_side_surround = c.kAudioChannelLabel_LeftSideSurround,
        .right_side_surround = c.kAudioChannelLabel_RightSideSurround,
        .left_bottom = c.kAudioChannelLabel_LeftBottom,
        .right_bottom = c.kAudioChannelLabel_RightBottom,
        .center_bottom = c.kAudioChannelLabel_CenterBottom,
        .left_top_surround = c.kAudioChannelLabel_LeftTopSurround,
        .right_top_surround = c.kAudioChannelLabel_RightTopSurround,
        .lfe3 = c.kAudioChannelLabel_LFE3,
        .left_back_surround = c.kAudioChannelLabel_LeftBackSurround,
        .right_back_surround = c.kAudioChannelLabel_RightBackSurround,
        .left_edge_of_screen = c.kAudioChannelLabel_LeftEdgeOfScreen,
        .right_edge_of_screen = c.kAudioChannelLabel_RightEdgeOfScreen,
        .ambisonic_w = c.kAudioChannelLabel_Ambisonic_W,
        .ambisonic_x = c.kAudioChannelLabel_Ambisonic_X,
        .ambisonic_y = c.kAudioChannelLabel_Ambisonic_Y,
        .ambisonic_z = c.kAudioChannelLabel_Ambisonic_Z,
        .ms_mid = c.kAudioChannelLabel_MS_Mid,
        .ms_side = c.kAudioChannelLabel_MS_Side,
        .xy_x = c.kAudioChannelLabel_XY_X,
        .xy_y = c.kAudioChannelLabel_XY_Y,
        .binaural_left = c.kAudioChannelLabel_BinauralLeft,
        .binaural_right = c.kAudioChannelLabel_BinauralRight,
        .headphones_left = c.kAudioChannelLabel_HeadphonesLeft,
        .headphones_right = c.kAudioChannelLabel_HeadphonesRight,
        .click_track = c.kAudioChannelLabel_ClickTrack,
        .foreign_language = c.kAudioChannelLabel_ForeignLanguage,
        .discrete = c.kAudioChannelLabel_Discrete,
        .discrete_0 = c.kAudioChannelLabel_Discrete_0,
        .discrete_1 = c.kAudioChannelLabel_Discrete_1,
        .discrete_2 = c.kAudioChannelLabel_Discrete_2,
        .discrete_3 = c.kAudioChannelLabel_Discrete_3,
        .discrete_4 = c.kAudioChannelLabel_Discrete_4,
        .discrete_5 = c.kAudioChannelLabel_Discrete_5,
        .discrete_6 = c.kAudioChannelLabel_Discrete_6,
        .discrete_7 = c.kAudioChannelLabel_Discrete_7,
        .discrete_8 = c.kAudioChannelLabel_Discrete_8,
        .discrete_9 = c.kAudioChannelLabel_Discrete_9,
        .discrete_10 = c.kAudioChannelLabel_Discrete_10,
        .discrete_11 = c.kAudioChannelLabel_Discrete_11,
        .discrete_12 = c.kAudioChannelLabel_Discrete_12,
        .discrete_13 = c.kAudioChannelLabel_Discrete_13,
        .discrete_14 = c.kAudioChannelLabel_Discrete_14,
        .discrete_15 = c.kAudioChannelLabel_Discrete_15,
        .discrete_65535 = c.kAudioChannelLabel_Discrete_65535,
        .hoa_acn = c.kAudioChannelLabel_HOA_ACN,
        .hoa_acn_0 = c.kAudioChannelLabel_HOA_ACN_0,
        .hoa_acn_1 = c.kAudioChannelLabel_HOA_ACN_1,
        .hoa_acn_2 = c.kAudioChannelLabel_HOA_ACN_2,
        .hoa_acn_3 = c.kAudioChannelLabel_HOA_ACN_3,
        .hoa_acn_4 = c.kAudioChannelLabel_HOA_ACN_4,
        .hoa_acn_5 = c.kAudioChannelLabel_HOA_ACN_5,
        .hoa_acn_6 = c.kAudioChannelLabel_HOA_ACN_6,
        .hoa_acn_7 = c.kAudioChannelLabel_HOA_ACN_7,
        .hoa_acn_8 = c.kAudioChannelLabel_HOA_ACN_8,
        .hoa_acn_9 = c.kAudioChannelLabel_HOA_ACN_9,
        .hoa_acn_10 = c.kAudioChannelLabel_HOA_ACN_10,
        .hoa_acn_11 = c.kAudioChannelLabel_HOA_ACN_11,
        .hoa_acn_12 = c.kAudioChannelLabel_HOA_ACN_12,
        .hoa_acn_13 = c.kAudioChannelLabel_HOA_ACN_13,
        .hoa_acn_14 = c.kAudioChannelLabel_HOA_ACN_14,
        .hoa_acn_15 = c.kAudioChannelLabel_HOA_ACN_15,
        .hoa_acn_65024 = c.kAudioChannelLabel_HOA_ACN_65024,
        .hoa_sn3d = c.kAudioChannelLabel_HOA_SN3D,
        .hoa_n3d = c.kAudioChannelLabel_HOA_N3D,
        .object = c.kAudioChannelLabel_Object,
        .begin_reserved = c.kAudioChannelLabel_BeginReserved,
        .end_reserved = c.kAudioChannelLabel_EndReserved,
    });
}
