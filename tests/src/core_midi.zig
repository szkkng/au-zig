const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertCompatible(c.MIDITimeStamp, au.MIDITimeStamp);

    abi.assertEnum(c.MIDIProtocolID, au.MIDIProtocolID, .{
        .@"1_0" = c.kMIDIProtocol_1_0,
        .@"2_0" = c.kMIDIProtocol_2_0,
    });

    abi.assertCompatible(c.MIDIEventPacket, au.MIDIEventPacket);
    abi.assertCompatible(c.MIDIEventList, au.MIDIEventList);
    abi.assertCompatible(c.MIDIPacket, au.MIDIPacket);
    abi.assertCompatible(c.MIDIPacketList, au.MIDIPacketList);
}
