const builtin = @import("builtin");

pub const MIDITimeStamp = u64;

pub const MIDIProtocolID = enum(i32) {
    @"1_0" = 1,
    @"2_0" = 2,
    _,
};

pub const MIDIEventPacket = extern struct {
    time_stamp: MIDITimeStamp align(4),
    word_count: u32,
    words: [64]u32,

    pub fn next(self: *const MIDIEventPacket) *MIDIEventPacket {
        return @ptrCast(@constCast(@as([*]const u32, &self.words) + self.word_count));
    }
};

pub const MIDIEventList = extern struct {
    protocol: MIDIProtocolID,
    num_packets: u32,
    packet: [1]MIDIEventPacket,
};

pub const MIDIPacket = extern struct {
    time_stamp: MIDITimeStamp align(4),
    length: u16,
    data: [256]u8,

    pub fn next(self: *align(1) const MIDIPacket) *align(1) MIDIPacket {
        const end = @intFromPtr(&self.data) + self.length;
        return @ptrFromInt(switch (builtin.cpu.arch) {
            .aarch64 => (end + 3) & ~@as(usize, 3),
            else => end,
        });
    }
};

pub const MIDIPacketList = extern struct {
    num_packets: u32,
    packet: [1]MIDIPacket,
};
