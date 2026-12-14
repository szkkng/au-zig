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
    abi.assertEqual(@popCount(c.kLinearPCMFormatFlagsSampleFractionMask), @bitSizeOf(@FieldType(au.AudioFormatFlags, "sample_fraction")));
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
    abi.assertCompatible(c.AudioClassDescription, au.AudioClassDescription);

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

    abi.assertEnum(c.AudioChannelLayoutTag, au.AudioChannelLayoutTag, .{
        .use_channel_descriptions = c.kAudioChannelLayoutTag_UseChannelDescriptions,
        .use_channel_bitmap = c.kAudioChannelLayoutTag_UseChannelBitmap,
        .mono = c.kAudioChannelLayoutTag_Mono,
        .stereo = c.kAudioChannelLayoutTag_Stereo,
        .stereo_headphones = c.kAudioChannelLayoutTag_StereoHeadphones,
        .matrix_stereo = c.kAudioChannelLayoutTag_MatrixStereo,
        .mid_side = c.kAudioChannelLayoutTag_MidSide,
        .xy = c.kAudioChannelLayoutTag_XY,
        .binaural = c.kAudioChannelLayoutTag_Binaural,
        .ambisonic_b_format = c.kAudioChannelLayoutTag_Ambisonic_B_Format,
        .quadraphonic = c.kAudioChannelLayoutTag_Quadraphonic,
        .pentagonal = c.kAudioChannelLayoutTag_Pentagonal,
        .hexagonal = c.kAudioChannelLayoutTag_Hexagonal,
        .octagonal = c.kAudioChannelLayoutTag_Octagonal,
        .cube = c.kAudioChannelLayoutTag_Cube,
        .mpeg_1_0 = c.kAudioChannelLayoutTag_MPEG_1_0,
        .mpeg_2_0 = c.kAudioChannelLayoutTag_MPEG_2_0,
        .mpeg_3_0_a = c.kAudioChannelLayoutTag_MPEG_3_0_A,
        .mpeg_3_0_b = c.kAudioChannelLayoutTag_MPEG_3_0_B,
        .mpeg_4_0_a = c.kAudioChannelLayoutTag_MPEG_4_0_A,
        .mpeg_4_0_b = c.kAudioChannelLayoutTag_MPEG_4_0_B,
        .mpeg_5_0_a = c.kAudioChannelLayoutTag_MPEG_5_0_A,
        .mpeg_5_0_b = c.kAudioChannelLayoutTag_MPEG_5_0_B,
        .mpeg_5_0_c = c.kAudioChannelLayoutTag_MPEG_5_0_C,
        .mpeg_5_0_d = c.kAudioChannelLayoutTag_MPEG_5_0_D,
        .mpeg_5_1_a = c.kAudioChannelLayoutTag_MPEG_5_1_A,
        .mpeg_5_1_b = c.kAudioChannelLayoutTag_MPEG_5_1_B,
        .mpeg_5_1_c = c.kAudioChannelLayoutTag_MPEG_5_1_C,
        .mpeg_5_1_d = c.kAudioChannelLayoutTag_MPEG_5_1_D,
        .mpeg_6_1_a = c.kAudioChannelLayoutTag_MPEG_6_1_A,
        .mpeg_7_1_a = c.kAudioChannelLayoutTag_MPEG_7_1_A,
        .mpeg_7_1_b = c.kAudioChannelLayoutTag_MPEG_7_1_B,
        .mpeg_7_1_c = c.kAudioChannelLayoutTag_MPEG_7_1_C,
        .emagic_default_7_1 = c.kAudioChannelLayoutTag_Emagic_Default_7_1,
        .smpte_dtv = c.kAudioChannelLayoutTag_SMPTE_DTV,
        .itu_1_0 = c.kAudioChannelLayoutTag_ITU_1_0,
        .itu_2_0 = c.kAudioChannelLayoutTag_ITU_2_0,
        .itu_2_1 = c.kAudioChannelLayoutTag_ITU_2_1,
        .itu_2_2 = c.kAudioChannelLayoutTag_ITU_2_2,
        .itu_3_0 = c.kAudioChannelLayoutTag_ITU_3_0,
        .itu_3_1 = c.kAudioChannelLayoutTag_ITU_3_1,
        .itu_3_2 = c.kAudioChannelLayoutTag_ITU_3_2,
        .itu_3_2_1 = c.kAudioChannelLayoutTag_ITU_3_2_1,
        .itu_3_4_1 = c.kAudioChannelLayoutTag_ITU_3_4_1,
        .dvd_0 = c.kAudioChannelLayoutTag_DVD_0,
        .dvd_1 = c.kAudioChannelLayoutTag_DVD_1,
        .dvd_2 = c.kAudioChannelLayoutTag_DVD_2,
        .dvd_3 = c.kAudioChannelLayoutTag_DVD_3,
        .dvd_4 = c.kAudioChannelLayoutTag_DVD_4,
        .dvd_5 = c.kAudioChannelLayoutTag_DVD_5,
        .dvd_6 = c.kAudioChannelLayoutTag_DVD_6,
        .dvd_7 = c.kAudioChannelLayoutTag_DVD_7,
        .dvd_8 = c.kAudioChannelLayoutTag_DVD_8,
        .dvd_9 = c.kAudioChannelLayoutTag_DVD_9,
        .dvd_10 = c.kAudioChannelLayoutTag_DVD_10,
        .dvd_11 = c.kAudioChannelLayoutTag_DVD_11,
        .dvd_12 = c.kAudioChannelLayoutTag_DVD_12,
        .dvd_13 = c.kAudioChannelLayoutTag_DVD_13,
        .dvd_14 = c.kAudioChannelLayoutTag_DVD_14,
        .dvd_15 = c.kAudioChannelLayoutTag_DVD_15,
        .dvd_16 = c.kAudioChannelLayoutTag_DVD_16,
        .dvd_17 = c.kAudioChannelLayoutTag_DVD_17,
        .dvd_18 = c.kAudioChannelLayoutTag_DVD_18,
        .dvd_19 = c.kAudioChannelLayoutTag_DVD_19,
        .dvd_20 = c.kAudioChannelLayoutTag_DVD_20,
        .audio_unit_4 = c.kAudioChannelLayoutTag_AudioUnit_4,
        .audio_unit_5 = c.kAudioChannelLayoutTag_AudioUnit_5,
        .audio_unit_6 = c.kAudioChannelLayoutTag_AudioUnit_6,
        .audio_unit_8 = c.kAudioChannelLayoutTag_AudioUnit_8,
        .audio_unit_5_0 = c.kAudioChannelLayoutTag_AudioUnit_5_0,
        .audio_unit_6_0 = c.kAudioChannelLayoutTag_AudioUnit_6_0,
        .audio_unit_7_0 = c.kAudioChannelLayoutTag_AudioUnit_7_0,
        .audio_unit_7_0_front = c.kAudioChannelLayoutTag_AudioUnit_7_0_Front,
        .audio_unit_5_1 = c.kAudioChannelLayoutTag_AudioUnit_5_1,
        .audio_unit_6_1 = c.kAudioChannelLayoutTag_AudioUnit_6_1,
        .audio_unit_7_1 = c.kAudioChannelLayoutTag_AudioUnit_7_1,
        .audio_unit_7_1_front = c.kAudioChannelLayoutTag_AudioUnit_7_1_Front,
        .aac_3_0 = c.kAudioChannelLayoutTag_AAC_3_0,
        .aac_quadraphonic = c.kAudioChannelLayoutTag_AAC_Quadraphonic,
        .aac_4_0 = c.kAudioChannelLayoutTag_AAC_4_0,
        .aac_5_0 = c.kAudioChannelLayoutTag_AAC_5_0,
        .aac_5_1 = c.kAudioChannelLayoutTag_AAC_5_1,
        .aac_6_0 = c.kAudioChannelLayoutTag_AAC_6_0,
        .aac_6_1 = c.kAudioChannelLayoutTag_AAC_6_1,
        .aac_7_0 = c.kAudioChannelLayoutTag_AAC_7_0,
        .aac_7_1 = c.kAudioChannelLayoutTag_AAC_7_1,
        .aac_7_1_b = c.kAudioChannelLayoutTag_AAC_7_1_B,
        .aac_7_1_c = c.kAudioChannelLayoutTag_AAC_7_1_C,
        .aac_octagonal = c.kAudioChannelLayoutTag_AAC_Octagonal,
        .tmh_10_2_std = c.kAudioChannelLayoutTag_TMH_10_2_std,
        .tmh_10_2_full = c.kAudioChannelLayoutTag_TMH_10_2_full,
        .ac3_1_0_1 = c.kAudioChannelLayoutTag_AC3_1_0_1,
        .ac3_3_0 = c.kAudioChannelLayoutTag_AC3_3_0,
        .ac3_3_1 = c.kAudioChannelLayoutTag_AC3_3_1,
        .ac3_3_0_1 = c.kAudioChannelLayoutTag_AC3_3_0_1,
        .ac3_2_1_1 = c.kAudioChannelLayoutTag_AC3_2_1_1,
        .ac3_3_1_1 = c.kAudioChannelLayoutTag_AC3_3_1_1,
        .eac_6_0_a = c.kAudioChannelLayoutTag_EAC_6_0_A,
        .eac_7_0_a = c.kAudioChannelLayoutTag_EAC_7_0_A,
        .eac3_6_1_a = c.kAudioChannelLayoutTag_EAC3_6_1_A,
        .eac3_6_1_b = c.kAudioChannelLayoutTag_EAC3_6_1_B,
        .eac3_6_1_c = c.kAudioChannelLayoutTag_EAC3_6_1_C,
        .eac3_7_1_a = c.kAudioChannelLayoutTag_EAC3_7_1_A,
        .eac3_7_1_b = c.kAudioChannelLayoutTag_EAC3_7_1_B,
        .eac3_7_1_c = c.kAudioChannelLayoutTag_EAC3_7_1_C,
        .eac3_7_1_d = c.kAudioChannelLayoutTag_EAC3_7_1_D,
        .eac3_7_1_e = c.kAudioChannelLayoutTag_EAC3_7_1_E,
        .eac3_7_1_f = c.kAudioChannelLayoutTag_EAC3_7_1_F,
        .eac3_7_1_g = c.kAudioChannelLayoutTag_EAC3_7_1_G,
        .eac3_7_1_h = c.kAudioChannelLayoutTag_EAC3_7_1_H,
        .dts_3_1 = c.kAudioChannelLayoutTag_DTS_3_1,
        .dts_4_1 = c.kAudioChannelLayoutTag_DTS_4_1,
        .dts_6_0_a = c.kAudioChannelLayoutTag_DTS_6_0_A,
        .dts_6_0_b = c.kAudioChannelLayoutTag_DTS_6_0_B,
        .dts_6_0_c = c.kAudioChannelLayoutTag_DTS_6_0_C,
        .dts_6_1_a = c.kAudioChannelLayoutTag_DTS_6_1_A,
        .dts_6_1_b = c.kAudioChannelLayoutTag_DTS_6_1_B,
        .dts_6_1_c = c.kAudioChannelLayoutTag_DTS_6_1_C,
        .dts_7_0 = c.kAudioChannelLayoutTag_DTS_7_0,
        .dts_7_1 = c.kAudioChannelLayoutTag_DTS_7_1,
        .dts_8_0_a = c.kAudioChannelLayoutTag_DTS_8_0_A,
        .dts_8_0_b = c.kAudioChannelLayoutTag_DTS_8_0_B,
        .dts_8_1_a = c.kAudioChannelLayoutTag_DTS_8_1_A,
        .dts_8_1_b = c.kAudioChannelLayoutTag_DTS_8_1_B,
        .dts_6_1_d = c.kAudioChannelLayoutTag_DTS_6_1_D,
        .wave_2_1 = c.kAudioChannelLayoutTag_WAVE_2_1,
        .wave_3_0 = c.kAudioChannelLayoutTag_WAVE_3_0,
        .wave_4_0_a = c.kAudioChannelLayoutTag_WAVE_4_0_A,
        .wave_4_0_b = c.kAudioChannelLayoutTag_WAVE_4_0_B,
        .wave_5_0_a = c.kAudioChannelLayoutTag_WAVE_5_0_A,
        .wave_5_0_b = c.kAudioChannelLayoutTag_WAVE_5_0_B,
        .wave_5_1_a = c.kAudioChannelLayoutTag_WAVE_5_1_A,
        .wave_5_1_b = c.kAudioChannelLayoutTag_WAVE_5_1_B,
        .wave_6_1 = c.kAudioChannelLayoutTag_WAVE_6_1,
        .wave_7_1 = c.kAudioChannelLayoutTag_WAVE_7_1,
        .hoa_acn_sn3d = c.kAudioChannelLayoutTag_HOA_ACN_SN3D,
        .hoa_acn_n3d = c.kAudioChannelLayoutTag_HOA_ACN_N3D,
        .atmos_5_1_2 = c.kAudioChannelLayoutTag_Atmos_5_1_2,
        .atmos_5_1_4 = c.kAudioChannelLayoutTag_Atmos_5_1_4,
        .atmos_7_1_2 = c.kAudioChannelLayoutTag_Atmos_7_1_2,
        .atmos_7_1_4 = c.kAudioChannelLayoutTag_Atmos_7_1_4,
        .atmos_9_1_6 = c.kAudioChannelLayoutTag_Atmos_9_1_6,
        .logic_mono = c.kAudioChannelLayoutTag_Logic_Mono,
        .logic_stereo = c.kAudioChannelLayoutTag_Logic_Stereo,
        .logic_quadraphonic = c.kAudioChannelLayoutTag_Logic_Quadraphonic,
        .logic_4_0_a = c.kAudioChannelLayoutTag_Logic_4_0_A,
        .logic_4_0_b = c.kAudioChannelLayoutTag_Logic_4_0_B,
        .logic_4_0_c = c.kAudioChannelLayoutTag_Logic_4_0_C,
        .logic_5_0_a = c.kAudioChannelLayoutTag_Logic_5_0_A,
        .logic_5_0_b = c.kAudioChannelLayoutTag_Logic_5_0_B,
        .logic_5_0_c = c.kAudioChannelLayoutTag_Logic_5_0_C,
        .logic_5_0_d = c.kAudioChannelLayoutTag_Logic_5_0_D,
        .logic_5_1_a = c.kAudioChannelLayoutTag_Logic_5_1_A,
        .logic_5_1_b = c.kAudioChannelLayoutTag_Logic_5_1_B,
        .logic_5_1_c = c.kAudioChannelLayoutTag_Logic_5_1_C,
        .logic_5_1_d = c.kAudioChannelLayoutTag_Logic_5_1_D,
        .logic_6_0_a = c.kAudioChannelLayoutTag_Logic_6_0_A,
        .logic_6_0_b = c.kAudioChannelLayoutTag_Logic_6_0_B,
        .logic_6_0_c = c.kAudioChannelLayoutTag_Logic_6_0_C,
        .logic_6_1_a = c.kAudioChannelLayoutTag_Logic_6_1_A,
        .logic_6_1_b = c.kAudioChannelLayoutTag_Logic_6_1_B,
        .logic_6_1_c = c.kAudioChannelLayoutTag_Logic_6_1_C,
        .logic_6_1_d = c.kAudioChannelLayoutTag_Logic_6_1_D,
        .logic_7_1_a = c.kAudioChannelLayoutTag_Logic_7_1_A,
        .logic_7_1_b = c.kAudioChannelLayoutTag_Logic_7_1_B,
        .logic_7_1_c = c.kAudioChannelLayoutTag_Logic_7_1_C,
        .logic_7_1_sdds_a = c.kAudioChannelLayoutTag_Logic_7_1_SDDS_A,
        .logic_7_1_sdds_b = c.kAudioChannelLayoutTag_Logic_7_1_SDDS_B,
        .logic_7_1_sdds_c = c.kAudioChannelLayoutTag_Logic_7_1_SDDS_C,
        .logic_atmos_5_1_2 = c.kAudioChannelLayoutTag_Logic_Atmos_5_1_2,
        .logic_atmos_5_1_4 = c.kAudioChannelLayoutTag_Logic_Atmos_5_1_4,
        .logic_atmos_7_1_2 = c.kAudioChannelLayoutTag_Logic_Atmos_7_1_2,
        .logic_atmos_7_1_4_a = c.kAudioChannelLayoutTag_Logic_Atmos_7_1_4_A,
        .logic_atmos_7_1_4_b = c.kAudioChannelLayoutTag_Logic_Atmos_7_1_4_B,
        .logic_atmos_7_1_6 = c.kAudioChannelLayoutTag_Logic_Atmos_7_1_6,
        .discrete_in_order = c.kAudioChannelLayoutTag_DiscreteInOrder,
        .cicp_1 = c.kAudioChannelLayoutTag_CICP_1,
        .cicp_2 = c.kAudioChannelLayoutTag_CICP_2,
        .cicp_3 = c.kAudioChannelLayoutTag_CICP_3,
        .cicp_4 = c.kAudioChannelLayoutTag_CICP_4,
        .cicp_5 = c.kAudioChannelLayoutTag_CICP_5,
        .cicp_6 = c.kAudioChannelLayoutTag_CICP_6,
        .cicp_7 = c.kAudioChannelLayoutTag_CICP_7,
        .cicp_9 = c.kAudioChannelLayoutTag_CICP_9,
        .cicp_10 = c.kAudioChannelLayoutTag_CICP_10,
        .cicp_11 = c.kAudioChannelLayoutTag_CICP_11,
        .cicp_12 = c.kAudioChannelLayoutTag_CICP_12,
        .cicp_13 = c.kAudioChannelLayoutTag_CICP_13,
        .cicp_14 = c.kAudioChannelLayoutTag_CICP_14,
        .cicp_15 = c.kAudioChannelLayoutTag_CICP_15,
        .cicp_16 = c.kAudioChannelLayoutTag_CICP_16,
        .cicp_17 = c.kAudioChannelLayoutTag_CICP_17,
        .cicp_18 = c.kAudioChannelLayoutTag_CICP_18,
        .cicp_19 = c.kAudioChannelLayoutTag_CICP_19,
        .cicp_20 = c.kAudioChannelLayoutTag_CICP_20,
        .ogg_3_0 = c.kAudioChannelLayoutTag_Ogg_3_0,
        .ogg_4_0 = c.kAudioChannelLayoutTag_Ogg_4_0,
        .ogg_5_0 = c.kAudioChannelLayoutTag_Ogg_5_0,
        .ogg_5_1 = c.kAudioChannelLayoutTag_Ogg_5_1,
        .ogg_6_1 = c.kAudioChannelLayoutTag_Ogg_6_1,
        .ogg_7_1 = c.kAudioChannelLayoutTag_Ogg_7_1,
        .mpeg_5_0_e = c.kAudioChannelLayoutTag_MPEG_5_0_E,
        .mpeg_5_1_e = c.kAudioChannelLayoutTag_MPEG_5_1_E,
        .mpeg_6_1_b = c.kAudioChannelLayoutTag_MPEG_6_1_B,
        .mpeg_7_1_d = c.kAudioChannelLayoutTag_MPEG_7_1_D,
        .begin_reserved = c.kAudioChannelLayoutTag_BeginReserved,
        .end_reserved = c.kAudioChannelLayoutTag_EndReserved,
        .unknown = c.kAudioChannelLayoutTag_Unknown,
    });
    for ([_]au.AudioChannelLayoutTag{ .use_channel_bitmap, .mono, .mpeg_5_1_a, .cicp_13, .end_reserved }) |tag| {
        abi.assertEqual(c.AudioChannelLayoutTag_GetNumberOfChannels(@backingInt(tag)), tag.getNumberOfChannels());
    }

    abi.assertCompatible(c.AudioChannelBitmap, au.AudioChannelBitmap);
    abi.assertEqual(c.kAudioChannelBit_Left, @backingInt(au.AudioChannelBitmap{ .left = true }));
    abi.assertEqual(c.kAudioChannelBit_Right, @backingInt(au.AudioChannelBitmap{ .right = true }));
    abi.assertEqual(c.kAudioChannelBit_Center, @backingInt(au.AudioChannelBitmap{ .center = true }));
    abi.assertEqual(c.kAudioChannelBit_LFEScreen, @backingInt(au.AudioChannelBitmap{ .lfe_screen = true }));
    abi.assertEqual(c.kAudioChannelBit_LeftSurround, @backingInt(au.AudioChannelBitmap{ .left_surround = true }));
    abi.assertEqual(c.kAudioChannelBit_RightSurround, @backingInt(au.AudioChannelBitmap{ .right_surround = true }));
    abi.assertEqual(c.kAudioChannelBit_LeftCenter, @backingInt(au.AudioChannelBitmap{ .left_center = true }));
    abi.assertEqual(c.kAudioChannelBit_RightCenter, @backingInt(au.AudioChannelBitmap{ .right_center = true }));
    abi.assertEqual(c.kAudioChannelBit_CenterSurround, @backingInt(au.AudioChannelBitmap{ .center_surround = true }));
    abi.assertEqual(c.kAudioChannelBit_LeftSurroundDirect, @backingInt(au.AudioChannelBitmap{ .left_surround_direct = true }));
    abi.assertEqual(c.kAudioChannelBit_RightSurroundDirect, @backingInt(au.AudioChannelBitmap{ .right_surround_direct = true }));
    abi.assertEqual(c.kAudioChannelBit_TopCenterSurround, @backingInt(au.AudioChannelBitmap{ .top_center_surround = true }));
    abi.assertEqual(c.kAudioChannelBit_VerticalHeightLeft, @backingInt(au.AudioChannelBitmap{ .vertical_height_left = true }));
    abi.assertEqual(c.kAudioChannelBit_VerticalHeightCenter, @backingInt(au.AudioChannelBitmap{ .vertical_height_center = true }));
    abi.assertEqual(c.kAudioChannelBit_VerticalHeightRight, @backingInt(au.AudioChannelBitmap{ .vertical_height_right = true }));
    abi.assertEqual(c.kAudioChannelBit_TopBackLeft, @backingInt(au.AudioChannelBitmap{ .top_back_left = true }));
    abi.assertEqual(c.kAudioChannelBit_TopBackCenter, @backingInt(au.AudioChannelBitmap{ .top_back_center = true }));
    abi.assertEqual(c.kAudioChannelBit_TopBackRight, @backingInt(au.AudioChannelBitmap{ .top_back_right = true }));
    abi.assertEqual(c.kAudioChannelBit_LeftTopFront, @backingInt(au.AudioChannelBitmap.left_top_front));
    abi.assertEqual(c.kAudioChannelBit_CenterTopFront, @backingInt(au.AudioChannelBitmap.center_top_front));
    abi.assertEqual(c.kAudioChannelBit_RightTopFront, @backingInt(au.AudioChannelBitmap.right_top_front));
    abi.assertEqual(c.kAudioChannelBit_LeftTopMiddle, @backingInt(au.AudioChannelBitmap{ .left_top_middle = true }));
    abi.assertEqual(c.kAudioChannelBit_CenterTopMiddle, @backingInt(au.AudioChannelBitmap.center_top_middle));
    abi.assertEqual(c.kAudioChannelBit_RightTopMiddle, @backingInt(au.AudioChannelBitmap{ .right_top_middle = true }));
    abi.assertEqual(c.kAudioChannelBit_LeftTopRear, @backingInt(au.AudioChannelBitmap{ .left_top_rear = true }));
    abi.assertEqual(c.kAudioChannelBit_CenterTopRear, @backingInt(au.AudioChannelBitmap{ .center_top_rear = true }));
    abi.assertEqual(c.kAudioChannelBit_RightTopRear, @backingInt(au.AudioChannelBitmap{ .right_top_rear = true }));

    abi.assertCompatible(c.AudioChannelFlags, au.AudioChannelFlags);
    abi.assertEqual(c.kAudioChannelFlags_AllOff, @backingInt(au.AudioChannelFlags.all_off));
    abi.assertEqual(c.kAudioChannelFlags_RectangularCoordinates, @backingInt(au.AudioChannelFlags{ .rectangular_coordinates = true }));
    abi.assertEqual(c.kAudioChannelFlags_SphericalCoordinates, @backingInt(au.AudioChannelFlags{ .spherical_coordinates = true }));
    abi.assertEqual(c.kAudioChannelFlags_Meters, @backingInt(au.AudioChannelFlags{ .meters = true }));

    abi.assertEnum(c.AudioChannelCoordinateIndex, au.AudioChannelCoordinateIndex, .{
        .left_right = c.kAudioChannelCoordinates_LeftRight,
        .back_front = c.kAudioChannelCoordinates_BackFront,
        .down_up = c.kAudioChannelCoordinates_DownUp,
        .azimuth = c.kAudioChannelCoordinates_Azimuth,
        .elevation = c.kAudioChannelCoordinates_Elevation,
        .distance = c.kAudioChannelCoordinates_Distance,
    });

    abi.assertCompatible(c.AudioChannelDescription, au.AudioChannelDescription);
    abi.assertCompatible(c.AudioChannelLayout, au.AudioChannelLayout);
}
