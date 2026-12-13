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
}
