const fourCharCode = @import("mac_types.zig").fourCharCode;

pub const AudioBuffer = extern struct {
    number_channels: u32,
    data_byte_size: u32,
    data: ?*anyopaque,
};

pub const AudioBufferList = extern struct {
    number_buffers: u32,
    buffers: [1]AudioBuffer,
};

pub const AudioFormatID = enum(u32) {
    linear_pcm = fourCharCode("lpcm"),
    ac3 = fourCharCode("ac-3"),
    @"60958_ac3" = fourCharCode("cac3"),
    apple_ima4 = fourCharCode("ima4"),
    mpeg4_aac = fourCharCode("aac "),
    mpeg4_celp = fourCharCode("celp"),
    mpeg4_hvxc = fourCharCode("hvxc"),
    mpeg4_twin_vq = fourCharCode("twvq"),
    mace3 = fourCharCode("MAC3"),
    mace6 = fourCharCode("MAC6"),
    u_law = fourCharCode("ulaw"),
    a_law = fourCharCode("alaw"),
    q_design = fourCharCode("QDMC"),
    q_design2 = fourCharCode("QDM2"),
    qualcomm = fourCharCode("Qclp"),
    mpeg_layer1 = fourCharCode(".mp1"),
    mpeg_layer2 = fourCharCode(".mp2"),
    mpeg_layer3 = fourCharCode(".mp3"),
    time_code = fourCharCode("time"),
    midi_stream = fourCharCode("midi"),
    parameter_value_stream = fourCharCode("apvs"),
    apple_lossless = fourCharCode("alac"),
    mpeg4_aac_he = fourCharCode("aach"),
    mpeg4_aac_ld = fourCharCode("aacl"),
    mpeg4_aac_eld = fourCharCode("aace"),
    mpeg4_aac_eld_sbr = fourCharCode("aacf"),
    mpeg4_aac_eld_v2 = fourCharCode("aacg"),
    mpeg4_aac_he_v2 = fourCharCode("aacp"),
    mpeg4_aac_spatial = fourCharCode("aacs"),
    mpegd_usac = fourCharCode("usac"),
    amr = fourCharCode("samr"),
    amr_wb = fourCharCode("sawb"),
    audible = fourCharCode("AUDB"),
    i_lbc = fourCharCode("ilbc"),
    dvi_intel_ima = 0x6D730011,
    microsoft_gsm = 0x6D730031,
    aes3 = fourCharCode("aes3"),
    enhanced_ac3 = fourCharCode("ec-3"),
    flac = fourCharCode("flac"),
    opus = fourCharCode("opus"),
    apac = fourCharCode("apac"),
    _,
};

pub const AudioFormatFlags = bitpack struct(u32) {
    is_float: bool = false,
    is_big_endian: bool = false,
    is_signed_integer: bool = false,
    is_packed: bool = false,
    is_aligned_high: bool = false,
    is_non_interleaved: bool = false,
    is_non_mixable: bool = false,
    sample_fraction: u6 = 0,
    _13: u18 = 0,
    are_all_clear: bool = false,

    pub const apple_lossless_16_bit_source_data: @This() = @bitCast(@as(u32, 1));
    pub const apple_lossless_20_bit_source_data: @This() = @bitCast(@as(u32, 2));
    pub const apple_lossless_24_bit_source_data: @This() = @bitCast(@as(u32, 3));
    pub const apple_lossless_32_bit_source_data: @This() = @bitCast(@as(u32, 4));

    pub const native_endian: @This() = .{};
    pub const canonical: @This() = .{ .is_float = true, .is_packed = true };
    pub const audio_unit_canonical: @This() = .{ .is_float = true, .is_packed = true, .is_non_interleaved = true };
    pub const native_float_packed: @This() = .{ .is_float = true, .is_packed = true };
};

pub const AudioStreamBasicDescription = extern struct {
    sample_rate: f64,
    format_id: AudioFormatID,
    format_flags: AudioFormatFlags,
    bytes_per_packet: u32,
    frames_per_packet: u32,
    bytes_per_frame: u32,
    channels_per_frame: u32,
    bits_per_channel: u32,
    reserved: u32,
};

pub const AudioStreamPacketDescription = extern struct {
    start_offset: i64,
    variable_frames_in_packet: u32,
    data_byte_size: u32,
};
