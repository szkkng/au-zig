const OSType = @import("mac_types.zig").OSType;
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

pub const AudioClassDescription = extern struct {
    type: OSType,
    sub_type: OSType,
    manufacturer: OSType,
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

pub const AudioChannelLayoutTag = enum(u32) {
    use_channel_descriptions = (0 << 16) | 0,
    use_channel_bitmap = (1 << 16) | 0,
    mono = (100 << 16) | 1,
    stereo = (101 << 16) | 2,
    stereo_headphones = (102 << 16) | 2,
    matrix_stereo = (103 << 16) | 2,
    mid_side = (104 << 16) | 2,
    xy = (105 << 16) | 2,
    binaural = (106 << 16) | 2,
    ambisonic_b_format = (107 << 16) | 4,
    quadraphonic = (108 << 16) | 4,
    pentagonal = (109 << 16) | 5,
    hexagonal = (110 << 16) | 6,
    octagonal = (111 << 16) | 8,
    cube = (112 << 16) | 8,
    mpeg_3_0_a = (113 << 16) | 3,
    mpeg_3_0_b = (114 << 16) | 3,
    mpeg_4_0_a = (115 << 16) | 4,
    mpeg_4_0_b = (116 << 16) | 4,
    mpeg_5_0_a = (117 << 16) | 5,
    mpeg_5_0_b = (118 << 16) | 5,
    mpeg_5_0_c = (119 << 16) | 5,
    mpeg_5_0_d = (120 << 16) | 5,
    mpeg_5_1_a = (121 << 16) | 6,
    mpeg_5_1_b = (122 << 16) | 6,
    mpeg_5_1_c = (123 << 16) | 6,
    mpeg_5_1_d = (124 << 16) | 6,
    mpeg_6_1_a = (125 << 16) | 7,
    mpeg_7_1_a = (126 << 16) | 8,
    mpeg_7_1_b = (127 << 16) | 8,
    mpeg_7_1_c = (128 << 16) | 8,
    emagic_default_7_1 = (129 << 16) | 8,
    smpte_dtv = (130 << 16) | 8,
    itu_2_1 = (131 << 16) | 3,
    itu_2_2 = (132 << 16) | 4,
    dvd_4 = (133 << 16) | 3,
    dvd_5 = (134 << 16) | 4,
    dvd_6 = (135 << 16) | 5,
    dvd_10 = (136 << 16) | 4,
    dvd_11 = (137 << 16) | 5,
    dvd_18 = (138 << 16) | 5,
    audio_unit_6_0 = (139 << 16) | 6,
    audio_unit_7_0 = (140 << 16) | 7,
    audio_unit_7_0_front = (148 << 16) | 7,
    aac_6_0 = (141 << 16) | 6,
    aac_6_1 = (142 << 16) | 7,
    aac_7_0 = (143 << 16) | 7,
    aac_7_1_b = (183 << 16) | 8,
    aac_7_1_c = (184 << 16) | 8,
    aac_octagonal = (144 << 16) | 8,
    tmh_10_2_std = (145 << 16) | 16,
    tmh_10_2_full = (146 << 16) | 21,
    ac3_1_0_1 = (149 << 16) | 2,
    ac3_3_0 = (150 << 16) | 3,
    ac3_3_1 = (151 << 16) | 4,
    ac3_3_0_1 = (152 << 16) | 4,
    ac3_2_1_1 = (153 << 16) | 4,
    ac3_3_1_1 = (154 << 16) | 5,
    eac_6_0_a = (155 << 16) | 6,
    eac_7_0_a = (156 << 16) | 7,
    eac3_6_1_a = (157 << 16) | 7,
    eac3_6_1_b = (158 << 16) | 7,
    eac3_6_1_c = (159 << 16) | 7,
    eac3_7_1_a = (160 << 16) | 8,
    eac3_7_1_b = (161 << 16) | 8,
    eac3_7_1_c = (162 << 16) | 8,
    eac3_7_1_d = (163 << 16) | 8,
    eac3_7_1_e = (164 << 16) | 8,
    eac3_7_1_f = (165 << 16) | 8,
    eac3_7_1_g = (166 << 16) | 8,
    eac3_7_1_h = (167 << 16) | 8,
    dts_3_1 = (168 << 16) | 4,
    dts_4_1 = (169 << 16) | 5,
    dts_6_0_a = (170 << 16) | 6,
    dts_6_0_b = (171 << 16) | 6,
    dts_6_0_c = (172 << 16) | 6,
    dts_6_1_a = (173 << 16) | 7,
    dts_6_1_b = (174 << 16) | 7,
    dts_6_1_c = (175 << 16) | 7,
    dts_7_0 = (176 << 16) | 7,
    dts_7_1 = (177 << 16) | 8,
    dts_8_0_a = (178 << 16) | 8,
    dts_8_0_b = (179 << 16) | 8,
    dts_8_1_a = (180 << 16) | 9,
    dts_8_1_b = (181 << 16) | 9,
    dts_6_1_d = (182 << 16) | 7,
    wave_4_0_b = (185 << 16) | 4,
    wave_5_0_b = (186 << 16) | 5,
    wave_5_1_b = (187 << 16) | 6,
    wave_6_1 = (188 << 16) | 7,
    wave_7_1 = (189 << 16) | 8,
    hoa_acn_sn3d = (190 << 16) | 0,
    hoa_acn_n3d = (191 << 16) | 0,
    atmos_5_1_2 = (194 << 16) | 8,
    atmos_5_1_4 = (195 << 16) | 10,
    atmos_7_1_2 = (196 << 16) | 10,
    atmos_7_1_4 = (192 << 16) | 12,
    atmos_9_1_6 = (193 << 16) | 16,
    logic_4_0_c = (197 << 16) | 4,
    logic_6_0_b = (198 << 16) | 6,
    logic_6_1_b = (199 << 16) | 7,
    logic_6_1_d = (200 << 16) | 7,
    logic_7_1_b = (201 << 16) | 8,
    logic_atmos_7_1_4_b = (202 << 16) | 12,
    logic_atmos_7_1_6 = (203 << 16) | 14,
    discrete_in_order = (147 << 16) | 0,
    cicp_13 = (204 << 16) | 24,
    cicp_14 = (205 << 16) | 8,
    cicp_15 = (206 << 16) | 12,
    cicp_16 = (207 << 16) | 10,
    cicp_17 = (208 << 16) | 12,
    cicp_18 = (209 << 16) | 14,
    cicp_19 = (210 << 16) | 12,
    cicp_20 = (211 << 16) | 14,
    ogg_5_0 = (212 << 16) | 5,
    ogg_5_1 = (213 << 16) | 6,
    ogg_6_1 = (214 << 16) | 7,
    ogg_7_1 = (215 << 16) | 8,
    mpeg_5_0_e = (216 << 16) | 5,
    mpeg_5_1_e = (217 << 16) | 6,
    mpeg_6_1_b = (218 << 16) | 7,
    mpeg_7_1_d = (219 << 16) | 8,
    begin_reserved = 0xF0000000,
    end_reserved = 0xFFFEFFFF,
    unknown = 0xFFFF0000,
    _,

    pub const mpeg_1_0: @This() = .mono;
    pub const mpeg_2_0: @This() = .stereo;
    pub const itu_1_0: @This() = .mono;
    pub const itu_2_0: @This() = .stereo;
    pub const itu_3_0: @This() = .mpeg_3_0_a;
    pub const itu_3_1: @This() = .mpeg_4_0_a;
    pub const itu_3_2: @This() = .mpeg_5_0_a;
    pub const itu_3_2_1: @This() = .mpeg_5_1_a;
    pub const itu_3_4_1: @This() = .mpeg_7_1_c;
    pub const dvd_0: @This() = .mono;
    pub const dvd_1: @This() = .stereo;
    pub const dvd_2: @This() = .itu_2_1;
    pub const dvd_3: @This() = .itu_2_2;
    pub const dvd_7: @This() = .mpeg_3_0_a;
    pub const dvd_8: @This() = .mpeg_4_0_a;
    pub const dvd_9: @This() = .mpeg_5_0_a;
    pub const dvd_12: @This() = .mpeg_5_1_a;
    pub const dvd_13: @This() = .dvd_8;
    pub const dvd_14: @This() = .dvd_9;
    pub const dvd_15: @This() = .dvd_10;
    pub const dvd_16: @This() = .dvd_11;
    pub const dvd_17: @This() = .dvd_12;
    pub const dvd_19: @This() = .mpeg_5_0_b;
    pub const dvd_20: @This() = .mpeg_5_1_b;
    pub const audio_unit_4: @This() = .quadraphonic;
    pub const audio_unit_5: @This() = .pentagonal;
    pub const audio_unit_6: @This() = .hexagonal;
    pub const audio_unit_8: @This() = .octagonal;
    pub const audio_unit_5_0: @This() = .mpeg_5_0_b;
    pub const audio_unit_5_1: @This() = .mpeg_5_1_a;
    pub const audio_unit_6_1: @This() = .mpeg_6_1_a;
    pub const audio_unit_7_1: @This() = .mpeg_7_1_c;
    pub const audio_unit_7_1_front: @This() = .mpeg_7_1_a;
    pub const aac_3_0: @This() = .mpeg_3_0_b;
    pub const aac_quadraphonic: @This() = .quadraphonic;
    pub const aac_4_0: @This() = .mpeg_4_0_b;
    pub const aac_5_0: @This() = .mpeg_5_0_d;
    pub const aac_5_1: @This() = .mpeg_5_1_d;
    pub const aac_7_1: @This() = .mpeg_7_1_b;
    pub const wave_2_1: @This() = .dvd_4;
    pub const wave_3_0: @This() = .mpeg_3_0_a;
    pub const wave_4_0_a: @This() = .itu_2_2;
    pub const wave_5_0_a: @This() = .mpeg_5_0_a;
    pub const wave_5_1_a: @This() = .mpeg_5_1_a;
    pub const logic_mono: @This() = .mono;
    pub const logic_stereo: @This() = .stereo;
    pub const logic_quadraphonic: @This() = .quadraphonic;
    pub const logic_4_0_a: @This() = .mpeg_4_0_a;
    pub const logic_4_0_b: @This() = .mpeg_4_0_b;
    pub const logic_5_0_a: @This() = .mpeg_5_0_a;
    pub const logic_5_0_b: @This() = .mpeg_5_0_b;
    pub const logic_5_0_c: @This() = .mpeg_5_0_c;
    pub const logic_5_0_d: @This() = .mpeg_5_0_d;
    pub const logic_5_1_a: @This() = .mpeg_5_1_a;
    pub const logic_5_1_b: @This() = .mpeg_5_1_b;
    pub const logic_5_1_c: @This() = .mpeg_5_1_c;
    pub const logic_5_1_d: @This() = .mpeg_5_1_d;
    pub const logic_6_0_a: @This() = .aac_6_0;
    pub const logic_6_0_c: @This() = .audio_unit_6_0;
    pub const logic_6_1_a: @This() = .aac_6_1;
    pub const logic_6_1_c: @This() = .mpeg_6_1_a;
    pub const logic_7_1_a: @This() = .audio_unit_7_1;
    pub const logic_7_1_c: @This() = .mpeg_7_1_c;
    pub const logic_7_1_sdds_a: @This() = .mpeg_7_1_a;
    pub const logic_7_1_sdds_b: @This() = .mpeg_7_1_b;
    pub const logic_7_1_sdds_c: @This() = .emagic_default_7_1;
    pub const logic_atmos_5_1_2: @This() = .atmos_5_1_2;
    pub const logic_atmos_5_1_4: @This() = .atmos_5_1_4;
    pub const logic_atmos_7_1_2: @This() = .atmos_7_1_2;
    pub const logic_atmos_7_1_4_a: @This() = .atmos_7_1_4;
    pub const cicp_1: @This() = .mpeg_1_0;
    pub const cicp_2: @This() = .mpeg_2_0;
    pub const cicp_3: @This() = .mpeg_3_0_a;
    pub const cicp_4: @This() = .mpeg_4_0_a;
    pub const cicp_5: @This() = .mpeg_5_0_a;
    pub const cicp_6: @This() = .mpeg_5_1_a;
    pub const cicp_7: @This() = .mpeg_7_1_b;
    pub const cicp_9: @This() = .itu_2_1;
    pub const cicp_10: @This() = .itu_2_2;
    pub const cicp_11: @This() = .mpeg_6_1_a;
    pub const cicp_12: @This() = .mpeg_7_1_c;
    pub const ogg_3_0: @This() = .ac3_3_0;
    pub const ogg_4_0: @This() = .wave_4_0_b;

    pub fn getNumberOfChannels(self: AudioChannelLayoutTag) u32 {
        return @backingInt(self) & 0x0000FFFF;
    }
};

pub const AudioChannelBitmap = bitpack struct(u32) {
    left: bool = false,
    right: bool = false,
    center: bool = false,
    lfe_screen: bool = false,
    left_surround: bool = false,
    right_surround: bool = false,
    left_center: bool = false,
    right_center: bool = false,
    center_surround: bool = false,
    left_surround_direct: bool = false,
    right_surround_direct: bool = false,
    top_center_surround: bool = false,
    vertical_height_left: bool = false,
    vertical_height_center: bool = false,
    vertical_height_right: bool = false,
    top_back_left: bool = false,
    top_back_center: bool = false,
    top_back_right: bool = false,
    _18: u3 = 0,
    left_top_middle: bool = false,
    _22: u1 = 0,
    right_top_middle: bool = false,
    left_top_rear: bool = false,
    center_top_rear: bool = false,
    right_top_rear: bool = false,
    _: u5 = 0,

    pub const left_top_front: @This() = .{ .vertical_height_left = true };
    pub const center_top_front: @This() = .{ .vertical_height_center = true };
    pub const right_top_front: @This() = .{ .vertical_height_right = true };
    pub const center_top_middle: @This() = .{ .top_center_surround = true };
};

pub const AudioChannelFlags = bitpack struct(u32) {
    rectangular_coordinates: bool = false,
    spherical_coordinates: bool = false,
    meters: bool = false,
    _: u29 = 0,

    pub const all_off: @This() = .{};
};

pub const AudioChannelCoordinateIndex = enum(u32) {
    left_right = 0,
    back_front = 1,
    down_up = 2,
    _,

    pub const azimuth: @This() = .left_right;
    pub const elevation: @This() = .back_front;
    pub const distance: @This() = .down_up;
};

pub const AudioChannelDescription = extern struct {
    channel_label: AudioChannelLabel,
    channel_flags: AudioChannelFlags,
    coordinates: [3]f32,
};

pub const AudioChannelLayout = extern struct {
    channel_layout_tag: AudioChannelLayoutTag,
    channel_bitmap: AudioChannelBitmap,
    number_channel_descriptions: u32,
    channel_descriptions: [1]AudioChannelDescription,
};
