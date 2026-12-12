const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertEnum(c.OSStatus, au.OSStatus, .{
        .no_err = c.noErr,
    });
}
