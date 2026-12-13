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

pub const SMPTETimeType = enum(u32) {
    @"24" = 0,
    @"25" = 1,
    @"30_drop" = 2,
    @"30" = 3,
    @"2997" = 4,
    @"2997_drop" = 5,
    @"60" = 6,
    @"5994" = 7,
    @"60_drop" = 8,
    @"5994_drop" = 9,
    @"50" = 10,
    @"2398" = 11,
    _,
};

pub const SMPTETimeFlags = bitpack struct(u32) {
    valid: bool = false,
    running: bool = false,
    _: u30 = 0,

    pub const unknown: @This() = .{};
};

pub const SMPTETime = extern struct {
    subframes: i16,
    subframe_divisor: i16,
    counter: u32,
    type: SMPTETimeType,
    flags: SMPTETimeFlags,
    hours: i16,
    minutes: i16,
    seconds: i16,
    frames: i16,
};

pub const AudioTimeStampFlags = bitpack struct(u32) {
    sample_time_valid: bool = false,
    host_time_valid: bool = false,
    rate_scalar_valid: bool = false,
    word_clock_time_valid: bool = false,
    smpte_time_valid: bool = false,
    _: u27 = 0,

    pub const nothing_valid: @This() = .{};
    pub const sample_host_time_valid: @This() = .{ .sample_time_valid = true, .host_time_valid = true };
};

pub const AudioTimeStamp = extern struct {
    sample_time: f64,
    host_time: u64,
    rate_scalar: f64,
    word_clock_time: u64,
    smpte_time: SMPTETime,
    flags: AudioTimeStampFlags,
    reserved: u32,
};

pub const AudioChannelLabel = enum(u32) {
    unknown = 0xFFFFFFFF,
    unused = 0,
    use_coordinates = 100,
    left = 1,
    right = 2,
    center = 3,
    lfe_screen = 4,
    left_surround = 5,
    right_surround = 6,
    left_center = 7,
    right_center = 8,
    center_surround = 9,
    left_surround_direct = 10,
    right_surround_direct = 11,
    top_center_surround = 12,
    vertical_height_left = 13,
    vertical_height_center = 14,
    vertical_height_right = 15,
    top_back_left = 16,
    top_back_center = 17,
    top_back_right = 18,
    rear_surround_left = 33,
    rear_surround_right = 34,
    left_wide = 35,
    right_wide = 36,
    lfe2 = 37,
    left_total = 38,
    right_total = 39,
    hearing_impaired = 40,
    narration = 41,
    mono = 42,
    dialog_centric_mix = 43,
    center_surround_direct = 44,
    haptic = 45,
    left_top_middle = 49,
    right_top_middle = 51,
    left_top_rear = 52,
    center_top_rear = 53,
    right_top_rear = 54,
    left_side_surround = 55,
    right_side_surround = 56,
    left_bottom = 57,
    right_bottom = 58,
    center_bottom = 59,
    left_top_surround = 60,
    right_top_surround = 61,
    lfe3 = 62,
    left_back_surround = 63,
    right_back_surround = 64,
    left_edge_of_screen = 65,
    right_edge_of_screen = 66,
    ambisonic_w = 200,
    ambisonic_x = 201,
    ambisonic_y = 202,
    ambisonic_z = 203,
    ms_mid = 204,
    ms_side = 205,
    xy_x = 206,
    xy_y = 207,
    binaural_left = 208,
    binaural_right = 209,
    headphones_left = 301,
    headphones_right = 302,
    click_track = 304,
    foreign_language = 305,
    discrete = 400,
    discrete_0 = (1 << 16) | 0,
    discrete_1 = (1 << 16) | 1,
    discrete_2 = (1 << 16) | 2,
    discrete_3 = (1 << 16) | 3,
    discrete_4 = (1 << 16) | 4,
    discrete_5 = (1 << 16) | 5,
    discrete_6 = (1 << 16) | 6,
    discrete_7 = (1 << 16) | 7,
    discrete_8 = (1 << 16) | 8,
    discrete_9 = (1 << 16) | 9,
    discrete_10 = (1 << 16) | 10,
    discrete_11 = (1 << 16) | 11,
    discrete_12 = (1 << 16) | 12,
    discrete_13 = (1 << 16) | 13,
    discrete_14 = (1 << 16) | 14,
    discrete_15 = (1 << 16) | 15,
    discrete_65535 = (1 << 16) | 65535,
    hoa_acn = 500,
    hoa_acn_0 = (2 << 16) | 0,
    hoa_acn_1 = (2 << 16) | 1,
    hoa_acn_2 = (2 << 16) | 2,
    hoa_acn_3 = (2 << 16) | 3,
    hoa_acn_4 = (2 << 16) | 4,
    hoa_acn_5 = (2 << 16) | 5,
    hoa_acn_6 = (2 << 16) | 6,
    hoa_acn_7 = (2 << 16) | 7,
    hoa_acn_8 = (2 << 16) | 8,
    hoa_acn_9 = (2 << 16) | 9,
    hoa_acn_10 = (2 << 16) | 10,
    hoa_acn_11 = (2 << 16) | 11,
    hoa_acn_12 = (2 << 16) | 12,
    hoa_acn_13 = (2 << 16) | 13,
    hoa_acn_14 = (2 << 16) | 14,
    hoa_acn_15 = (2 << 16) | 15,
    hoa_acn_65024 = (2 << 16) | 65024,
    hoa_n3d = 3 << 16,
    object = 4 << 16,
    begin_reserved = 0xF0000000,
    end_reserved = 0xFFFFFFFE,
    _,

    pub const left_top_front: @This() = .vertical_height_left;
    pub const center_top_front: @This() = .vertical_height_center;
    pub const right_top_front: @This() = .vertical_height_right;
    pub const center_top_middle: @This() = .top_center_surround;
    pub const hoa_sn3d: @This() = .hoa_acn_0;
};
