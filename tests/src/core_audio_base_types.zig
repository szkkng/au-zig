const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertCompatible(c.AudioBuffer, au.AudioBuffer);
    abi.assertCompatible(c.AudioBufferList, au.AudioBufferList);
}
