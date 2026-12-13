const abi = @import("abi.zig");
const au = @import("au_zig");
const c = @import("au_c");

comptime {
    abi.assertCompatible(c.CFStringRef, au.CFStringRef);
    abi.assertCompatible(c.CFArrayRef, au.CFArrayRef);
    abi.assertCompatible(c.CFDictionaryRef, au.CFDictionaryRef);
    abi.assertCompatible(c.CFURLRef, au.CFURLRef);
    abi.assertCompatible(c.CFRunLoopRef, au.CFRunLoopRef);
}
