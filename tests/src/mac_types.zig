const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertEnum(c.OSStatus, au.OSStatus, .{
        .no_err = c.noErr,
    });
    abi.assertCompatible(c.FourCharCode, au.FourCharCode);
    abi.assertCompatible(c.OSType, au.OSType);
    abi.assertEqual(c.kAudioUnitType_Effect, au.fourCharCode("aufx"));
    abi.assertCompatible(c.Boolean, au.Boolean);
}
